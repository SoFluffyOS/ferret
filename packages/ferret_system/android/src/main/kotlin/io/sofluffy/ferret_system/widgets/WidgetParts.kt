package io.sofluffy.ferret_system.widgets

import android.content.Context
import androidx.glance.action.Action
import androidx.glance.appwidget.action.actionStartActivity

/** Opens Ferret, or does nothing when the launcher can't. */
internal fun openFerret(context: Context): Action? =
    context.packageManager.getLaunchIntentForPackage(context.packageName)?.let(::actionStartActivity)
