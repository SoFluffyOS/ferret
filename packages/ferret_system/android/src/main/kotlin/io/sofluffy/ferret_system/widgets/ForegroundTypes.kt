package io.sofluffy.ferret_system.widgets

import android.content.pm.ServiceInfo
import android.os.Build

/**
 * The foreground service types [WidgetRequestService] tries, in order, on
 * Android [sdk]; null is the manifest's own. A service started with
 * `startForegroundService` that never reaches the foreground is ended with
 * a crash, so a type Android refuses falls back to the next.
 */
internal object ForegroundTypes {
    fun attempts(sdk: Int): List<Int?> = when {
        sdk >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE -> listOf(
            ServiceInfo.FOREGROUND_SERVICE_TYPE_SHORT_SERVICE,
            ServiceInfo.FOREGROUND_SERVICE_TYPE_CONNECTED_DEVICE,
            null,
        )
        sdk >= Build.VERSION_CODES.Q -> listOf(ServiceInfo.FOREGROUND_SERVICE_TYPE_CONNECTED_DEVICE, null)
        else -> listOf(null)
    }
}
