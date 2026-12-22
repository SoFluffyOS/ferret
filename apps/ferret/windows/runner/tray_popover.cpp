#include "tray_popover.h"

#include <commctrl.h>
#include <dwmapi.h>
#include <flutter_windows.h>
#include <shellapi.h>

#include <algorithm>
#include <utility>

namespace {

constexpr UINT_PTR kSubclassId = 0x46455250;
constexpr UINT kLostFocusMessage = WM_APP + 8;
constexpr UINT kTakeFocusMessage = WM_APP + 9;

// The gap Windows 11 leaves around its own flyouts, in points.
constexpr int kMargin = 12;

// How long after a press on the icon its click may still come.
constexpr ULONGLONG kIconClickMs = 1000;

// Windows 11's rounded corners, with their shadow. Named here for SDKs from
// before it; Windows 10 ignores them.
constexpr DWORD kCornerPreference = 33;
constexpr DWORD kCornerRound = 2;

int Scale(int points, UINT dpi) {
  return ::MulDiv(points, static_cast<int>(dpi), USER_DEFAULT_SCREEN_DPI);
}

// Where a taskbar that hides itself comes out, since it takes nothing from
// the work area. Empty when the taskbar stays.
RECT AutoHiddenTaskbar() {
  APPBARDATA data = {};
  data.cbSize = sizeof(data);
  if ((::SHAppBarMessage(ABM_GETSTATE, &data) & ABS_AUTOHIDE) == 0 ||
      !::SHAppBarMessage(ABM_GETTASKBARPOS, &data)) {
    return RECT{};
  }
  return data.rc;
}

}  // namespace

TrayPopover::TrayPopover(HWND owner, UINT icon_id,
                         std::function<void(bool)> on_visible)
    : owner_(owner), icon_id_(icon_id), on_visible_(std::move(on_visible)) {}

TrayPopover::~TrayPopover() {
  if (window_ != nullptr) {
    ::RemoveWindowSubclass(window_, SubclassProc, kSubclassId);
  }
}

bool TrayPopover::Adopt(HWND window, int width, int height) {
  Release();
  if (!::IsWindow(window) || width <= 0 || height <= 0 ||
      !::SetWindowSubclass(window, SubclassProc, kSubclassId,
                           reinterpret_cast<DWORD_PTR>(this))) {
    return false;
  }

  window_ = window;
  width_ = width;
  height_ = height;
  drawn_ = false;
  held_open_ = false;

  ::SetWindowLongPtrW(window, GWL_STYLE, WS_POPUP);
  ::SetWindowLongPtrW(window, GWL_EXSTYLE, WS_EX_TOOLWINDOW);
  ::DwmSetWindowAttribute(window, kCornerPreference, &kCornerRound,
                          sizeof(kCornerRound));
  Place();
  return true;
}

void TrayPopover::Release() {
  if (window_ == nullptr) {
    return;
  }

  Hide();
  ::RemoveWindowSubclass(window_, SubclassProc, kSubclassId);
  window_ = nullptr;
}

void TrayPopover::OnIconClicked() {
  // The press took the focus, which closed the popover: the click that
  // follows must not open it again.
  ULONGLONG closed_at = std::exchange(closed_by_icon_at_, 0);
  if (closed_at != 0 && ::GetTickCount64() - closed_at < kIconClickMs) {
    return;
  }

  if (window_ != nullptr && ::IsWindowVisible(window_)) {
    Hide();
    return;
  }
  Show();
}

void TrayPopover::Show() {
  // Before its first frame there is nothing to show; Flutter shows it then.
  if (window_ == nullptr || !drawn_) {
    return;
  }

  Place();
  ::ShowWindow(window_, SW_SHOW);
  ::SetForegroundWindow(window_);
}

void TrayPopover::Hide() {
  if (window_ == nullptr || !::IsWindowVisible(window_)) {
    return;
  }

  // A hold whose release never came can't outlive the popover.
  held_open_ = false;
  ::ShowWindow(window_, SW_HIDE);
}

void TrayPopover::SetHeldOpen(bool held_open) {
  bool was_held = std::exchange(held_open_, held_open);
  if (was_held && !held_open && window_ != nullptr &&
      ::IsWindowVisible(window_)) {
    ::SetForegroundWindow(window_);
  }
}

