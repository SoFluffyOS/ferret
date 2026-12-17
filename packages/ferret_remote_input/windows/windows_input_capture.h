#ifndef FLUTTER_PLUGIN_FERRET_REMOTE_INPUT_WINDOWS_INPUT_CAPTURE_H_
#define FLUTTER_PLUGIN_FERRET_REMOTE_INPUT_WINDOWS_INPUT_CAPTURE_H_

// This must be included before many other Windows headers.
#include <windows.h>

#include <flutter/binary_messenger.h>

#include <atomic>
#include <cstdint>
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
// in the middle of its screen, under a window with no cursor, while its
// moves still arrive. The hooks only hand events over and return, as
// Windows drops a slow hook. Ctrl+Alt+Esc is acted on in the hook itself,
// so it brings everything back even when Dart is busy. Windows asks no
// permission for any of it.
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
  bool StartHere(int x, int y, int token);
  bool InstallHooks(int x, int y);
  // Gives the pointer back, and the keyboard too unless the filter still
  // tracks keys it held back.
  void LetGo();
  void RemoveHooks();
  void CheckHold();
  bool Rehook(bool keyboard, bool mouse);
  void EndHere(NativeCaptureEnd reason);
  void PostEnd(int generation, NativeCaptureEnd reason);
  void RetryEnd();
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
  void Ended(int generation, NativeCaptureEnd reason);

  // Asks the hook thread to do [message] and waits for its answer.
  bool AskHookThread(UINT message, WPARAM wparam, int x = 0, int y = 0);

  std::unique_ptr<InputCaptureFlutterApi> flutter_api_;

  // A message-only window of the platform thread: the hook thread posts
  // here, and Dart hears it on the thread it must.
  HWND delivery_window_ = nullptr;

  std::thread hook_thread_;
  DWORD hook_thread_id_ = 0;

  // The hook thread's own: a window under the pinned pointer whose cursor
  // shows nothing, the hooks, and a timer that checks they still hold.
  HWND cover_window_ = nullptr;
  HCURSOR blank_cursor_ = nullptr;
  HHOOK keyboard_hook_ = nullptr;
  HHOOK mouse_hook_ = nullptr;
  UINT_PTR check_timer_ = 0;
  bool switch_keys_on_ = false;
  bool caps_lock_on_ = false;
  // Characters other programs type, joined across surrogate pairs.
  Utf16Joiner packets_;
  POINT pin_ = {};
  // Where the pointer was before: it goes back there.
  POINT before_ = {};
  // Mouse events the hook saw, to tell a dropped hook from a moved one.
  uint64_t mouse_events_ = 0;
  uint64_t mouse_events_checked_ = 0;
  // Keyboard events the hook saw, to tell a live hook while keys are held.
  uint64_t keyboard_events_ = 0;
  uint64_t keyboard_events_checked_ = 0;
  int silent_checks_ = 0;
  int previous_silent_checks_ = 0;

  // An end Dart hasn't heard yet, told again on its own timer.
  bool end_pending_ = false;
  int end_generation_ = 0;
  NativeCaptureEnd end_reason_ = NativeCaptureEnd::kHomeKey;
  UINT_PTR end_timer_ = 0;

  std::mutex mutex_;
  CaptureFilter filter_;
  std::atomic<bool> delivery_posted_{false};

  // The modifiers held when the last capture started, from the hook
  // thread.
  std::atomic<int64_t> started_with_{0};

  // The start Dart waits for, and the last one that started: a start that
  // answers too late is cancelled, or rolled back.
  std::atomic<int> start_token_{0};
  int started_token_ = 0;

  // Counts captures, so a late end meant for one never ends the next.
  std::atomic<int> generation_{0};
  // The capture that ended on its own, until Dart heard; -1 for none.
  std::atomic<int> ended_{-1};
};

}  // namespace ferret_remote_input

#endif  // FLUTTER_PLUGIN_FERRET_REMOTE_INPUT_WINDOWS_INPUT_CAPTURE_H_
