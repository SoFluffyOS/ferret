#include "desktop_window.h"

#include <ferret_remote_input/injected_input.h>
#include <flutter/standard_method_codec.h>
#include <shellapi.h>
#include <windowsx.h>

#include "resource.h"

namespace {

constexpr char kChannel[] = "io.sofluffy.ferret/desktop";
constexpr wchar_t kKey[] = L"Software\\SoFluffy\\Ferret";
constexpr wchar_t kPlacementValue[] = L"WindowPlacement";
constexpr UINT kTrayMessage = WM_APP + 7;
constexpr UINT kTrayId = 1;

std::wstring Utf16FromUtf8(const std::string& text) {
  if (text.empty()) {
    return std::wstring();
  }
  int length = ::MultiByteToWideChar(CP_UTF8, 0, text.data(),
                                     static_cast<int>(text.size()), nullptr, 0);
  std::wstring wide(static_cast<size_t>(length), L'\0');
  ::MultiByteToWideChar(CP_UTF8, 0, text.data(), static_cast<int>(text.size()),
                        wide.data(), length);
  return wide;
}

const flutter::EncodableValue* Lookup(const flutter::EncodableMap& map,
                                      const char* key) {
  auto found = map.find(flutter::EncodableValue(key));
  if (found == map.end()) {
    return nullptr;
  }
  return &found->second;
}

bool BoolOf(const flutter::EncodableMap& map, const char* key) {
  const flutter::EncodableValue* value = Lookup(map, key);
  if (value == nullptr) {
    return false;
  }
  const bool* flag = std::get_if<bool>(value);
  return flag != nullptr && *flag;
}

std::string StringOf(const flutter::EncodableMap& map, const char* key) {
  const flutter::EncodableValue* value = Lookup(map, key);
  if (value == nullptr) {
    return std::string();
  }
  const std::string* text = std::get_if<std::string>(value);
  if (text == nullptr) {
    return std::string();
  }
  return *text;
}

int64_t IntOf(const flutter::EncodableMap& map, const char* key) {
  const flutter::EncodableValue* value = Lookup(map, key);
  if (value == nullptr || value->IsNull()) {
    return 0;
  }
  return value->LongValue();
}

bool IsCaptionButton(WPARAM hit) {
  return hit == HTCLOSE || hit == HTMINBUTTON || hit == HTMAXBUTTON;
}

bool StartsFrameLoop(WPARAM hit) {
  return hit == HTCAPTION || hit == HTSYSMENU || hit == HTSIZE ||
         (hit >= HTLEFT && hit <= HTBOTTOMRIGHT);
}

}  // namespace

DesktopWindow::DesktopWindow(HWND window, flutter::BinaryMessenger* messenger,
                             bool started_hidden)
    : window_(window),
      started_hidden_(started_hidden),
      taskbar_created_(::RegisterWindowMessageW(L"TaskbarCreated")),
      show_running_(::RegisterWindowMessageW(kShowRunningMessage)) {
  channel_ = std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
      messenger, kChannel, &flutter::StandardMethodCodec::GetInstance());
  channel_->SetMethodCallHandler(
      [this](const auto& call, auto result) { OnCall(call, std::move(result)); });
  popover_ =
      std::make_unique<TrayPopover>(window, kTrayId, [this](bool visible) {
        Invoke("popover.visible",
               std::make_unique<flutter::EncodableValue>(flutter::EncodableMap{
                   {flutter::EncodableValue("value"),
                    flutter::EncodableValue(visible)},
               }));
      });
}

DesktopWindow::~DesktopWindow() {
  popover_ = nullptr;
  channel_->SetMethodCallHandler(nullptr);
  RemoveTray();
}

void DesktopWindow::RestorePlacement() {
  WINDOWPLACEMENT placement = {};
  DWORD size = sizeof(placement);
  LSTATUS status =
      ::RegGetValueW(HKEY_CURRENT_USER, kKey, kPlacementValue, RRF_RT_REG_BINARY,
                     nullptr, &placement, &size);
  if (status != ERROR_SUCCESS || size != sizeof(placement) ||
      placement.length != sizeof(placement)) {
    return;
  }

  // A place on a monitor that is gone would open the window off screen.
  if (::MonitorFromRect(&placement.rcNormalPosition, MONITOR_DEFAULTTONULL) ==
      nullptr) {
    return;
  }

  show_maximized_ = placement.showCmd == SW_SHOWMAXIMIZED;
  placement.showCmd = SW_HIDE;
  placement.flags = 0;
  ::SetWindowPlacement(window_, &placement);
}

void DesktopWindow::ShowAtStart() {
  if (started_hidden_) {
    return;
  }
  ::ShowWindow(window_, show_maximized_ ? SW_SHOWMAXIMIZED : SW_SHOWNORMAL);
}

