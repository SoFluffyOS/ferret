#include "include/ferret_drag/ferret_drag_plugin_c_api.h"

#include <flutter/plugin_registrar_windows.h>

#include "ferret_drag_plugin.h"

void FerretDragPluginCApiRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  ferret_drag::FerretDragPlugin::RegisterWithRegistrar(
      flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar));
}
