#ifndef RUNNER_DESKTOP_WINDOW_H_
#define RUNNER_DESKTOP_WINDOW_H_

#include <flutter/binary_messenger.h>
#include <flutter/encodable_value.h>
#include <flutter/method_channel.h>
#include <windows.h>

#include <memory>
#include <optional>
#include <string>
#include <vector>

#include "tray_popover.h"

// A later launch sends this registered message to the running Ferret's
// window, which shows itself when wparam is non-zero and answers
// kShowRunningAnswer, so no second Ferret starts (main.cpp).
constexpr wchar_t kShowRunningMessage[] = L"io.sofluffy.ferret.show";
constexpr LRESULT kShowRunningAnswer = 0x46455252;

// The window's side of the io.sofluffy.ferret/desktop channel: the tray
// icon with its menu and popover, hiding to the tray on close while the icon exists,
// show and hide on request, and the window's size and place kept in
// HKCU\Software\SoFluffy\Ferret between runs.
class DesktopWindow {
 public:
  DesktopWindow(HWND window, flutter::BinaryMessenger* messenger,
                bool started_hidden);
  ~DesktopWindow();

  // Puts the window where it was last time, before it is first shown.
  void RestorePlacement();

  // Shows the window at start, unless autostart asked for --hidden.
  void ShowAtStart();

  // Handles the close button, the tray icon's messages, a later launch's
  // kShowRunningMessage, and clicks Ferret itself injected on the frame.
  std::optional<LRESULT> HandleMessage(UINT message, WPARAM wparam,
                                       LPARAM lparam);

 private:
  struct TrayItem {
    std::string id;
    std::wstring title;
    bool enabled;
    bool separator;
  };

  void OnCall(const flutter::MethodCall<flutter::EncodableValue>& call,
              std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>>
                  result);
  std::optional<LRESULT> HandleInjectedInput(UINT message, WPARAM wparam,
                                             LPARAM lparam);
  void Show();
  void Hide();
  void Toggle();
  void OnTrayClicked();
  void ReportVisible(bool visible);
  void SavePlacement();
  bool SetTray(const flutter::EncodableMap& arguments);
  bool ShowIcon();
  void RemoveTray();
  void ShowTrayMenu(int x, int y);
  void Invoke(const std::string& method,
              std::unique_ptr<flutter::EncodableValue> arguments = nullptr);

  HWND window_;
  bool started_hidden_;
  bool hide_on_close_ = false;
  bool show_maximized_ = false;
  bool tray_added_ = false;
  bool popover_enabled_ = false;
  bool reported_visible_ = false;
  std::unique_ptr<TrayPopover> popover_;
  DWORD last_activate_ = 0;
  WPARAM pressed_caption_button_ = HTNOWHERE;
  std::wstring tray_tooltip_;
  std::vector<TrayItem> tray_items_;
  UINT taskbar_created_;
  UINT show_running_;
  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> channel_;
};

#endif  // RUNNER_DESKTOP_WINDOW_H_
