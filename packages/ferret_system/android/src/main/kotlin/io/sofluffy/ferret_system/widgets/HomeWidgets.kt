package io.sofluffy.ferret_system.widgets

import android.content.Context
import android.util.Log
import androidx.glance.appwidget.updateAll
import io.sofluffy.ferret_system.FerretRuntime
import io.sofluffy.ferret_system.WidgetClipMessage
import io.sofluffy.ferret_system.WidgetDeviceMessage
import io.sofluffy.ferret_system.WidgetSnapshotMessage
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch
import org.json.JSONObject

/** What the home screen widgets show right now. */
data class HomeWidgetState(
    val computer: WidgetDeviceMessage? = null,
    val clips: List<WidgetClipMessage> = emptyList(),
    val paused: Boolean = false,
)

/**
 * Holds what Dart last shared for the home screen widgets and redraws them.
 * The computer is kept on disk, name and last seen only, so the widget still
 * knows it after a restart.
 * Clips stay in memory only, like the history they come from: once Ferret's
 * process ends, they are gone from the widget too.
 */
object HomeWidgets {
    private const val TAG = "FerretWidgets"
    private const val PREFS = "ferret_home_widgets"
    private const val KEY_COMPUTER = "computer"

    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.Default)
    private val current = MutableStateFlow(HomeWidgetState())
    private var loaded = false

    fun state(context: Context): StateFlow<HomeWidgetState> {
        load(context)
        return current
    }

    fun update(context: Context, snapshot: WidgetSnapshotMessage) {
        load(context)
        val computer = snapshot.devices.firstOrNull { it.id == snapshot.computerId }
        val next = current.value.copy(computer = computer, clips = snapshot.clips)
        if (next == current.value) {
            return
        }

        if (computer != current.value.computer) {
            save(context, computer)
        }
        current.value = next
        redraw(context)
    }

    /** Drops a clip Dart no longer has, such as after Ferret restarted. */
    fun forgetClip(context: Context, id: String) {
        current.update { state -> state.copy(clips = state.clips.filterNot { it.id == id }) }
        redraw(context)
    }

    /** Picks up a pause or resume, and redraws. */
    fun refresh(context: Context) {
        load(context)
        val paused = FerretRuntime.pauseState(context).paused
        current.update { it.copy(paused = paused) }
        redraw(context)
    }

    private fun redraw(context: Context) {
        val appContext = context.applicationContext
        scope.launch {
            try {
                RecentClipsWidget().updateAll(appContext)
                YourComputerWidget().updateAll(appContext)
            } catch (error: RuntimeException) {
                Log.d(TAG, "Widget redraw skipped", error)
            }
        }
    }

    @Synchronized
    private fun load(context: Context) {
        if (loaded) {
            return
        }

        loaded = true
        val computer = prefs(context).getString(KEY_COMPUTER, null)?.let(::deviceFrom)
        val paused = FerretRuntime.pauseState(context).paused
        current.update { it.copy(computer = computer, paused = paused) }
    }

    private fun save(context: Context, computer: WidgetDeviceMessage?) {
        val editor = prefs(context).edit()
        when (computer) {
            null -> editor.remove(KEY_COMPUTER)
            else -> editor.putString(KEY_COMPUTER, jsonOf(computer).toString())
        }
        editor.apply()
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
