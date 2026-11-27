package io.sofluffy.ferret_system.widgets

import android.content.Context
import android.os.Build
import android.widget.Toast
import androidx.glance.GlanceId
import androidx.glance.action.ActionParameters
import androidx.glance.appwidget.action.ActionCallback
import io.sofluffy.ferret_system.FerretRuntime
import io.sofluffy.ferret_system.R
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext

/**
 * A clip tapped in the Recent clips widget: Ferret puts it on the clipboard
 * from its history, so it isn't sent back out as a new copy.
 */
class CopyClipAction : ActionCallback {
    override suspend fun onAction(context: Context, glanceId: GlanceId, parameters: ActionParameters) {
        val id = parameters[clipId] ?: return
        val copied = FerretRuntime.copyClip(id)
        if (!copied) {
            HomeWidgets.forgetClip(context, id)
        }

        // Android 13 and later confirm a copy themselves.
        if (copied && Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            return
        }

        val message = when (copied) {
            true -> R.string.ferret_system_widget_copied
            false -> R.string.ferret_system_widget_clip_gone
        }
        withContext(Dispatchers.Main) {
            Toast.makeText(context, message, Toast.LENGTH_SHORT).show()
        }
    }

    companion object {
        val clipId = ActionParameters.Key<String>("clip_id")
    }
}
