#ifndef FLUTTER_PLUGIN_FERRET_REMOTE_INPUT_WINDOWS_INPUT_CAPTURE_H_
#define FLUTTER_PLUGIN_FERRET_REMOTE_INPUT_WINDOWS_INPUT_CAPTURE_H_

// This must be included before many other Windows headers.
#include <windows.h>

#include <flutter/binary_messenger.h>

#include <atomic>
#include <memory>
#include <mutex>
#include <optional>
#include <string>
#include <thread>

#include "capture_filter.h"
#include "messages.g.h"

namespace ferret_remote_input {

// Takes this PC's own keyboard and mouse away from it while they are used
// on another computer, as Deskflow and lan-mouse do: low-level hooks on a
// thread of their own hold every event back, and the pointer stays pinned
// under a window with no cursor while its moves still arrive. The hooks
// only hand events over and return, as Windows drops a slow hook.
// Ctrl+Alt+Esc is caught in the hook, so it brings everything back even
// when Dart is busy. Windows asks no permission for any of it.
class WindowsInputCapture : public InputCaptureHostApi {
 public:
  explicit WindowsInputCapture(flutter::BinaryMessenger* messenger);
  virtual ~WindowsInputCapture();

  WindowsInputCapture(const WindowsInputCapture&) = delete;
  WindowsInputCapture& operator=(const WindowsInputCapture&) = delete;

  ErrorOr<NativeCaptureAccess> CaptureAccess() override;
  ErrorOr<bool> RequestCaptureAccess() override;
  std::optional<FlutterError> OpenCaptureSettings() override;
  ErrorOr<bool> SecureInputOn() override;
  ErrorOr<bool> SetSwitchKeys(bool enabled) override;
  ErrorOr<int64_t> StartCapture() override;
  std::optional<FlutterError> StopCapture() override;

 private:
  // Runs on the hook thread.
  void RunHookThread();
  bool Answer(UINT message, WPARAM wparam, int x, int y);
  bool InstallHooks(int x, int y);
  void RemoveHooks();
  bool RegisterSwitchKeys();
  void UnregisterSwitchKeys();
  std::string TextOf(const KBDLLHOOKSTRUCT& key);
  LRESULT OnKey(int code, WPARAM message, LPARAM data);
  LRESULT OnMouse(int code, WPARAM message, LPARAM data);
  void AfterHook(SwitchAction action);

  static LRESULT CALLBACK KeyboardProc(int code, WPARAM message, LPARAM data);
  static LRESULT CALLBACK MouseProc(int code, WPARAM message, LPARAM data);

  // Runs on the platform thread.
  static LRESULT CALLBACK DeliveryProc(HWND window, UINT message, WPARAM wparam,
                                       LPARAM lparam);
  void Deliver();
  void EndFromHook(int generation);

  // Asks the hook thread to do [message] and waits for its answer.
  bool AskHookThread(UINT message, WPARAM wparam, int x = 0, int y = 0);

  std::unique_ptr<InputCaptureFlutterApi> flutter_api_;

  // A message-only window of the platform thread: the hook thread posts
  // here, and Dart hears it on the thread it must.
  HWND delivery_window_ = nullptr;

  std::thread hook_thread_;
  DWORD hook_thread_id_ = 0;

  // The hook thread's own: a window under the pinned pointer whose cursor
  // shows nothing, and the hooks.
  HWND cover_window_ = nullptr;
  HCURSOR blank_cursor_ = nullptr;
  HHOOK keyboard_hook_ = nullptr;
  HHOOK mouse_hook_ = nullptr;
  bool switch_keys_on_ = false;
  bool caps_lock_on_ = false;

  std::mutex mutex_;
  CaptureFilter filter_;
  std::atomic<bool> delivery_posted_{false};

  // Counts captures, so a late end meant for one never ends the next.
  std::atomic<int> generation_{0};
};

}  // namespace ferret_remote_input

#endif  // FLUTTER_PLUGIN_FERRET_REMOTE_INPUT_WINDOWS_INPUT_CAPTURE_H_
