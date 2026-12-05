package io.sofluffy.ferret

import android.content.Intent
import android.os.Build
import android.os.Bundle
import android.view.WindowManager
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.sofluffy.ferret_system.FerretRuntime
import java.lang.ref.WeakReference

/**
 * Shows the engine the foreground service keeps running, so closing the app
 * doesn't stop Ferret and opening it again is instant. A fragment activity,
 * which the system's fingerprint prompt (local_auth) needs.
 */
class MainActivity : FlutterFragmentActivity() {
    // The fragment takes the engine by its cache id, with
    // shouldDestroyEngineWithHost passed along. Handed over through
    // provideFlutterEngine instead, the engine was destroyed when the app
    // closed, and the next open crashed on it.
    override fun getCachedEngineId(): String {
        FerretRuntime.ensureEngine(this)
        return FerretRuntime.ENGINE_ID
    }

    override fun shouldDestroyEngineWithHost(): Boolean = false

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // The engine outlives this activity, so the handler holds no
        // activity: it keeps the wish and applies it to whichever shows.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, PRIVACY_CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method != "setPrivate") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }

                hiddenFromRecents = call.argument<Boolean>("private") ?: false
                showing.get()?.applyRecentsPrivacy()
                result.success(null)
            }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        val engineWasRunning = FerretRuntime.isEngineRunning()
        // After Android killed the process, super.onCreate restores the
        // fragment, which looks its engine up in the cache at once, before
        // getCachedEngineId runs; an empty cache there crashed the app.
        FerretRuntime.ensureEngine(this)
        super.onCreate(savedInstanceState)
        showing = WeakReference(this)
        applyRecentsPrivacy()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            // A key press (a hardware keyboard, a typed PIN) takes Android out
            // of touch mode, and Android then greys the whole focused
            // FlutterView. Flutter draws its own focus rings.
            window.decorView.viewTreeObserver.addOnGlobalFocusChangeListener { _, focused ->
                focused?.defaultFocusHighlightEnabled = false
            }
        }
        if (!engineWasRunning && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            // Dart's first frame draws this very splash (shell's BootScreen)
            // while Ferret gets ready, so it goes at once: the system's fade
            // would take the ferret away and bring it back on a slow phone.
            splashScreen.setOnExitAnimationListener { splash -> splash.remove() }
        }
        if (engineWasRunning && savedInstanceState == null && isNoticeTap(intent)) {
            // The notification plugin reads a tap from the intent that starts
            // the app only when Dart starts with it; here Dart was already
            // running, so the tap goes in the way a tap on an open app does.
            // The fragment that holds the engine is added on its own a
            // moment later; until it is, asking for the engine throws.
            supportFragmentManager.executePendingTransactions()
            flutterEngine?.activityControlSurface?.onNewIntent(intent)
        }
    }

    /**
     * While Ferret has a PIN, the app switcher shows no picture of it. From
     * Android 13 that is all that changes; before, FLAG_SECURE is the only
     * way, and it also keeps Ferret out of screenshots and screen sharing.
     */
    private fun applyRecentsPrivacy() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            setRecentsScreenshotEnabled(!hiddenFromRecents)
            return
        }

        if (hiddenFromRecents) {
            window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
            return
        }

        window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
    }

    private fun isNoticeTap(intent: Intent?): Boolean {
        if (intent == null || intent.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0) {
            return false
        }

        return intent.action == "SELECT_NOTIFICATION" || intent.action == "SELECT_FOREGROUND_NOTIFICATION"
    }

    companion object {
        private const val PRIVACY_CHANNEL = "io.sofluffy.ferret/privacy"

        private var hiddenFromRecents = false
        private var showing = WeakReference<MainActivity>(null)
    }
}
