package io.sofluffy.ferret_system.widgets

import android.content.ComponentCallbacks
import android.content.Context
import android.content.res.Configuration
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.util.Log
import androidx.glance.appwidget.updateAll
import io.sofluffy.ferret_system.FerretRuntime
import io.sofluffy.ferret_system.WidgetClipMessage
import io.sofluffy.ferret_system.WidgetDeviceMessage
import io.sofluffy.ferret_system.WidgetSnapshotMessage
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.getAndUpdate
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch
import org.json.JSONObject

/** What the home screen widgets show right now. */
data class HomeWidgetState(
    val computer: WidgetDeviceMessage? = null,
    val clips: List<WidgetClipMessage> = emptyList(),
    val paused: Boolean = false,

    /** Set while the process may end without a word, see [HomeWidgets.clipSourceMayEnd]. */
    val clipsHidden: Boolean = false,
) {
    /** No clip text shows while Ferret is paused, or once its clips may go stale. */
    val shownClips: List<WidgetClipMessage>
        get() = when {
            paused || clipsHidden -> emptyList()
            else -> clips
        }
}

/**
 * Holds what Dart last shared for the home screen widgets and redraws them.
 * The computer is kept on disk, name and last contact only, so the widget
 * still knows it after a restart; while it is connected, the last contact is
 * written down every minute.
 *
 * Clips stay in memory only, like the history they come from. They leave the
 * widget when the engine goes away, and when the service stops with no
 * screen of Ferret open. Android can still end the process without a word,
 * such as for memory: then the last previews stay on the home screen until
 * the widget is drawn again.
 */