std::optional<LRESULT> DesktopWindow::HandleMessage(UINT message,
                                                    WPARAM wparam,
                                                    LPARAM lparam) {
  std::optional<LRESULT> injected =
      HandleInjectedInput(message, wparam, lparam);
  if (injected) {
    return injected;
  }

  if (message == WM_SHOWWINDOW) {
    ReportVisible(wparam != 0 && !::IsIconic(window_));
    return std::nullopt;
  }

  if (message == WM_SIZE) {
    ReportVisible(wparam != SIZE_MINIMIZED && ::IsWindowVisible(window_));
    return std::nullopt;
  }

  if (message == WM_CLOSE) {
    SavePlacement();
    if (!hide_on_close_ || !tray_added_) {
      return std::nullopt;
    }
    Hide();
    Invoke("window.closedToTray");
    return 0;
  }

  if (show_running_ != 0 && message == show_running_) {
    if (wparam != 0) {
      Show();
    }
    return kShowRunningAnswer;
  }

  if (message == taskbar_created_ && tray_added_) {
    // Explorer restarted and forgot the icon.
    tray_added_ = false;
    ShowIcon();
    return 0;
  }

  if (message != kTrayMessage) {
    return std::nullopt;
  }

  // NOTIFYICON_VERSION_4: a click or Enter/Space on the icon (Win+B, then
  // the arrow keys) is NIN_SELECT / NIN_KEYSELECT; a right-click, Shift+F10
  // or the Menu key is WM_CONTEXTMENU. All have the icon's anchor in wparam.
  switch (LOWORD(lparam)) {
    case NIN_SELECT:
    case NIN_KEYSELECT: {
      // Enter sends NIN_KEYSELECT twice; one press opens Ferret once.
      DWORD now = ::GetTickCount();
      if (now - last_activate_ < ::GetDoubleClickTime()) {
        return 0;
      }
      last_activate_ = now;
      popover_->SetAnchor(
          POINT{GET_X_LPARAM(wparam), GET_Y_LPARAM(wparam)});
      OnTrayClicked();
      return 0;
    }
    case WM_CONTEXTMENU:
      ShowTrayMenu(GET_X_LPARAM(wparam), GET_Y_LPARAM(wparam));
      return 0;
  }
  return 0;
}

void DesktopWindow::OnCall(
    const flutter::MethodCall<flutter::EncodableValue>& call,
    std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result) {
  const std::string& method = call.method_name();
  const flutter::EncodableMap empty;
  const flutter::EncodableMap* arguments =
      std::get_if<flutter::EncodableMap>(call.arguments());
  if (arguments == nullptr) {
    arguments = &empty;
  }

  if (method == "window.setHideOnClose") {
    hide_on_close_ = BoolOf(*arguments, "value");
  } else if (method == "window.show") {
    Show();
  } else if (method == "window.hide") {
    Hide();
  } else if (method == "window.toggle") {
    Toggle();
  } else if (method == "window.quit") {
    SavePlacement();
    hide_on_close_ = false;
    ::PostMessage(window_, WM_CLOSE, 0, 0);
  } else if (method == "window.isVisible") {
    result->Success(flutter::EncodableValue(
        ::IsWindowVisible(window_) && !::IsIconic(window_)));
    return;
  } else if (method == "window.startedHidden") {
    result->Success(flutter::EncodableValue(started_hidden_));
    return;
  } else if (method == "popover.setEnabled") {
    popover_->Release();
    popover_enabled_ = BoolOf(*arguments, "value");
  } else if (method == "popover.adopt") {
    HWND window = reinterpret_cast<HWND>(
        static_cast<intptr_t>(IntOf(*arguments, "handle")));
    result->Success(flutter::EncodableValue(popover_->Adopt(
        window, static_cast<int>(IntOf(*arguments, "width")),
        static_cast<int>(IntOf(*arguments, "height")))));
    return;
  } else if (method == "popover.hide") {
    popover_->Hide();
  } else if (method == "popover.setHeldOpen") {
    popover_->SetHeldOpen(BoolOf(*arguments, "value"));
  } else if (method == "tray.set") {
    result->Success(flutter::EncodableValue(SetTray(*arguments)));
    return;
  } else if (method == "tray.remove") {
    RemoveTray();
  } else {
    result->NotImplemented();
    return;
  }

  result->Success();
}

