package io.sofluffy.ferret_system.widgets

import android.app.Notification
import android.app.Service
import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.SystemClock
import android.util.Log
import io.sofluffy.ferret_system.FerretRuntime
import io.sofluffy.ferret_system.R
import io.sofluffy.ferret_system.ServiceNotification
import io.sofluffy.ferret_system.TaskerRequest

/**
 * Keeps Ferret's process running while a home screen widget's request is
 * answered: ringing the computer, or sending it the clipboard. A process
 * started only for the widget would otherwise be frozen or ended while the
 * request waits up to 8 seconds for the computer to connect. It stops once
 * Dart says the request was answered, or after [MAX_HOLD_MS].
 *
 * A foreground service, because Android 12 and later let an app start one
 * from the background right after the user taps its widget, and while one
 * of its activities is on screen, as ClipboardActivity is. Ring starts it
 * straight from the widget with a foreground-service PendingIntent, so no
 * broadcast receiver and its time limit sit in between; an expedited
 * WorkManager job would add a library and may start late. On Android 14+ it
 * is a short service, which needs no other permission and Android ends after
 * a few minutes at most; on 10 to 13 it is a connected-device service like
 * FerretService. Android usually shows no notice for it, since it ends
 * within 10 seconds. When Android still refuses, the request goes ahead and
 * runs for as long as the process lives.
 *
 * The clipboard button holds it with a plain start, allowed while its
 * activity is on screen, so a refused foreground can't end Ferret with a
 * crash; only Ring, started from the widget, must reach the foreground.
 */
class WidgetRequestService : Service() {
    private val main = Handler(Looper.getMainLooper())
    private val giveUp = Runnable { stopNow() }
    private var inForeground = false
    private var lastStartId = 0

    override fun onCreate() {
        super.onCreate()
        running = this
        FerretRuntime.ensureEngine(this)
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        lastStartId = startId
        if (!inForeground) {
            inForeground = enterForeground()
        }

        if (intent?.action == ACTION_RING) {
            ring(intent)
        }

        main.removeCallbacks(giveUp)
        main.postDelayed(giveUp, MAX_HOLD_MS)
        if (holds.isEmpty(SystemClock.elapsedRealtime())) {
            stopNow()
        }
        return START_NOT_STICKY
    }

    /**
     * A short service's time is up: it must leave the foreground now, even
     * with a newer start on its way, or Android reports the app as not
     * responding.
     */
    override fun onTimeout(startId: Int) {
        main.removeCallbacks(giveUp)
        stopForeground(STOP_FOREGROUND_REMOVE)
        inForeground = false
        stopSelf()
    }

    override fun onDestroy() {
        main.removeCallbacks(giveUp)
        if (running === this) {
            running = null
        }
        super.onDestroy()
    }

    override fun onBind(intent: Intent?): IBinder? = null

    private fun ring(intent: Intent) {
        val device = intent.getStringExtra(EXTRA_DEVICE)
        if (device.isNullOrEmpty()) {
            return
        }

        holds.add(SystemClock.elapsedRealtime())
        FerretRuntime.wake(this)
        FerretRuntime.dispatch(
            TaskerRequest.command("ring", device, intent.getStringExtra(EXTRA_DEVICE_NAME).orEmpty()),
        )
    }

    /**
     * Stops unless a newer start is on its way, such as a hold made while
     * the last request was being answered: that one keeps it running.
     */
    private fun stopNow() {
        main.removeCallbacks(giveUp)
        if (stopSelfResult(lastStartId)) {
            inForeground = false
        }
    }

    private fun enterForeground(): Boolean {
        val notification = notification()
        for (type in ForegroundTypes.attempts(Build.VERSION.SDK_INT)) {
            try {
                startForegroundAs(notification, type)
                return true
            } catch (error: RuntimeException) {
                Log.w(TAG, "Android did not let the widget's request run in the foreground as $type", error)
            }
        }
        return false
    }

    private fun startForegroundAs(notification: Notification, type: Int?) {
        if (type == null || Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) {
            startForeground(NOTIFICATION_ID, notification)
            return
        }

        startForeground(NOTIFICATION_ID, notification, type)
    }

    @Suppress("DEPRECATION")
    private fun notification(): Notification {
        ServiceNotification.ensureChannel(this)
        val builder = when {
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.O -> Notification.Builder(this, ServiceNotification.CHANNEL_ID)
            else -> Notification.Builder(this).setPriority(Notification.PRIORITY_LOW)
        }
        return builder
            .setSmallIcon(R.drawable.ferret_system_status)
            .setContentTitle(getString(R.string.ferret_system_widget_working))
            .setOnlyAlertOnce(true)
            .setShowWhen(false)
            .setCategory(Notification.CATEGORY_SERVICE)
            .build()
    }

    companion object {
        private const val TAG = "FerretWidgetRequest"
        private const val ACTION_HOLD = "io.sofluffy.ferret_system.widgets.HOLD"
        private const val ACTION_RING = "io.sofluffy.ferret_system.widgets.RING"
        private const val EXTRA_DEVICE = "device"
        private const val EXTRA_DEVICE_NAME = "device_name"
        private const val NOTIFICATION_ID = 47643

        /** Waiting for the computer (8 s) and its answer, with room to spare. */
        private const val MAX_HOLD_MS = 30_000L

        private var running: WidgetRequestService? = null

        /** Requests not answered yet. Touched on the main thread only. */
        private val holds = WidgetHolds(MAX_HOLD_MS)

        /** What the Ring button starts: rings [deviceId], called [deviceName]. */
        fun ringIntent(context: Context, deviceId: String, deviceName: String): Intent =
            Intent(context, WidgetRequestService::class.java)
                .setAction(ACTION_RING)
                .putExtra(EXTRA_DEVICE, deviceId)
                .putExtra(EXTRA_DEVICE_NAME, deviceName)

        /**
         * Keeps Ferret running for a request about to be dispatched. Call it
         * from an activity on screen, which Android lets start the service.
         */
        fun hold(context: Context) {
            holds.add(SystemClock.elapsedRealtime())
            val intent = Intent(context, WidgetRequestService::class.java).setAction(ACTION_HOLD)
            try {
                context.startService(intent)
                return
            } catch (error: IllegalStateException) {
                Log.i(TAG, "Ferret is in the background; holding it in the foreground instead", error)
            }

            try {
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    context.startForegroundService(intent)
                }
            } catch (error: RuntimeException) {
                Log.w(TAG, "Could not keep Ferret running for the widget", error)
            }
        }

        /** Dart answered a widget's request, or it was dropped unanswered. */
        fun done() {
            holds.finish()
            if (holds.isEmpty(SystemClock.elapsedRealtime())) {
                running?.stopNow()
            }
        }
    }
}
