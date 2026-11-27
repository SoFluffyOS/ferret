package io.sofluffy.ferret_system.widgets

/**
 * Widget requests Dart hasn't answered yet, each with when it started. One
 * Dart never answers, such as one lost with its process, stops counting
 * after [lifetimeMs], so it can't keep the next service running.
 */
internal class WidgetHolds(private val lifetimeMs: Long) {
    private val startedAt = ArrayDeque<Long>()

    fun add(now: Long) {
        startedAt.addLast(now)
    }

    /** Dart answered the oldest request. */
    fun finish() {
        startedAt.removeFirstOrNull()
    }

    fun isEmpty(now: Long): Boolean {
        while (startedAt.firstOrNull()?.let { now - it >= lifetimeMs } == true) {
            startedAt.removeFirst()
        }
        return startedAt.isEmpty()
    }
}
