package io.sofluffy.ferret_notifications

import android.app.Notification
import android.app.NotificationManager
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import android.service.notification.NotificationListenerService.Ranking
import android.service.notification.NotificationListenerService.RankingMap
import android.service.notification.StatusBarNotification

/** Turns a [StatusBarNotification] into what Dart sees. */
internal object NotificationReader {
    private const val UNKNOWN_IMPORTANCE = -1000

    data class RankingInfo(val importance: Int, val isConversation: Boolean)

    /**
     * Ranking.isConversation is public from Android 12; Android 11 has it
     * hidden, and calling it there fails. Before 12 the message category
     * and style below decide.
     */
    fun asksRankingForConversation(sdk: Int): Boolean = sdk >= Build.VERSION_CODES.S

    fun rankingOf(sbn: StatusBarNotification, rankingMap: RankingMap?): RankingInfo {
        val ranking = Ranking()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O &&
            rankingMap?.getRanking(sbn.key, ranking) == true
        ) {
            val isConversation = asksRankingForConversation(Build.VERSION.SDK_INT) && ranking.isConversation
            return RankingInfo(ranking.importance, isConversation)
        }

        return RankingInfo(legacyImportance(sbn.notification), false)
    }

    fun read(context: Context, sbn: StatusBarNotification, ranking: RankingInfo): PlatformNotification {
        val notification = sbn.notification
        val extras = notification.extras
        val title = extras.getCharSequence(Notification.EXTRA_TITLE)
            ?: extras.getCharSequence(Notification.EXTRA_CONVERSATION_TITLE)
        val text = extras.getCharSequence(Notification.EXTRA_BIG_TEXT)
            ?: extras.getCharSequence(Notification.EXTRA_TEXT)
        val isConversation = ranking.isConversation ||
            notification.category == Notification.CATEGORY_MESSAGE ||
            extras.containsKey(Notification.EXTRA_MESSAGES)
        val progressMax = extras.getInt(Notification.EXTRA_PROGRESS_MAX, 0)
        val progress = extras.getInt(Notification.EXTRA_PROGRESS, 0)
        val indeterminate = extras.getBoolean(Notification.EXTRA_PROGRESS_INDETERMINATE, false)
        val hasProgress = hasProgressBar(max = progressMax, indeterminate = indeterminate)

        return PlatformNotification(
            key = sbn.key,
            packageName = sbn.packageName,
            appName = appName(context.packageManager, sbn.packageName),
            title = title?.toString().orEmpty(),
            text = text?.toString().orEmpty(),
            postedAtMs = sbn.postTime,
            appIcon = AppIcons.notificationIcon(context, sbn.packageName),
            isConversation = isConversation,
            isOngoing = sbn.isOngoing || isRunningProgress(
                max = progressMax,
                progress = progress,
                indeterminate = indeterminate,
            ),
            isForegroundService = notification.flags and Notification.FLAG_FOREGROUND_SERVICE != 0,
            isGroupSummary = notification.flags and Notification.FLAG_GROUP_SUMMARY != 0,
            isMedia = extras.containsKey(Notification.EXTRA_MEDIA_SESSION) ||
                notification.category == Notification.CATEGORY_TRANSPORT,
            importance = ranking.importance.toLong(),
            actions = actionsOf(notification),
            progressCurrent = progress.toLong().takeIf { hasProgress },
            progressMax = progressMax.toLong().takeIf { hasProgress },
            progressIndeterminate = indeterminate.takeIf { hasProgress },
            category = notification.category,
        )
    }

    /** Whether the notification shows a progress bar at all. */
    fun hasProgressBar(max: Int, indeterminate: Boolean): Boolean = indeterminate || max > 0

    /**
     * A download or upload bar that is still moving. Some apps post one
     * without marking it ongoing and update it every second; a computer
     * would pop it up again and again. The finished one still goes through.
     */
    fun isRunningProgress(max: Int, progress: Int, indeterminate: Boolean): Boolean =
        indeterminate || (max > 0 && progress < max)

    fun appName(packageManager: PackageManager, packageName: String): String =
        runCatching {
            packageManager.getApplicationLabel(packageManager.getApplicationInfo(packageName, 0)).toString()
        }.getOrDefault(packageName)

    private fun actionsOf(notification: Notification): List<PlatformNotificationAction> =
        notification.actions.orEmpty().mapIndexedNotNull { index, action ->
            if (action.actionIntent == null) {
                return@mapIndexedNotNull null
            }

            PlatformNotificationAction(
                id = index.toString(),
                title = action.title?.toString().orEmpty(),
                isReply = action.remoteInputs.orEmpty().any { it.allowFreeFormInput },
            )
        }

    @Suppress("DEPRECATION")
    private fun legacyImportance(notification: Notification): Int = when {
        notification.priority <= Notification.PRIORITY_MIN -> NotificationManager.IMPORTANCE_MIN
        notification.priority == Notification.PRIORITY_LOW -> NotificationManager.IMPORTANCE_LOW
        notification.priority == Notification.PRIORITY_DEFAULT -> NotificationManager.IMPORTANCE_DEFAULT
        notification.priority >= Notification.PRIORITY_HIGH -> NotificationManager.IMPORTANCE_HIGH
        else -> UNKNOWN_IMPORTANCE
    }
}
