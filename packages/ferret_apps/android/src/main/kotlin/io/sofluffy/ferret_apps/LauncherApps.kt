package io.sofluffy.ferret_apps

import android.content.Context
import android.content.Intent

/** The apps with an icon in the launcher, through the `<queries>` launcher filter. */
internal object LauncherApps {
    fun list(context: Context): List<LauncherApp> {
        val packageManager = context.packageManager
        val launcher = Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER)

        @Suppress("DEPRECATION")
        val activities = packageManager.queryIntentActivities(launcher, 0)
        return activities
            .distinctBy { it.activityInfo.packageName }
            .filter { it.activityInfo.packageName != context.packageName }
            .map { activity ->
                val packageName = activity.activityInfo.packageName
                LauncherApp(
                    packageName = packageName,
                    // As the phone's launcher shows it: the launcher
                    // activity's own name when it has one, the app's
                    // otherwise.
                    label = runCatching { activity.loadLabel(packageManager).toString() }
                        .getOrDefault(packageName),
                    icon = AppIcons.launcherIcon(context, activity),
                )
            }
            .sortedBy { it.label.lowercase() }
    }
}
