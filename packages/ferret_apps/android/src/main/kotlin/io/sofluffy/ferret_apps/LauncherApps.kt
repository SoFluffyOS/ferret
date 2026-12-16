package io.sofluffy.ferret_apps

import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager

/** The apps with an icon in the launcher, through the `<queries>` launcher filter. */
internal object LauncherApps {
    fun list(context: Context): List<LauncherApp> {
        val packageManager = context.packageManager
        val launcher = Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER)

        @Suppress("DEPRECATION")
        val activities = packageManager.queryIntentActivities(launcher, 0)
        return activities
            .map { it.activityInfo.packageName }
            .distinct()
            .filter { it != context.packageName }
            .map { packageName ->
                LauncherApp(
                    packageName = packageName,
                    label = labelOf(packageManager, packageName),
                    icon = AppIcons.launcherIcon(context, packageName),
                )
            }
            .sortedBy { it.label.lowercase() }
    }

    private fun labelOf(packageManager: PackageManager, packageName: String): String =
        runCatching {
            packageManager.getApplicationLabel(packageManager.getApplicationInfo(packageName, 0)).toString()
        }.getOrDefault(packageName)
}
