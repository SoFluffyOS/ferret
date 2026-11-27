package io.sofluffy.ferret_system.widgets

import android.content.Context
import androidx.compose.runtime.Composable
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.ColorFilter
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.GlanceTheme
import androidx.glance.Image
import androidx.glance.ImageProvider
import androidx.glance.LocalContext
import androidx.glance.LocalSize
import androidx.glance.action.Action
import androidx.glance.action.actionParametersOf
import androidx.glance.action.clickable
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.GlanceAppWidgetReceiver
import androidx.glance.appwidget.SizeMode
import androidx.glance.appwidget.action.actionRunCallback
import androidx.glance.appwidget.action.actionStartActivity
import androidx.glance.appwidget.appWidgetBackground
import androidx.glance.appwidget.components.CircleIconButton
import androidx.glance.appwidget.components.FilledButton
import androidx.glance.appwidget.cornerRadius
import androidx.glance.appwidget.provideContent
import androidx.glance.background
import androidx.glance.layout.Alignment
import androidx.glance.layout.Box
import androidx.glance.layout.Column
import androidx.glance.layout.Row
import androidx.glance.layout.Spacer
import androidx.glance.layout.fillMaxSize
import androidx.glance.layout.fillMaxWidth
import androidx.glance.layout.height
import androidx.glance.layout.padding
import androidx.glance.layout.size
import androidx.glance.layout.width
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import androidx.glance.text.TextStyle
import io.sofluffy.ferret_system.ClipboardActivity
import io.sofluffy.ferret_system.R
import io.sofluffy.ferret_system.WidgetDeviceMessage

/**
 * Your computer at a glance: its name, whether it's connected, and buttons
 * to send it what you copied or ring it. A connected computer goes first,
 * then the one seen last.
 */
class YourComputerWidget : GlanceAppWidget() {
    override val sizeMode: SizeMode = SizeMode.Exact

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        val state = HomeWidgets.state(context)
        provideContent {
            val current by state.collectAsState()
            FerretWidgetTheme {
                YourComputer(current)
            }
        }
    }
}

class YourComputerReceiver : GlanceAppWidgetReceiver() {
    override val glanceAppWidget: GlanceAppWidget = YourComputerWidget()
}

/** Below this height the widget is one row: 4×1. */
private val tallHeight = 100.dp

/** Below this width Send loses its label, as at 2×2. */
private val wideWidth = 220.dp

@Composable
private fun YourComputer(state: HomeWidgetState) {
    val context = LocalContext.current
    val open = openFerret(context)
    val computer = state.computer
    val size = LocalSize.current
    val tall = size.height >= tallHeight
    val labelled = size.width >= wideWidth
    Box(
        contentAlignment = Alignment.CenterStart,
        modifier = GlanceModifier
            .fillMaxSize()
            .appWidgetBackground()
            .cornerRadius(android.R.dimen.system_app_widget_background_radius)
            .background(GlanceTheme.colors.widgetBackground)
            .padding(horizontal = 16.dp, vertical = 8.dp),
    ) {
        if (computer == null) {
            Text(
                text = context.getString(R.string.ferret_system_widget_no_computer),
                style = TextStyle(color = GlanceTheme.colors.onSurface, fontSize = 14.sp),
                modifier = open?.let { GlanceModifier.clickable(it) } ?: GlanceModifier,
            )
            return@Box
        }

        val status = WidgetText.stateOf(context, computer, state.paused, System.currentTimeMillis())
        if (tall) {
            Column(modifier = GlanceModifier.fillMaxSize()) {
                Heading(computer, status, open)
                Spacer(modifier = GlanceModifier.defaultWeight())
                Row(modifier = GlanceModifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
                    SendButton(context, computer, labelled, GlanceModifier.defaultWeight())
                    Spacer(modifier = GlanceModifier.width(8.dp))
                    RingButton(context, computer)
                }
            }
            return@Box
        }

        Row(modifier = GlanceModifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
            Box(modifier = GlanceModifier.defaultWeight()) {
                Heading(computer, status, open)
            }
            Spacer(modifier = GlanceModifier.width(8.dp))
            SendButton(context, computer, labelled, GlanceModifier)
            Spacer(modifier = GlanceModifier.width(8.dp))
            RingButton(context, computer)
        }
    }
}

@Composable
private fun Heading(computer: WidgetDeviceMessage, status: String, open: Action?) {
    Row(
        verticalAlignment = Alignment.CenterVertically,
        modifier = open?.let { GlanceModifier.clickable(it) } ?: GlanceModifier,
    ) {
        Image(
            provider = ImageProvider(R.drawable.ferret_system_widget_laptop),
            contentDescription = null,
            colorFilter = ColorFilter.tint(GlanceTheme.colors.primary),
            modifier = GlanceModifier.size(24.dp),
        )
        Spacer(modifier = GlanceModifier.width(12.dp))
        Column {
            Text(
                text = computer.name,
                maxLines = 1,
                style = TextStyle(
                    color = GlanceTheme.colors.onSurface,
                    fontSize = 16.sp,
                    fontWeight = FontWeight.Medium,
                ),
            )
            Spacer(modifier = GlanceModifier.height(2.dp))
            Text(
                text = status,
                maxLines = 1,
                style = TextStyle(color = GlanceTheme.colors.onSurfaceVariant, fontSize = 12.sp),
            )
        }
    }
}

@Composable
private fun SendButton(context: Context, computer: WidgetDeviceMessage, labelled: Boolean, modifier: GlanceModifier) {
    val send = actionStartActivity(ClipboardActivity.intent(context, "widget", computer.id))
    val icon = ImageProvider(R.drawable.ferret_system_widget_clipboard)
    if (labelled) {
        FilledButton(
            text = context.getString(R.string.ferret_system_widget_send),
            onClick = send,
            icon = icon,
            modifier = modifier,
        )
        return
    }

    CircleIconButton(
        imageProvider = icon,
        contentDescription = context.getString(R.string.ferret_system_action_send_clipboard),
        onClick = send,
    )
}

@Composable
private fun RingButton(context: Context, computer: WidgetDeviceMessage) {
    CircleIconButton(
        imageProvider = ImageProvider(R.drawable.ferret_system_widget_ring),
        contentDescription = context.getString(R.string.ferret_system_widget_ring),
        onClick = actionRunCallback<RingAction>(actionParametersOf(RingAction.deviceId to computer.id)),
        backgroundColor = GlanceTheme.colors.secondaryContainer,
        contentColor = GlanceTheme.colors.onSecondaryContainer,
    )
}