// Centred on the icon, against the taskbar's edge of the work area, and
// never past the screen.
void TrayPopover::Place() {
  MONITORINFO monitor = {};
  monitor.cbSize = sizeof(monitor);
  HMONITOR handle = ::MonitorFromPoint(anchor_, MONITOR_DEFAULTTONEAREST);
  if (!::GetMonitorInfoW(handle, &monitor)) {
    return;
  }

  UINT dpi = FlutterDesktopGetDpiForMonitor(handle);
  int margin = Scale(kMargin, dpi);
  RECT work = monitor.rcWork;

  bool is_low =
      anchor_.y > (monitor.rcMonitor.top + monitor.rcMonitor.bottom) / 2;
  RECT taskbar = AutoHiddenTaskbar();
  RECT covered = {};
  if (::IntersectRect(&covered, &taskbar, &monitor.rcMonitor) &&
      covered.right - covered.left > covered.bottom - covered.top) {
    LONG thickness = taskbar.bottom - taskbar.top;
    if (is_low) {
      work.bottom =
          std::min(work.bottom, monitor.rcMonitor.bottom - thickness);
    } else {
      work.top = std::max(work.top, monitor.rcMonitor.top + thickness);
    }
  }

  int width = std::min<int>(Scale(width_, dpi),
                            work.right - work.left - 2 * margin);
  int height = std::min<int>(Scale(height_, dpi),
                             work.bottom - work.top - 2 * margin);
  int left = anchor_.x - width / 2;
  left = std::clamp<int>(left, work.left + margin,
                         std::max<int>(work.left + margin,
                                       work.right - margin - width));
  int top = is_low ? work.bottom - margin - height : work.top + margin;

  placing_ = true;
  ::SetWindowPos(window_, HWND_TOPMOST, left, top, width, height,
                 SWP_NOACTIVATE | SWP_FRAMECHANGED);
  placing_ = false;
}

bool TrayPopover::IsPressOnIcon() const {
  int button = ::GetSystemMetrics(SM_SWAPBUTTON) != 0 ? VK_RBUTTON : VK_LBUTTON;
  if ((::GetAsyncKeyState(button) & 0x8000) == 0) {
    return false;
  }

  NOTIFYICONIDENTIFIER id = {};
  id.cbSize = sizeof(id);
  id.hWnd = owner_;
  id.uID = icon_id_;
  RECT icon = {};
  POINT cursor = {};
  return SUCCEEDED(::Shell_NotifyIconGetRect(&id, &icon)) &&
         ::GetCursorPos(&cursor) && ::PtInRect(&icon, cursor);
}

// static
LRESULT CALLBACK TrayPopover::SubclassProc(HWND window, UINT message,
                                           WPARAM wparam, LPARAM lparam,
                                           UINT_PTR id, DWORD_PTR data) {
  return reinterpret_cast<TrayPopover*>(data)->OnMessage(window, message,
                                                         wparam, lparam);
}

LRESULT TrayPopover::OnMessage(HWND window, UINT message, WPARAM wparam,
                               LPARAM lparam) {
  switch (message) {
    case WM_ACTIVATE:
      // Dart shares this thread and may be mid-call, so hiding waits for
      // the message loop.
      if (LOWORD(wparam) == WA_INACTIVE && ::IsWindowVisible(window)) {
        if (IsPressOnIcon()) {
          closed_by_icon_at_ = ::GetTickCount64();
        }
        ::PostMessageW(window, kLostFocusMessage, 0, 0);
      }
      break;

    case kLostFocusMessage:
      if (!held_open_ && ::GetForegroundWindow() != window) {
        Hide();
      }
      return 0;

    case kTakeFocusMessage:
      ::SetForegroundWindow(window);
      return 0;

    case WM_SHOWWINDOW:
      if (wparam != 0 && !drawn_) {
        drawn_ = true;
        ::PostMessageW(window, kTakeFocusMessage, 0, 0);
      }
      on_visible_(wparam != 0);
      break;

    // Alt+F4 puts it away; the window stays for the next click.
    case WM_CLOSE:
      Hide();
      return 0;

    // Place gives it the size for its screen each time it opens. Resizing
    // it here while hidden would also make Flutter count it as showing.
    case WM_DPICHANGED:
      if (!placing_ && ::IsWindowVisible(window)) {
        Place();
      }
      return 0;

    case WM_NCDESTROY:
      ::RemoveWindowSubclass(window, SubclassProc, kSubclassId);
      window_ = nullptr;
      on_visible_(false);
      break;
  }

  return ::DefSubclassProc(window, message, wparam, lparam);
}
