package io.sofluffy.ferret_apps

import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.drawable.Drawable
import android.util.LruCache
import java.io.ByteArrayOutputStream

/** Small PNGs of app icons, cached per package. */
internal object AppIcons {
    private const val LAUNCHER_ICON_PX = 72

    private val cache = LruCache<String, ByteArray>(256)

    fun launcherIcon(context: Context, packageName: String): ByteArray? {
        cache.get(packageName)?.let { return it }

        val bytes = render(context, packageName) ?: return null
        cache.put(packageName, bytes)
        return bytes
    }

    private fun render(context: Context, packageName: String): ByteArray? {
        val drawable = runCatching { context.packageManager.getApplicationIcon(packageName) }
            .getOrNull() ?: return null

        return runCatching { toPng(drawable) }.getOrNull()
    }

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
