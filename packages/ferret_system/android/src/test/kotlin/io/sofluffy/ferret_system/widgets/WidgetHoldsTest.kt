package io.sofluffy.ferret_system.widgets

import kotlin.test.Test
import kotlin.test.assertFalse
import kotlin.test.assertTrue

internal class WidgetHoldsTest {
    @Test
    fun eachRequestIsHeldUntilItIsAnswered() {
        val holds = WidgetHolds(lifetimeMs = 30_000)

        holds.add(now = 0)
        holds.add(now = 100)
        holds.finish()

        assertFalse(holds.isEmpty(now = 200))
        holds.finish()
        assertTrue(holds.isEmpty(now = 300))
    }

    @Test
    fun aRequestNeverAnsweredLetsGoAfterItsLifetime() {
        val holds = WidgetHolds(lifetimeMs = 30_000)

        holds.add(now = 0)
        holds.add(now = 20_000)

        assertFalse(holds.isEmpty(now = 30_000))
        holds.finish()
        assertTrue(holds.isEmpty(now = 30_001))
    }

    @Test
    fun aNewRequestCountsAfterTheServiceStopped() {
        val holds = WidgetHolds(lifetimeMs = 30_000)

        holds.add(now = 0)
        holds.finish()
        holds.add(now = 10)

        assertFalse(holds.isEmpty(now = 20))
    }

    @Test
    fun anAnswerWithNothingHeldIsIgnored() {
        val holds = WidgetHolds(lifetimeMs = 30_000)

        holds.finish()
        holds.add(now = 0)

        assertFalse(holds.isEmpty(now = 10))
    }
}
