package io.sofluffy.ferret_apps

import android.content.Context
import io.flutter.embedding.engine.plugins.FlutterPlugin
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext

/** Lists the apps with a launcher icon, for Ferret's app pickers and Ferret Desktop. */
class FerretAppsPlugin : FlutterPlugin, AppsHostApi {
    private var context: Context? = null

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        AppsHostApi.setUp(binding.binaryMessenger, this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        AppsHostApi.setUp(binding.binaryMessenger, null)
        context = null
    }

    override suspend fun listLauncherApps(): List<LauncherApp> {
        val context = requireNotNull(context) { "Not attached to an engine" }

        return withContext(Dispatchers.IO) { LauncherApps.list(context) }
    }
}