// Ferret's own remote-controlled clicks arrive one SendInput at a time,
// from Dart, which runs on this thread. A press on a caption button makes
// DefWindowProc wait for the release in a loop that only reads mouse
// input, so Dart never gets to send it and Ferret hangs. A right press on
// the title bar or window icon waits the same way, and the move, size and
// system menu loops can too. So an injected press on a caption button acts
// on its release here, while an injected drag of the frame, any right
// click on it, or anything else that would open the system menu is
// ignored: the window can't be moved or resized from the other device,
// only from this one.
std::optional<LRESULT> DesktopWindow::HandleInjectedInput(UINT message,
                                                          WPARAM wparam,
                                                          LPARAM lparam) {
  // Like a real button, a press counts only if released where it started.
  if (message == WM_NCMOUSELEAVE ||
      (message == WM_NCMOUSEMOVE && wparam != pressed_caption_button_)) {
    pressed_caption_button_ = HTNOWHERE;
    return std::nullopt;
  }

  switch (message) {
    case WM_NCLBUTTONDOWN:
    case WM_NCLBUTTONDBLCLK:
    case WM_NCLBUTTONUP:
    case WM_NCRBUTTONDOWN:
    case WM_NCRBUTTONDBLCLK:
    case WM_NCRBUTTONUP:
    case WM_SYSCOMMAND:
      break;
    default:
      return std::nullopt;
  }
  LPARAM extra_info = ::GetMessageExtraInfo();
  if (!ferret_remote_input::IsInjectedInput(extra_info)) {
    return std::nullopt;
  }

  switch (message) {
    case WM_NCLBUTTONDOWN:
    case WM_NCLBUTTONDBLCLK:
      pressed_caption_button_ = HTNOWHERE;
      if (IsCaptionButton(wparam)) {
        pressed_caption_button_ = wparam;
        return 0;
      }
      if (message == WM_NCLBUTTONDOWN && StartsFrameLoop(wparam)) {
        return 0;
      }
      return std::nullopt;
    case WM_NCLBUTTONUP: {
      WPARAM pressed = pressed_caption_button_;
      pressed_caption_button_ = HTNOWHERE;
      if (!IsCaptionButton(wparam)) {
        return std::nullopt;
      }
      // Let go because control ended, not by the person: no click.
      if (ferret_remote_input::IsInjectedRelease(extra_info) ||
          wparam != pressed) {
        return 0;
      }
      WPARAM command = SC_CLOSE;
      if (wparam == HTMINBUTTON) {
        command = SC_MINIMIZE;
      } else if (wparam == HTMAXBUTTON) {
        command = ::IsZoomed(window_) ? SC_RESTORE : SC_MAXIMIZE;
      }
      ::PostMessage(window_, WM_SYSCOMMAND, command, lparam);
      return 0;
    }
    case WM_NCRBUTTONDOWN:
    case WM_NCRBUTTONDBLCLK:
    case WM_NCRBUTTONUP:
      return 0;
    case WM_SYSCOMMAND: {
      // Alt (Option on a Mac), Alt+Space or a click from the other device
      // would open the system menu's loop.
      WPARAM command = wparam & 0xFFF0;
      if (command == SC_KEYMENU || command == SC_MOUSEMENU) {
        return 0;
      }
      return std::nullopt;
    }
  }
  return std::nullopt;
}

void DesktopWindow::Show() {
  if (::IsIconic(window_)) {
    ::ShowWindow(window_, SW_RESTORE);
  } else {
    ::ShowWindow(window_, SW_SHOW);
  }
  ::SetForegroundWindow(window_);
}

void DesktopWindow::Hide() {
  SavePlacement();
  ::ShowWindow(window_, SW_HIDE);
}

void DesktopWindow::Toggle() {
  if (::IsWindowVisible(window_) && ::GetForegroundWindow() == window_) {
    Hide();
    return;
  }
  Show();
}

// Lock when hidden counts from here: Flutter's own lifecycle never says a
// window closed to the tray is hidden.
void DesktopWindow::ReportVisible(bool visible) {
  if (visible == reported_visible_) {
    return;
  }
  reported_visible_ = visible;
  Invoke("window.visible",
         std::make_unique<flutter::EncodableValue>(flutter::EncodableMap{
             {flutter::EncodableValue("value"),
              flutter::EncodableValue(visible)},
         }));
}

// The popover opens and closes natively. Until Dart says it can draw one,
// such as while Ferret starts or when starting failed, the icon shows or
// hides the window instead.
void DesktopWindow::OnTrayClicked() {
  if (!popover_enabled_) {
    Toggle();
    return;
  }
  if (!popover_->has_window()) {
    Invoke("popover.wanted");
    return;
  }
  popover_->OnIconClicked();
}

void DesktopWindow::SavePlacement() {
  if (!::IsWindowVisible(window_)) {
    return;
  }

  WINDOWPLACEMENT placement = {};
  placement.length = sizeof(placement);
  if (!::GetWindowPlacement(window_, &placement)) {
    return;
  }
  ::RegSetKeyValueW(HKEY_CURRENT_USER, kKey, kPlacementValue, REG_BINARY,
                    &placement, sizeof(placement));
}

