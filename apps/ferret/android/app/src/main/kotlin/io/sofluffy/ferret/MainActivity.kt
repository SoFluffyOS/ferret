package io.sofluffy.ferret

import android.content.Intent
import android.os.Build
import android.os.Bundle
import io.flutter.embedding.android.FlutterFragmentActivity
import io.sofluffy.ferret_system.FerretRuntime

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

    override fun onCreate(savedInstanceState: Bundle?) {
        val engineWasRunning = FerretRuntime.isEngineRunning()
        super.onCreate(savedInstanceState)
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

    private fun isNoticeTap(intent: Intent?): Boolean {
        if (intent == null || intent.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0) {
            return false
        }

        return intent.action == "SELECT_NOTIFICATION" || intent.action == "SELECT_FOREGROUND_NOTIFICATION"
    }
}
