package io.sofluffy.ferret_system.widgets

import android.content.Context
import androidx.compose.runtime.Composable
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.GlanceTheme
import androidx.glance.ImageProvider
import androidx.glance.LocalContext
import androidx.glance.action.actionParametersOf
import androidx.glance.action.clickable
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.GlanceAppWidgetReceiver
import androidx.glance.appwidget.SizeMode
import androidx.glance.appwidget.action.actionRunCallback
import androidx.glance.appwidget.components.Scaffold
import androidx.glance.appwidget.components.TitleBar
import androidx.glance.appwidget.cornerRadius
import androidx.glance.appwidget.lazy.LazyColumn
import androidx.glance.appwidget.lazy.items
import androidx.glance.appwidget.provideContent
import androidx.glance.background
import androidx.glance.layout.Column
import androidx.glance.layout.Spacer
import androidx.glance.layout.fillMaxSize
import androidx.glance.layout.fillMaxWidth
import androidx.glance.layout.height
import androidx.glance.layout.padding
import androidx.glance.semantics.contentDescription
import androidx.glance.semantics.semantics
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import androidx.glance.text.TextStyle
import io.sofluffy.ferret_system.R
import io.sofluffy.ferret_system.WidgetClipMessage

/**
 * The last clips that arrived from your other devices, one line each. Tap
 * one to put it on this phone's clipboard. Private clips and one-time codes
 * never get here, and no clip shows while Ferret is paused.
 */
class RecentClipsWidget : GlanceAppWidget() {
    override val sizeMode: SizeMode = SizeMode.Exact

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        val state = HomeWidgets.state(context)
        provideContent {
            val current by state.collectAsState()
            FerretWidgetTheme {
                RecentClips(current.shownClips, current.paused)
            }
        }
    }
}

class RecentClipsReceiver : GlanceAppWidgetReceiver() {
    override val glanceAppWidget: GlanceAppWidget = RecentClipsWidget()
}

@Composable
private fun RecentClips(clips: List<WidgetClipMessage>, paused: Boolean) {
    val context = LocalContext.current
    val title = context.getString(R.string.ferret_system_widget_recent_clips_name)
    Scaffold(
        titleBar = {
            TitleBar(
                startIcon = ImageProvider(R.drawable.ferret_system_status),
                title = title,
                iconColor = GlanceTheme.colors.primary,
                modifier = openFerret(context)?.let { GlanceModifier.clickable(it) } ?: GlanceModifier,
            )
        },
        modifier = GlanceModifier.fillMaxSize(),
    ) {
        if (clips.isEmpty()) {
            val empty = when (paused) {
                true -> R.string.ferret_system_tile_paused
                false -> R.string.ferret_system_widget_recent_clips_empty
            }
            Text(
                text = context.getString(empty),
                style = TextStyle(color = GlanceTheme.colors.onSurfaceVariant, fontSize = 14.sp),
                modifier = GlanceModifier.fillMaxWidth().padding(bottom = 12.dp),
            )
            return@Scaffold
        }

        LazyColumn(modifier = GlanceModifier.fillMaxSize()) {
            items(clips, itemId = { it.id.hashCode().toLong() }) { clip ->
                Column(modifier = GlanceModifier.fillMaxWidth().padding(bottom = 6.dp)) {
                    ClipRow(context, clip)
                }
            }
        }
    }
}

@Composable
private fun ClipRow(context: Context, clip: WidgetClipMessage) {
    val copy = actionRunCallback<CopyClipAction>(actionParametersOf(CopyClipAction.clipId to clip.id))
    val from = "${clip.deviceName} · ${WidgetText.timeOf(context, clip.atMs)}"
    val description = context.getString(R.string.ferret_system_widget_copy_clip, clip.preview, from)
    Column(
        modifier = GlanceModifier
            .fillMaxWidth()
            .cornerRadius(12.dp)
            .background(GlanceTheme.colors.secondaryContainer)
            .padding(horizontal = 12.dp, vertical = 8.dp)
            .clickable(copy)
            .semantics { contentDescription = description },
    ) {
        Text(
            text = clip.preview,
            maxLines = 1,
            style = TextStyle(
                color = GlanceTheme.colors.onSecondaryContainer,
                fontSize = 14.sp,
                fontWeight = FontWeight.Medium,
            ),
        )
        Spacer(modifier = GlanceModifier.height(2.dp))
        Text(
            text = from,
            maxLines = 1,
            style = TextStyle(color = GlanceTheme.colors.onSurfaceVariant, fontSize = 12.sp),
        )
    }
}
