package io.sofluffy.ferret_system.widgets

import android.content.pm.ServiceInfo
import kotlin.test.Test
import kotlin.test.assertEquals

internal class ForegroundTypesTest {
    @Test
    fun android14TriesAShortServiceFirstThenFallsBack() {
        assertEquals(
            listOf(
                ServiceInfo.FOREGROUND_SERVICE_TYPE_SHORT_SERVICE,
                ServiceInfo.FOREGROUND_SERVICE_TYPE_CONNECTED_DEVICE,
                null,
            ),
            ForegroundTypes.attempts(34),
        )
    }

    @Test
    fun android10TriesAConnectedDeviceThenTheManifest() {
        assertEquals(listOf(ServiceInfo.FOREGROUND_SERVICE_TYPE_CONNECTED_DEVICE, null), ForegroundTypes.attempts(29))
    }

    @Test
    fun olderAndroidHasNoTypes() {
        assertEquals(listOf<Int?>(null), ForegroundTypes.attempts(26))
    }
}