bool DesktopWindow::SetTray(const flutter::EncodableMap& arguments) {
  std::string tooltip = StringOf(arguments, "tooltip");
  if (!tooltip.empty()) {
    tray_tooltip_ = Utf16FromUtf8(tooltip);
  }

  const flutter::EncodableValue* items_value = Lookup(arguments, "items");
  if (items_value != nullptr) {
    const flutter::EncodableList* items =
        std::get_if<flutter::EncodableList>(items_value);
    if (items != nullptr) {
      tray_items_.clear();
      for (const flutter::EncodableValue& value : *items) {
        const flutter::EncodableMap* item =
            std::get_if<flutter::EncodableMap>(&value);
        if (item == nullptr) {
          continue;
        }
        tray_items_.push_back(TrayItem{
            StringOf(*item, "id"), Utf16FromUtf8(StringOf(*item, "title")),
            BoolOf(*item, "enabled"), BoolOf(*item, "separator")});
      }
    }
  }

  return ShowIcon();
}

bool DesktopWindow::ShowIcon() {
  NOTIFYICONDATAW data = {};
  data.cbSize = sizeof(data);
  data.hWnd = window_;
  data.uID = kTrayId;
  data.uFlags = NIF_ICON | NIF_MESSAGE | NIF_TIP | NIF_SHOWTIP;
  data.uCallbackMessage = kTrayMessage;
  data.hIcon = ::LoadIconW(::GetModuleHandleW(nullptr),
                           MAKEINTRESOURCEW(IDI_APP_ICON));
  wcsncpy_s(data.szTip, tray_tooltip_.c_str(), _TRUNCATE);

  if (tray_added_) {
    return ::Shell_NotifyIconW(NIM_MODIFY, &data) == TRUE;
  }
  tray_added_ = ::Shell_NotifyIconW(NIM_ADD, &data) == TRUE;
  if (tray_added_) {
    data.uVersion = NOTIFYICON_VERSION_4;
    ::Shell_NotifyIconW(NIM_SETVERSION, &data);
  }
  return tray_added_;
}

void DesktopWindow::RemoveTray() {
  if (!tray_added_) {
    return;
  }
  NOTIFYICONDATAW data = {};
  data.cbSize = sizeof(data);
  data.hWnd = window_;
  data.uID = kTrayId;
  ::Shell_NotifyIconW(NIM_DELETE, &data);
  tray_added_ = false;
}

void DesktopWindow::ShowTrayMenu(int x, int y) {
  HMENU menu = ::CreatePopupMenu();
  if (menu == nullptr) {
    return;
  }
  for (size_t index = 0; index < tray_items_.size(); index++) {
    const TrayItem& item = tray_items_[index];
    if (item.separator) {
      ::AppendMenuW(menu, MF_SEPARATOR, 0, nullptr);
      continue;
    }
    UINT flags = MF_STRING;
    if (!item.enabled) {
      flags |= MF_GRAYED;
    }
    ::AppendMenuW(menu, flags, index + 1, item.title.c_str());
  }
  // Without the popover, the first entry (Open Ferret) is what clicking the
  // icon does: bold, as Windows marks a tray menu's default.
  if (!popover_enabled_ && !tray_items_.empty() && !tray_items_[0].separator &&
      tray_items_[0].enabled) {
    ::SetMenuDefaultItem(menu, 1, FALSE);
  }

  UINT align = ::GetSystemMetrics(SM_MENUDROPALIGNMENT) != 0 ? TPM_RIGHTALIGN
                                                             : TPM_LEFTALIGN;
  // Without this the menu stays open after clicking elsewhere.
  ::SetForegroundWindow(window_);
  UINT picked = static_cast<UINT>(::TrackPopupMenu(
      menu, TPM_RETURNCMD | TPM_RIGHTBUTTON | TPM_NONOTIFY | TPM_BOTTOMALIGN |
                align,
      x, y, 0, window_, nullptr));
  ::PostMessage(window_, WM_NULL, 0, 0);
  ::DestroyMenu(menu);

  if (picked == 0 || picked > tray_items_.size()) {
    return;
  }
  Invoke("tray.select",
         std::make_unique<flutter::EncodableValue>(flutter::EncodableMap{
             {flutter::EncodableValue("id"),
              flutter::EncodableValue(tray_items_[picked - 1].id)},
         }));
}

void DesktopWindow::Invoke(const std::string& method,
                           std::unique_ptr<flutter::EncodableValue> arguments) {
  channel_->InvokeMethod(method, std::move(arguments));
}
