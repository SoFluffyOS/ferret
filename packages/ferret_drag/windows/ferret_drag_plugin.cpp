#include "ferret_drag_plugin.h"

#include <flutter/method_result_functions.h>
#include <flutter/standard_method_codec.h>
#include <ole2.h>
#include <shlobj.h>

#include <optional>
#include <string>
#include <utility>

#include "drag_data.h"
#include "pictures.h"

using flutter::EncodableList;
using flutter::EncodableMap;
using flutter::EncodableValue;
using Microsoft::WRL::ComPtr;

namespace ferret_drag {
namespace {

constexpr char kChannel[] = "io.sofluffy.ferret/drag";
constexpr wchar_t kStarterClass[] = L"FerretDragStarter";
constexpr UINT kStartMessage = WM_APP + 1;

// The dragged picture's longest side, in points.
constexpr int kPictureSide = 72;

std::wstring Utf16(const std::string& text) {
  int length = ::MultiByteToWideChar(CP_UTF8, 0, text.data(),
                                     static_cast<int>(text.size()), nullptr, 0);
  std::wstring wide(static_cast<size_t>(length), L'\0');
  ::MultiByteToWideChar(CP_UTF8, 0, text.data(), static_cast<int>(text.size()),
                        wide.data(), length);
  return wide;
}

std::string Utf8(const std::wstring& text) {
  int length = ::WideCharToMultiByte(CP_UTF8, 0, text.data(),
                                     static_cast<int>(text.size()), nullptr, 0,
                                     nullptr, nullptr);
  std::string bytes(static_cast<size_t>(length), '\0');
  ::WideCharToMultiByte(CP_UTF8, 0, text.data(), static_cast<int>(text.size()),
                        bytes.data(), length, nullptr, nullptr);
  return bytes;
}

template <typename T>
const T* Lookup(const EncodableMap& map, const char* key) {
  auto found = map.find(EncodableValue(key));
  return found == map.end() ? nullptr : std::get_if<T>(&found->second);
}

std::string StringOf(const EncodableMap& map, const char* key) {
  const auto* text = Lookup<std::string>(map, key);
  return text == nullptr ? std::string() : *text;
}

bool BoolOf(const EncodableMap& map, const char* key) {
  const bool* value = Lookup<bool>(map, key);
  return value != nullptr && *value;
}

int64_t ViewOf(const EncodableMap& map) {
  auto found = map.find(EncodableValue("view"));
  return found == map.end() || found->second.IsNull()
             ? -1
             : found->second.LongValue();
}

const char* NameOf(DragContent content) {
  switch (content) {
    case DragContent::kText:
      return "text";
    case DragContent::kLink:
      return "link";
    default:
      return "files";
  }
}

bool IsPressed() {
  int button = ::GetSystemMetrics(SM_SWAPBUTTON) != 0 ? VK_RBUTTON : VK_LBUTTON;
  return (::GetAsyncKeyState(button) & 0x8000) != 0;
}

}  // namespace

// static
void FerretDragPlugin::RegisterWithRegistrar(
    flutter::PluginRegistrarWindows* registrar) {
  registrar->AddPlugin(std::make_unique<FerretDragPlugin>(registrar));
}

FerretDragPlugin::FerretDragPlugin(flutter::PluginRegistrarWindows* registrar)
    : registrar_(registrar),
      channel_(std::make_shared<flutter::MethodChannel<EncodableValue>>(
          registrar->messenger(), kChannel,
          &flutter::StandardMethodCodec::GetInstance())) {
  ole_started_ = SUCCEEDED(::OleInitialize(nullptr));
  channel_->SetMethodCallHandler([this](const auto& call, auto result) {
    OnCall(call, std::move(result));
  });

  WNDCLASSW starter = {};
  starter.lpfnWndProc = StarterProc;
  starter.hInstance = ::GetModuleHandleW(nullptr);
  starter.lpszClassName = kStarterClass;
  ::RegisterClassW(&starter);
  starter_ =
      ::CreateWindowExW(0, kStarterClass, L"", 0, 0, 0, 0, 0, HWND_MESSAGE,
                        nullptr, starter.hInstance, nullptr);
  ::SetWindowLongPtrW(starter_, GWLP_USERDATA,
                      reinterpret_cast<LONG_PTR>(this));
}

// The engine is already gone here, so the channel's handler is left alone.
FerretDragPlugin::~FerretDragPlugin() {
  ::SetWindowLongPtrW(starter_, GWLP_USERDATA, 0);
  ::DestroyWindow(starter_);
  for (auto& [view, target] : targets_) {
    target->Revoke();
  }
  targets_.clear();
  drag_data_ = nullptr;
  if (ole_started_) {
    ::OleUninitialize();
  }
}

void FerretDragPlugin::OnCall(
    const flutter::MethodCall<EncodableValue>& call,
    std::unique_ptr<flutter::MethodResult<EncodableValue>> result) {
  const auto* arguments = std::get_if<EncodableMap>(call.arguments());
  if (arguments == nullptr) {
    result->NotImplemented();
    return;
  }

  const std::string& method = call.method_name();
  int64_t view = ViewOf(*arguments);
  if (method == "watch") {
    Watch(view);
    result->Success();
    return;
  }
  if (method == "setDropAllowed") {
    auto target = targets_.find(view);
    if (target != targets_.end()) {
      target->second->set_allowed(BoolOf(*arguments, "allowed"));
    }
    result->Success();
    return;
  }

  HWND window = WindowOf(view);
  ComPtr<IDataObject> data;
  if (method == "startFiles") {
    std::vector<std::wstring> paths;
    if (const auto* list = Lookup<EncodableList>(*arguments, "paths")) {
      for (const EncodableValue& path : *list) {
        paths.push_back(Utf16(std::get<std::string>(path)));
      }
    }
    data = FilesToDrag(paths);
  } else if (method == "startPromisedFiles") {
    if (const auto* files = Lookup<EncodableList>(*arguments, "files")) {
      data = PromisedToDrag(window, *files);
    }
  } else if (method == "startText") {
    std::wstring text = Utf16(StringOf(*arguments, "text"));
    ComPtr<DragData> drag = Microsoft::WRL::Make<DragData>();
    drag->AddText(text);
    if (BoolOf(*arguments, "isLink")) {
      drag->AddLink(text);
    }
    data = drag;
  } else {
    result->NotImplemented();
    return;
  }
  result->Success(EncodableValue(Start(window, data)));
}

HWND FerretDragPlugin::WindowOf(int64_t view) const {
  std::shared_ptr<flutter::FlutterView> found = registrar_->GetViewById(view);
  return found == nullptr ? nullptr : found->GetNativeWindow();
}

void FerretDragPlugin::Watch(int64_t view) {
  for (auto item = targets_.begin(); item != targets_.end();) {
    item = item->second->registered() ? std::next(item) : targets_.erase(item);
  }

  HWND window = WindowOf(view);
  if (window == nullptr || targets_.count(view) != 0) {
    return;
  }
  ComPtr<DropTarget> target =
      Microsoft::WRL::Make<DropTarget>(window, EventsFor(view, window));
  if (target->Register()) {
    targets_[view] = target;
  }
}

DropEvents FerretDragPlugin::EventsFor(int64_t view, HWND window) {
  auto at = [view, window](POINT point) {
    double scale = ::GetDpiForWindow(window) / 96.0;
    return EncodableMap{
        {EncodableValue("view"), EncodableValue(view)},
        {EncodableValue("x"), EncodableValue(point.x / scale)},
        {EncodableValue("y"), EncodableValue(point.y / scale)},
    };
  };

  DropEvents events;
  events.is_own_drag = [this]() { return dragging_; };
  events.entered = [this, at](POINT point, const DropPreview& preview) {
    EncodableMap arguments = at(point);
    arguments[EncodableValue("count")] = EncodableValue(preview.count);
    arguments[EncodableValue("content")] =
        EncodableValue(NameOf(preview.content));
    arguments[EncodableValue("fromApp")] = EncodableValue(dragging_);
    Send("entered", std::move(arguments));
  };
  events.moved = [this, at](POINT point) { Send("moved", at(point)); };
  events.exited = [this, at]() { Send("exited", at(POINT{})); };
  events.dropped = [this, at](POINT point, DropData drop) {
    EncodableMap arguments = at(point);
    if (drop.content == DragContent::kFiles) {
      EncodableList paths;
      for (const std::wstring& path : drop.paths) {
        paths.push_back(EncodableValue(Utf8(path)));
      }
      arguments[EncodableValue("paths")] = EncodableValue(paths);
      Send("files", std::move(arguments));
      return;
    }
    arguments[EncodableValue("text")] = EncodableValue(Utf8(drop.text));
    arguments[EncodableValue("isLink")] =
        EncodableValue(drop.content == DragContent::kLink);
    Send("text", std::move(arguments));
  };
  return events;
}

void FerretDragPlugin::Send(const char* method, EncodableMap arguments) {
  channel_->InvokeMethod(
      method, std::make_unique<EncodableValue>(std::move(arguments)));
}

ComPtr<IDataObject> FerretDragPlugin::PromisedToDrag(
    HWND window, const EncodableList& files) {
  std::vector<PromisedFile> promised;
  std::vector<uint8_t> image;
  for (const EncodableValue& value : files) {
    const auto& file = std::get<EncodableMap>(value);
    promised.push_back({StringOf(file, "id"), Utf16(StringOf(file, "name"))});
    const auto* bytes = Lookup<std::vector<uint8_t>>(file, "image");
    if (image.empty() && bytes != nullptr) {
      image = *bytes;
    }
  }

  // Another app may still be reading after this plugin is gone.
  std::weak_ptr<flutter::MethodChannel<EncodableValue>> weak = channel_;
  ComPtr<DragData> data = Microsoft::WRL::Make<DragData>();
  data->AddFiles(
      std::move(promised),
      [weak](const std::string& id,
             std::function<void(std::optional<std::wstring>)> done) {
        std::shared_ptr<flutter::MethodChannel<EncodableValue>> channel =
            weak.lock();
        if (channel == nullptr) {
          done(std::nullopt);
          return;
        }
        channel->InvokeMethod(
            "fetch",
            std::make_unique<EncodableValue>(
                EncodableMap{{EncodableValue("id"), EncodableValue(id)}}),
            std::make_unique<flutter::MethodResultFunctions<EncodableValue>>(
                [done](const EncodableValue* path) {
                  const auto* text = path == nullptr
                                         ? nullptr
                                         : std::get_if<std::string>(path);
                  done(text == nullptr ? std::nullopt
                                       : std::make_optional(Utf16(*text)));
                },
                [done](const std::string&, const std::string&,
                       const EncodableValue*) { done(std::nullopt); },
                [done]() { done(std::nullopt); }));
      });

  SHDRAGIMAGE picture = {};
  UINT dpi = window == nullptr ? 96 : ::GetDpiForWindow(window);
  picture.hbmpDragImage =
      DragBitmap(image, ::MulDiv(kPictureSide, static_cast<int>(dpi), 96),
                 &picture.sizeDragImage);
  if (picture.hbmpDragImage != nullptr) {
    picture.ptOffset =
        POINT{picture.sizeDragImage.cx / 2, picture.sizeDragImage.cy / 2};
    picture.crColorKey = CLR_NONE;
    ComPtr<IDragSourceHelper> helper;
    if (FAILED(::CoCreateInstance(CLSID_DragDropHelper, nullptr,
                                  CLSCTX_INPROC_SERVER,
                                  IID_PPV_ARGS(&helper))) ||
        FAILED(helper->InitializeFromBitmap(&picture, data.Get()))) {
      ::DeleteObject(picture.hbmpDragImage);
    }
  }
  return data;
}

// A drag runs a loop of its own until it ends, which must not happen inside
// a call from Dart: Dart shares this thread and has to go on meanwhile.
bool FerretDragPlugin::Start(HWND window, ComPtr<IDataObject> data) {
  if (window == nullptr || data == nullptr || dragging_ ||
      drag_data_ != nullptr || !IsPressed()) {
    return false;
  }
  drag_window_ = window;
  drag_data_ = data;
  if (!::PostMessageW(starter_, kStartMessage, 0, 0)) {
    drag_data_ = nullptr;
    return false;
  }
  return true;
}

void FerretDragPlugin::RunDrag() {
  ComPtr<IDataObject> data;
  data.Swap(drag_data_);
  HWND window = drag_window_;
  if (data == nullptr || !IsPressed()) {
    return;
  }

  HWND starter = starter_;
  dragging_ = true;
  DWORD effect = DROPEFFECT_NONE;
  ::SHDoDragDrop(window, data.Get(), nullptr,
                 DROPEFFECT_COPY | DROPEFFECT_LINK, &effect);

  // The drag ate the release Flutter waits for, which would leave its press
  // held down.
  if (::IsWindow(window)) {
    POINT point = {};
    ::GetCursorPos(&point);
    ::ScreenToClient(window, &point);
    ::PostMessageW(window, WM_LBUTTONUP, 0, MAKELPARAM(point.x, point.y));
  }
  // The app may have quit meanwhile, and this plugin with it.
  if (::IsWindow(starter)) {
    dragging_ = false;
  }
}

// static
LRESULT CALLBACK FerretDragPlugin::StarterProc(HWND window, UINT message,
                                               WPARAM wparam, LPARAM lparam) {
  if (message == kStartMessage) {
    auto* plugin = reinterpret_cast<FerretDragPlugin*>(
        ::GetWindowLongPtrW(window, GWLP_USERDATA));
    if (plugin != nullptr) {
      plugin->RunDrag();
    }
    return 0;
  }
  return ::DefWindowProcW(window, message, wparam, lparam);
}

}  // namespace ferret_drag
