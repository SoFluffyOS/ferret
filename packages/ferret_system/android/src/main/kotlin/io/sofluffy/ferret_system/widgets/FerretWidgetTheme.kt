package io.sofluffy.ferret_system.widgets

import android.os.Build
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color
import androidx.glance.GlanceTheme
import androidx.glance.color.ColorProvider
import androidx.glance.color.colorProviders

/**
 * Material You's colors from the wallpaper on Android 12 and later, and
 * Ferret's amber before that. Before Android 12 the light or dark half is
 * picked when the widget is drawn, so [HomeWidgets] draws the widgets again
 * when dark theme turns on or off while Ferret runs.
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
private val brown = Color(0xFF8A5100)
private val sand = Color(0xFFEBDDC8)
private val umber = Color(0xFF3D332E)
private val stone = Color(0xFF6B5E55)
private val mist = Color(0xFFCDBFB3)
private val ember = Color(0xFF6B4110)
private val red = Color(0xFFBA1A1A)
private val rose = Color(0xFFFFB4AB)

private fun day(light: Color, dark: Color) = ColorProvider(day = light, night = dark)

private val FerretColors = colorProviders(
    primary = day(brown, amber),
    onPrimary = day(Color.White, bark),
    primaryContainer = day(amber, ember),
    onPrimaryContainer = day(bark, cream),
    secondary = day(stone, mist),
    onSecondary = day(Color.White, bark),
    secondaryContainer = day(sand, umber),
    onSecondaryContainer = day(bark, cream),
    tertiary = day(brown, amber),
    onTertiary = day(Color.White, bark),
    tertiaryContainer = day(sand, umber),
    onTertiaryContainer = day(bark, cream),
    error = day(red, rose),
    errorContainer = day(rose, red),
    onError = day(Color.White, bark),
    onErrorContainer = day(bark, cream),
    background = day(cream, night),
    onBackground = day(bark, cream),
    surface = day(cream, bark),
    onSurface = day(bark, cream),
    surfaceVariant = day(sand, umber),
    onSurfaceVariant = day(stone, mist),
    outline = day(stone, mist),
    inverseOnSurface = day(cream, bark),
    inverseSurface = day(bark, cream),
    inversePrimary = day(amber, brown),
    widgetBackground = day(cream, bark),
)
