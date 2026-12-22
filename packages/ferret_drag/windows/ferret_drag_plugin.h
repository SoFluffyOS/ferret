#ifndef FLUTTER_PLUGIN_FERRET_DRAG_PLUGIN_H_
#define FLUTTER_PLUGIN_FERRET_DRAG_PLUGIN_H_

#include <flutter/encodable_value.h>
#include <flutter/method_channel.h>
#include <flutter/plugin_registrar_windows.h>
#include <objidl.h>
#include <wrl/client.h>

#include <map>
#include <memory>

#include "drop_target.h"

namespace ferret_drag {

class FerretDragPlugin : public flutter::Plugin {
 public:
  static void RegisterWithRegistrar(flutter::PluginRegistrarWindows* registrar);

  explicit FerretDragPlugin(flutter::PluginRegistrarWindows* registrar);
  ~FerretDragPlugin() override;

  FerretDragPlugin(const FerretDragPlugin&) = delete;
  FerretDragPlugin& operator=(const FerretDragPlugin&) = delete;

 private:
  static LRESULT CALLBACK StarterProc(HWND window, UINT message, WPARAM wparam,
                                      LPARAM lparam);

  void OnCall(
      const flutter::MethodCall<flutter::EncodableValue>& call,
      std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result);

  HWND WindowOf(int64_t view) const;
  void Watch(int64_t view);
  DropEvents EventsFor(int64_t view, HWND window);
  void Send(const char* method, flutter::EncodableMap arguments);

  Microsoft::WRL::ComPtr<IDataObject> PromisedToDrag(
      HWND window, const flutter::EncodableList& files);
  bool Start(HWND window, Microsoft::WRL::ComPtr<IDataObject> data);
  void RunDrag();

  flutter::PluginRegistrarWindows* registrar_;
  std::shared_ptr<flutter::MethodChannel<flutter::EncodableValue>> channel_;
  std::map<int64_t, Microsoft::WRL::ComPtr<DropTarget>> targets_;
  HWND starter_ = nullptr;
  HWND drag_window_ = nullptr;
  Microsoft::WRL::ComPtr<IDataObject> drag_data_;
  bool dragging_ = false;
  bool ole_started_ = false;
};

}  // namespace ferret_drag

#endif  // FLUTTER_PLUGIN_FERRET_DRAG_PLUGIN_H_
