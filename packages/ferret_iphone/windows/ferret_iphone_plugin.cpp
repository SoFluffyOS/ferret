#include "ferret_iphone_plugin.h"

#include <flutter/plugin_registrar_windows.h>

#include <memory>

#include "apple_gatt_client.h"
#include "messages.g.h"

namespace ferret_iphone {

// static
void FerretIphonePlugin::RegisterWithRegistrar(
    flutter::PluginRegistrarWindows* registrar) {
  registrar->AddPlugin(
      std::make_unique<FerretIphonePlugin>(registrar->messenger()));
}

FerretIphonePlugin::FerretIphonePlugin(flutter::BinaryMessenger* messenger)
    : client_(std::make_shared<AppleGattClient>(messenger)) {
  AppleGattHostApi::SetUp(messenger, client_.get());
}

FerretIphonePlugin::~FerretIphonePlugin() {
  // The engine is gone by now: taking the handler off its messenger would
  // crash, and no message can come anymore.
  client_->Shutdown();
}

}  // namespace ferret_iphone
