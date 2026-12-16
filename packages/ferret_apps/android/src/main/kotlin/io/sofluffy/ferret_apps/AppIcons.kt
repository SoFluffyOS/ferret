package io.sofluffy.ferret_apps

import android.content.Context
import android.content.pm.ResolveInfo
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.drawable.Drawable
import android.util.LruCache
import java.io.ByteArrayOutputStream

/**
 * Small PNGs of launcher icons, cached per launcher activity and install:
 * an app updated with a new icon gets it.
 */
internal object AppIcons {
    private const val LAUNCHER_ICON_PX = 72

    private val cache = LruCache<String, ByteArray>(256)

    fun launcherIcon(context: Context, activity: ResolveInfo): ByteArray? {
        val info = activity.activityInfo
        val key = "${info.packageName}/${info.name}@${installedAt(context, info.packageName)}"
        cache.get(key)?.let { return it }

        // The launcher activity's own icon when it has one, the app's
        // otherwise, as the phone's launcher shows it.
        val drawable = runCatching { activity.loadIcon(context.packageManager) }
            .getOrNull() ?: return null
        val bytes = runCatching { toPng(drawable) }.getOrNull() ?: return null
        cache.put(key, bytes)
        return bytes
    }

    /** When [packageName] was last installed or updated: 0 when unknown. */
    private fun installedAt(context: Context, packageName: String): Long =
        runCatching {
            @Suppress("DEPRECATION")
            context.packageManager.getPackageInfo(packageName, 0).lastUpdateTime
        }.getOrDefault(0L)

    private fun toPng(drawable: Drawable): ByteArray {
        val bitmap = Bitmap.createBitmap(LAUNCHER_ICON_PX, LAUNCHER_ICON_PX, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bitmap)
        drawable.setBounds(0, 0, LAUNCHER_ICON_PX, LAUNCHER_ICON_PX)
        drawable.draw(canvas)

        val output = ByteArrayOutputStream()
        bitmap.compress(Bitmap.CompressFormat.PNG, 100, output)
        bitmap.recycle()
        return output.toByteArray()
    }
}
