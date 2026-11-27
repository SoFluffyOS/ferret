package io.sofluffy.ferret_system.widgets

import android.content.Context
import android.text.format.DateUtils
import io.sofluffy.ferret_system.R
import io.sofluffy.ferret_system.WidgetDeviceMessage

/** The words the widgets show for times and states. */
internal object WidgetText {
    private const val JUST_NOW_MS = 60_000L

    /** "Connected", "Seen 5 min. ago", "Paused" or "Not connected". */
    fun stateOf(context: Context, computer: WidgetDeviceMessage, paused: Boolean, now: Long): String {
        val seenAt = computer.seenAtMs
        return when {
            paused -> context.getString(R.string.ferret_system_tile_paused)
            computer.connected -> context.getString(R.string.ferret_system_widget_connected)
            seenAt == null -> context.getString(R.string.ferret_system_tile_not_connected)
            now - seenAt < JUST_NOW_MS -> context.getString(R.string.ferret_system_widget_seen_just_now)
            else -> context.getString(
                R.string.ferret_system_widget_seen,
                DateUtils.getRelativeTimeSpanString(
                    seenAt,
                    now,
                    DateUtils.MINUTE_IN_MILLIS,
                    DateUtils.FORMAT_ABBREV_RELATIVE,
                ),
            )
        }
    }

    /** The time today, or the date for an older clip. */
    fun timeOf(context: Context, atMs: Long): String {
        val flags = when {
            DateUtils.isToday(atMs) -> DateUtils.FORMAT_SHOW_TIME
            else -> DateUtils.FORMAT_SHOW_DATE or DateUtils.FORMAT_ABBREV_MONTH
        }
        return DateUtils.formatDateTime(context, atMs, flags)
    }
}
