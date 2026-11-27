package io.sofluffy.ferret_system.widgets

import android.content.Context
import androidx.glance.GlanceId
import androidx.glance.action.ActionParameters
import androidx.glance.appwidget.action.ActionCallback
import io.sofluffy.ferret_system.FerretRuntime
import io.sofluffy.ferret_system.TaskerRequest
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext

/**
 * Ring from the Your computer widget: the same request a Tasker action
 * makes, so Ferret starts if needed and a notice says why when it can't.
 */
class RingAction : ActionCallback {
    override suspend fun onAction(context: Context, glanceId: GlanceId, parameters: ActionParameters) {
        val device = parameters[deviceId] ?: return
        withContext(Dispatchers.Main) {
            FerretRuntime.wake(context)
            FerretRuntime.dispatch(TaskerRequest.command("ring", device))
        }
    }

    companion object {
        val deviceId = ActionParameters.Key<String>("device_id")
    }
}
