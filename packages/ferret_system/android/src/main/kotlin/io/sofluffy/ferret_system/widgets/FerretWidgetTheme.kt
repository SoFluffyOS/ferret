package io.sofluffy.ferret_system.widgets

import android.os.Build
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color
import androidx.glance.GlanceTheme
import androidx.glance.material3.ColorProviders

/**
 * Material You's colors from the wallpaper on Android 12 and later, and
 * Ferret's amber before that.
 */
@Composable
fun FerretWidgetTheme(content: @Composable () -> Unit) {
    val colors = when {
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.S -> GlanceTheme.colors
        else -> FerretColors
    }
    GlanceTheme(colors = colors, content = content)
}

private val amber = Color(0xFFE39A33)
private val cream = Color(0xFFF5EBDC)
private val bark = Color(0xFF2B2320)
private val night = Color(0xFF16110F)

private val FerretColors = ColorProviders(
    light = lightColorScheme(
        primary = Color(0xFF8A5100),
        onPrimary = Color.White,
        primaryContainer = amber,
        onPrimaryContainer = bark,
        secondaryContainer = Color(0xFFEBDDC8),
        onSecondaryContainer = bark,
        background = cream,
        surface = cream,
        onSurface = bark,
        onSurfaceVariant = Color(0xFF6B5E55),
        surfaceVariant = Color(0xFFEBDDC8),
    ),
    dark = darkColorScheme(
        primary = amber,
        onPrimary = bark,
        primaryContainer = Color(0xFF6B4110),
        onPrimaryContainer = cream,
        secondaryContainer = Color(0xFF3D332E),
        onSecondaryContainer = cream,
        background = night,
        surface = bark,
        onSurface = cream,
        onSurfaceVariant = Color(0xFFCDBFB3),
        surfaceVariant = Color(0xFF3D332E),
    ),
)