object HomeWidgets {
    private const val TAG = "FerretWidgets"
    private const val PREFS = "ferret_home_widgets"
    private const val KEY_COMPUTER = "computer"
    private const val HEARTBEAT_MS = 60_000L
    private const val REDRAW_TRIES = 3
    private const val REDRAW_RETRY_MS = 1_000L

    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.Default)
    private val main = Handler(Looper.getMainLooper())
    private val current = MutableStateFlow(HomeWidgetState())
    private var loaded = false
    private var appContext: Context? = null
    private var beating = false

    /** Whether the last redraw gave up, so the widgets may show old clips. */
    @Volatile
    private var redrawFailed = false

    @Volatile
    private var nightMode: Int? = null

    private val heartbeat = object : Runnable {
        override fun run() {
            val context = appContext ?: return
            val computer = current.value.computer
            if (computer?.connected != true) {
                beating = false
                return
            }

            save(context, computer)
            main.postDelayed(this, HEARTBEAT_MS)
        }
    }

    fun state(context: Context): StateFlow<HomeWidgetState> {
        load(context)
        return current
    }

    fun update(context: Context, snapshot: WidgetSnapshotMessage) {
        load(context)
        val computer = snapshot.devices.firstOrNull { it.id == snapshot.computerId }
        val previous = current.getAndUpdate { it.with(computer, snapshot.clips) }
        if (previous.computer != computer) {
            save(context, computer)
        }
        followConnection(computer)
        if (previous.with(computer, snapshot.clips) == previous && !redrawFailed) {
            return
        }

        redraw(context)
    }

    /** Drops a clip Dart says it no longer has. */
    fun forgetClip(context: Context, id: String) {
        current.update { state -> state.copy(clips = state.clips.filterNot { it.id == id }) }
        redraw(context)
    }

    /**
     * Dart is gone, such as when the engine stopped: no clip can be copied
     * any more, and the computer is no longer connected as of now.
     */
    fun clipSourceGone(context: Context) {
        load(context)
        val now = System.currentTimeMillis()
        val previous = current.getAndUpdate { state ->
            state.copy(clips = emptyList(), computer = disconnected(state.computer, now))
        }
        followConnection(null)
        val computer = disconnected(previous.computer, now)
        if (computer != previous.computer) {
            save(context, computer)
        }
        redraw(context)
    }

    /**
     * The service stopped: with no screen of Ferret open, Android may end the
     * process at any moment, so the clips leave the widget now rather than
     * stay after it. They come back with the next change, or when Ferret opens.
     */
    fun clipSourceMayEnd(context: Context) {
        if (FerretRuntime.activityShowing) {
            return
        }

        current.update { it.copy(clipsHidden = true) }
        redraw(context)
    }

    /** Ferret is on screen again, so its clips are current. */
    fun showClips(context: Context) {
        val previous = current.getAndUpdate { it.copy(clipsHidden = false) }
        if (previous.clipsHidden) {
            redraw(context)
        }
    }

    /** Picks up a pause or resume, and redraws. */
    fun refresh(context: Context) {
        load(context)
        val paused = FerretRuntime.pauseState(context).paused
        current.update { it.copy(paused = paused) }
        redraw(context)
    }

    /**
     * Draws the widgets from [current], trying again a few times: a lock
     * empties the clips, and a redraw that failed would leave their text on
     * the home screen. After the last try the next snapshot redraws even
     * when it is the same.
     */
    private fun redraw(context: Context) {
        val appContext = context.applicationContext
        scope.launch {
            for (attempt in 1..REDRAW_TRIES) {
                try {
                    RecentClipsWidget().updateAll(appContext)
                    YourComputerWidget().updateAll(appContext)
                    redrawFailed = false
                    return@launch
                } catch (error: RuntimeException) {
                    Log.d(TAG, "Widget redraw failed, try $attempt", error)
                }
                if (attempt < REDRAW_TRIES) {
                    delay(REDRAW_RETRY_MS * attempt)
                }
            }
            redrawFailed = true
        }
    }

    private fun HomeWidgetState.with(computer: WidgetDeviceMessage?, clips: List<WidgetClipMessage>) =
        copy(computer = computer, clips = clips, clipsHidden = false)

    private fun disconnected(computer: WidgetDeviceMessage?, now: Long): WidgetDeviceMessage? = when {
        computer == null || !computer.connected -> computer
        else -> computer.copy(connected = false, seenAtMs = now)
    }

    private fun followConnection(computer: WidgetDeviceMessage?) {
        val connected = computer?.connected == true
        if (connected == beating) {
            return
        }

        beating = connected
        main.removeCallbacks(heartbeat)
        if (connected) {
            main.postDelayed(heartbeat, HEARTBEAT_MS)
        }
    }

    @Synchronized
    private fun load(context: Context) {
        if (loaded) {
            return
        }

        loaded = true
        val app = context.applicationContext
        appContext = app
        watchNightMode(app)
        val computer = prefs(app).getString(KEY_COMPUTER, null)?.let(::deviceFrom)
        val paused = FerretRuntime.pauseState(app).paused
        current.update { it.copy(computer = computer, paused = paused) }
    }

    /**
     * Before Android 12 a widget's light or dark colors are picked when it is
     * drawn, so it is drawn again when dark theme turns on or off. Only a
     * running process hears that; otherwise the change shows at the next
     * redraw.
     */
    private fun watchNightMode(context: Context) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            return
        }

        nightMode = context.resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK
        context.registerComponentCallbacks(
            object : ComponentCallbacks {
                override fun onConfigurationChanged(newConfig: Configuration) {
                    val mode = newConfig.uiMode and Configuration.UI_MODE_NIGHT_MASK
                    if (mode == nightMode) {
                        return
                    }

                    nightMode = mode
                    redraw(context)
                }

                @Deprecated("Deprecated in Java")
                override fun onLowMemory() = Unit
            },
        )
    }

    /** A connected computer is written down as seen now: its last contact. */
    private fun save(context: Context, computer: WidgetDeviceMessage?) {
        val editor = prefs(context).edit()
        when (computer) {
            null -> editor.remove(KEY_COMPUTER)
            else -> editor.putString(KEY_COMPUTER, jsonOf(lastContactOf(computer)).toString())
        }
        editor.apply()
    }

    private fun lastContactOf(computer: WidgetDeviceMessage): WidgetDeviceMessage = when (computer.connected) {
        true -> computer.copy(seenAtMs = System.currentTimeMillis())
        false -> computer
    }

    private fun prefs(context: Context) =
        context.applicationContext.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

    private fun jsonOf(device: WidgetDeviceMessage) = JSONObject()
        .put("id", device.id)
        .put("name", device.name)
        .put("computer", device.computer)
        .put("seen_at", device.seenAtMs ?: JSONObject.NULL)

    private fun deviceFrom(text: String): WidgetDeviceMessage? = try {
        val json = JSONObject(text)
        WidgetDeviceMessage(
            id = json.getString("id"),
            name = json.getString("name"),
            // Nothing is connected yet in a process that just started.
            connected = false,
            computer = json.optBoolean("computer"),
            seenAtMs = json.optLong("seen_at").takeIf { !json.isNull("seen_at") },
        )
    } catch (error: org.json.JSONException) {
        null
    }
}
