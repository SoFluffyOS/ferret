package io.sofluffy.ferret_system.widgets

import io.sofluffy.ferret_system.WidgetClipMessage
import kotlin.test.Test
import kotlin.test.assertEquals

class HomeWidgetStateTest {
    private val clip = WidgetClipMessage(id = "c1", preview = "Shopping list", deviceName = "MacBook", atMs = 0)

    @Test
    fun clipsShowWhileFerretRuns() {
        assertEquals(listOf(clip), HomeWidgetState(clips = listOf(clip)).shownClips)
    }

    @Test
    fun noClipShowsWhilePaused() {
        assertEquals(emptyList(), HomeWidgetState(clips = listOf(clip), paused = true).shownClips)
    }

    @Test
    fun noClipShowsOnceTheyMayGoStale() {
        assertEquals(emptyList(), HomeWidgetState(clips = listOf(clip), clipsHidden = true).shownClips)
    }
}
