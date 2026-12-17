#include "windows_input_capture.h"

#include "include/ferret_remote_input/injected_input.h"

#include <chrono>
#include <cstring>
#include <future>
#include <set>
#include <utility>
#include <vector>

namespace ferret_remote_input {

namespace {

// Hook thread messages. The first three carry a request to answer.
constexpr UINT kStartMessage = WM_APP + 1;
constexpr UINT kStopMessage = WM_APP + 2;
constexpr UINT kSwitchKeysMessage = WM_APP + 3;
// Ctrl+Alt+Esc ended the capture: let go of what isn't still tracked.
constexpr UINT kLetGoMessage = WM_APP + 4;
// The filter stopped tracking: the keyboard hook can go too.
constexpr UINT kTrackingOverMessage = WM_APP + 5;

// Delivery window messages.
constexpr UINT kDeliverMessage = WM_APP + 10;
constexpr UINT kSwitchKeyMessage = WM_APP + 11;
// The capture ended on its own: generation in wparam, reason in lparam.
constexpr UINT kEndedMessage = WM_APP + 12;

constexpr WPARAM kNextHotKey = 1;
constexpr WPARAM kHomeHotKey = 2;

// Half the cover window's side: the pointer can't leave it, as every move
// is held back.
constexpr int kCoverHalf = 32;

// How often the hook thread checks the hold: the secure desktop, and a
// hook Windows dropped for being slow.
constexpr UINT kCheckEvery = 500;

// A pointer that moved with the mouse hook hearing nothing this many
// checks in a row: Windows dropped the hook.
constexpr int kMissesToFail = 2;

// Checks in a row with keys held and nothing heard before the hook counts
// as gone: longer than the longest key repeat delay Windows offers (1 s).
constexpr int kSilentChecksToFail = 3;

// How often an end Dart hasn't heard yet is told again.
constexpr UINT kEndRetryEvery = 100;

// How long Dart waits for the hook thread to answer.
constexpr auto kAnswerTimeout = std::chrono::seconds(2);

const wchar_t kDeliveryClass[] = L"FerretInputCaptureDelivery";
const wchar_t kCoverClass[] = L"FerretInputCaptureCover";

// The one capture of this process: the hook procedures are plain
// functions.
WindowsInputCapture* g_capture = nullptr;

// A request to the hook thread, answered through its promise. Shared, so
// an answer that comes after Dart stopped waiting lands somewhere.
struct Request {
  std::promise<bool> answer;
  int x = 0;
  int y = 0;
};

using SharedRequest = std::shared_ptr<Request>;

int misses = 0;

std::string Utf8Of(const wchar_t* text, int length) {
  if (length <= 0) {
    return std::string();
  }
  const int size =
      WideCharToMultiByte(CP_UTF8, 0, text, length, nullptr, 0, nullptr, nullptr);
  std::string utf8(size, '\0');
  WideCharToMultiByte(CP_UTF8, 0, text, length, utf8.data(), size, nullptr,
                      nullptr);
  return utf8;
}

NativeCaptureKind KindOf(CapturedKind kind) {
  switch (kind) {
    case CapturedKind::kMove:
      return NativeCaptureKind::kMove;
    case CapturedKind::kButton:
      return NativeCaptureKind::kButton;
    case CapturedKind::kScroll:
      return NativeCaptureKind::kScroll;
    case CapturedKind::kKey:
      return NativeCaptureKind::kKey;
    case CapturedKind::kModifiers:
      return NativeCaptureKind::kModifiers;
  }
  return NativeCaptureKind::kMove;
}

// Only Ferret's own injected input passes: what it types for a computer
// controlling this one. Another program's, such as a Ctrl that PowerToys,
// AutoHotkey or Logi Options+ made from another key, is the person's own
// and goes over with the rest.
bool IsOurs(DWORD injected_flag, ULONG_PTR extra_info) {
  return injected_flag != 0 &&
         IsInjectedInput(static_cast<LPARAM>(extra_info));
}

// The lock screen, Ctrl+Alt+Del and admin prompts are another desktop,
// which the hooks never see. Ferret can't open it at all.
bool OnDefaultDesktop() {
  HDESK desktop = OpenInputDesktop(0, FALSE, DESKTOP_READOBJECTS);
  if (desktop == nullptr) {
    return false;
  }
  wchar_t name[64] = {};
  DWORD needed = 0;
  const bool named = GetUserObjectInformationW(desktop, UOI_NAME, name,
                                               sizeof(name), &needed) != 0;
  CloseDesktop(desktop);
  return named && _wcsicmp(name, L"Default") == 0;
}

// The middle of the screen [point] is on: a pointer pinned at an edge
// would read every move that way as none.
POINT MiddleOfScreen(POINT point) {
  MONITORINFO info = {};
  info.cbSize = sizeof(info);
  if (!GetMonitorInfoW(MonitorFromPoint(point, MONITOR_DEFAULTTONEAREST),
                       &info)) {
    return point;
  }
  POINT middle;
  middle.x = (info.rcMonitor.left + info.rcMonitor.right) / 2;
  middle.y = (info.rcMonitor.top + info.rcMonitor.bottom) / 2;
  return middle;
}

}  // namespace

WindowsInputCapture::WindowsInputCapture(flutter::BinaryMessenger* messenger)
    : flutter_api_(std::make_unique<InputCaptureFlutterApi>(messenger)) {
  g_capture = this;

  WNDCLASSW delivery_class = {};
  delivery_class.lpfnWndProc = DeliveryProc;
  delivery_class.hInstance = GetModuleHandle(nullptr);
  delivery_class.lpszClassName = kDeliveryClass;
  RegisterClassW(&delivery_class);
  delivery_window_ = CreateWindowExW(0, kDeliveryClass, L"", 0, 0, 0, 0, 0,
                                     HWND_MESSAGE, nullptr,
                                     GetModuleHandle(nullptr), nullptr);

  std::promise<DWORD> started;
  std::future<DWORD> thread_id = started.get_future();
  hook_thread_ = std::thread([this, &started] {
    MSG message;
    // Makes this thread's message queue before anyone posts to it.
    PeekMessageW(&message, nullptr, WM_USER, WM_USER, PM_NOREMOVE);
    started.set_value(GetCurrentThreadId());
    RunHookThread();
  });
  hook_thread_id_ = thread_id.get();
}

// The hook thread removes its hooks and hot keys on the way out; Dart may
// be gone already, so nothing more is told.
WindowsInputCapture::~WindowsInputCapture() {
  PostThreadMessageW(hook_thread_id_, WM_QUIT, 0, 0);
  if (hook_thread_.joinable()) {
    hook_thread_.join();
  }
  if (delivery_window_ != nullptr) {
    DestroyWindow(delivery_window_);
  }
  g_capture = nullptr;
}

ErrorOr<NativeCaptureAccess> WindowsInputCapture::CaptureAccess() {
  return NativeCaptureAccess(true, true);
}

ErrorOr<bool> WindowsInputCapture::RequestCaptureAccess() { return true; }

std::optional<FlutterError> WindowsInputCapture::OpenCaptureSettings() {
  return std::nullopt;
}

// macOS's password fields have no Windows twin. The secure desktop is
// the closest, and the switch keys can't be pressed there.
ErrorOr<bool> WindowsInputCapture::SecureInputOn() { return false; }

ErrorOr<bool> WindowsInputCapture::SetSwitchKeys(bool enabled) {
  // Without the delivery window nothing caught could reach Dart.
  if (delivery_window_ == nullptr) {
    return !enabled;
  }
  WPARAM on = 0;
  if (enabled) {
    on = 1;
  }
  return AskHookThread(kSwitchKeysMessage, on);
}

ErrorOr<int64_t> WindowsInputCapture::StartCapture() {
  {
    std::lock_guard<std::mutex> lock(mutex_);
    if (filter_.capturing()) {
      return filter_.modifiers();
    }
  }
  // Without the delivery window, the hooks would hold input nobody hears.
  if (delivery_window_ == nullptr || !OnDefaultDesktop()) {
    return static_cast<int64_t>(-1);
  }

  POINT pointer = {};
  GetCursorPos(&pointer);
  const POINT pin = MiddleOfScreen(pointer);

  // All of the start happens on the hook thread, in one go (StartHere):
  // the check that may remove the hooks runs there too, so it can't fall
  // between them and the filter. The hook thread reads where the pointer
  // was from the request, so it goes back there.
  before_ = pointer;
  ended_ = -1;
  // This start's token: one that answers after Dart gave up on it finds
  // it cancelled, and starts nothing.
  const int token = ++start_token_;
  if (!AskHookThread(kStartMessage, static_cast<WPARAM>(token), pin.x,
                     pin.y)) {
    {
      std::lock_guard<std::mutex> lock(mutex_);
      start_token_++;
      // It started just before the cancel: rolled back, as Dart hears -1.
      if (started_token_ == token && filter_.capturing()) {
        filter_.Stop();
      }
    }
    PostThreadMessageW(hook_thread_id_, kLetGoMessage, 0, 0);
    PostThreadMessageW(hook_thread_id_, kTrackingOverMessage, 0, 0);
    return static_cast<int64_t>(-1);
  }
  return started_with_.load();
}

// On the hook thread: the hooks, then what is down, taken in with the new
// generation under the lock the hooks take. Hook calls wait for this
// thread, so no key event comes between: a key let go of before is no
// longer down here, one let go of after reaches the started filter.
bool WindowsInputCapture::StartHere(int x, int y, int token) {
  if (!InstallHooks(x, y)) {
    // Only if the keyboard hook went with them: what it tracked can't be
    // followed. One that survived keeps tracking.
    std::lock_guard<std::mutex> lock(mutex_);
    if (!filter_.capturing() && keyboard_hook_ == nullptr) {
      filter_.Reset();
    }
    return false;
  }

  std::lock_guard<std::mutex> lock(mutex_);
  // Dart gave up on this start: nothing starts, and the hooks go once idle.
  if (token != start_token_.load()) {
    return false;
  }
  started_token_ = token;
  std::set<int> down;
  for (int key = 1; key < 0xFF; key++) {
    if (GetAsyncKeyState(key) & 0x8000) {
      down.insert(key);
    }
  }
  filter_.Start(down, x, y);
  started_with_ = filter_.modifiers();
  generation_++;
  // Moves let through meanwhile may have taken the pointer off the pin.
  SetCursorPos(x, y);
  return true;
}

// Gives the keyboard and mouse back, then hands Dart what was taken
// before.
std::optional<FlutterError> WindowsInputCapture::StopCapture() {
  {
    std::lock_guard<std::mutex> lock(mutex_);
    if (!filter_.capturing()) {
      return std::nullopt;
    }
  }

  // Right here, not only on the hook thread: from the next event on, the
  // hooks let everything through, even if that thread never answers.
  {
    std::lock_guard<std::mutex> lock(mutex_);
    filter_.Stop();
  }
  ended_ = -1;
  // The stop names its capture: one that answers late leaves the next be.
  const bool let_go = AskHookThread(
      kStopMessage, static_cast<WPARAM>(generation_.load()));
  Deliver();
  if (!let_go) {
    return FlutterError("stop", "The hooks let input through, but stay");
  }
  return std::nullopt;
}

bool WindowsInputCapture::AskHookThread(UINT message, WPARAM wparam, int x,
                                        int y) {
  auto request = std::make_shared<Request>();
  request->x = x;
  request->y = y;
  std::future<bool> answer = request->answer.get_future();
  // The hook thread takes this copy and deletes it once it has answered.
  auto* sent = new SharedRequest(request);
  if (!PostThreadMessageW(hook_thread_id_, message, wparam,
                          reinterpret_cast<LPARAM>(sent))) {
    delete sent;
    return false;
  }
  if (answer.wait_for(kAnswerTimeout) != std::future_status::ready) {
    return false;
  }
  return answer.get();
}

void WindowsInputCapture::RunHookThread() {
  // As Deskflow does: a busy computer must not make the hooks slow.
  SetThreadPriority(GetCurrentThread(), THREAD_PRIORITY_HIGHEST);

  const HINSTANCE instance = GetModuleHandle(nullptr);
  BYTE and_mask[128];
  BYTE xor_mask[128];
  std::memset(and_mask, 0xFF, sizeof(and_mask));
  std::memset(xor_mask, 0x00, sizeof(xor_mask));
  blank_cursor_ = CreateCursor(instance, 0, 0, 32, 32, and_mask, xor_mask);

  WNDCLASSW cover_class = {};
  cover_class.lpfnWndProc = DefWindowProcW;
  cover_class.hInstance = instance;
  cover_class.hCursor = blank_cursor_;
  cover_class.lpszClassName = kCoverClass;
  RegisterClassW(&cover_class);
  cover_window_ = CreateWindowExW(
      WS_EX_TOPMOST | WS_EX_TOOLWINDOW | WS_EX_NOACTIVATE | WS_EX_LAYERED,
      kCoverClass, L"", WS_POPUP, 0, 0, kCoverHalf * 2, kCoverHalf * 2, nullptr,
      nullptr, instance, nullptr);
  // Barely there, but still a window the pointer is over.
  SetLayeredWindowAttributes(cover_window_, 0, 1, LWA_ALPHA);

  MSG message;
  while (GetMessageW(&message, nullptr, 0, 0) > 0) {
    if (message.hwnd != nullptr) {
      TranslateMessage(&message);
      DispatchMessageW(&message);
      continue;
    }

    if (message.message == kStartMessage || message.message == kStopMessage ||
        message.message == kSwitchKeysMessage) {
      std::unique_ptr<SharedRequest> request(
          reinterpret_cast<SharedRequest*>(message.lParam));
      (*request)->answer.set_value(Answer(message.message, message.wParam,
                                          (*request)->x, (*request)->y));
      continue;
    }

    switch (message.message) {
      case kLetGoMessage:
        LetGo();
        break;
      case kTrackingOverMessage: {
        bool idle = false;
        {
          std::lock_guard<std::mutex> lock(mutex_);
          idle = !filter_.capturing() && !filter_.tracking();
        }
        if (idle) {
          RemoveHooks();
        }
        break;
      }
      case WM_TIMER:
        if (end_timer_ != 0 && message.wParam == end_timer_) {
          RetryEnd();
          break;
        }
        CheckHold();
        break;
      case WM_HOTKEY:
        if (message.wParam == kNextHotKey) {
          PostMessageW(delivery_window_, kSwitchKeyMessage,
                       static_cast<WPARAM>(NativeSwitchKey::kNext), 0);
        }
        if (message.wParam == kHomeHotKey) {
          PostMessageW(delivery_window_, kSwitchKeyMessage,
                       static_cast<WPARAM>(NativeSwitchKey::kHome), 0);
        }
        break;
    }
  }

  RemoveHooks();
  UnregisterSwitchKeys();
  DestroyWindow(cover_window_);
  DestroyCursor(blank_cursor_);
}

bool WindowsInputCapture::Answer(UINT message, WPARAM wparam, int x, int y) {
  switch (message) {
    case kStartMessage:
      return StartHere(x, y, static_cast<int>(wparam));
    case kStopMessage: {
      std::lock_guard<std::mutex> lock(mutex_);
      if (wparam == static_cast<WPARAM>(generation_.load())) {
        filter_.Stop();
      }
    }
      LetGo();
      return true;
    case kSwitchKeysMessage:
      if (wparam != 0) {
        return RegisterSwitchKeys();
      }
      UnregisterSwitchKeys();
      return true;
  }
  return false;
}

bool WindowsInputCapture::InstallHooks(int x, int y) {
  pin_.x = x;
  pin_.y = y;
  mouse_events_ = 0;
  mouse_events_checked_ = 0;
  misses = 0;

  // The cover first: once the hooks hold moves back, Windows wouldn't ask
  // the window under the pointer for its cursor again. Putting the pointer
  // there makes it ask now: the answer is none.
  SetWindowPos(cover_window_, HWND_TOPMOST, x - kCoverHalf, y - kCoverHalf,
               kCoverHalf * 2, kCoverHalf * 2,
               SWP_NOACTIVATE | SWP_SHOWWINDOW);
  SetCursorPos(x, y);
  // An app may keep the pointer in a rectangle of its own, such as a game:
  // pinned anywhere else, every move would read as a jump.
  POINT now = {};
  if (!GetCursorPos(&now) || now.x != x || now.y != y) {
    ShowWindow(cover_window_, SW_HIDE);
    SetCursorPos(before_.x, before_.y);
    return false;
  }
  caps_lock_on_ = (GetKeyState(VK_CAPITAL) & 1) != 0;

  const HINSTANCE instance = GetModuleHandle(nullptr);
  // The keyboard hook may still be there, tracking keys held back before.
  if (keyboard_hook_ == nullptr) {
    keyboard_hook_ =
        SetWindowsHookExW(WH_KEYBOARD_LL, KeyboardProc, instance, 0);
  }
  if (mouse_hook_ == nullptr) {
    mouse_hook_ = SetWindowsHookExW(WH_MOUSE_LL, MouseProc, instance, 0);
  }
  if (keyboard_hook_ == nullptr || mouse_hook_ == nullptr) {
    RemoveHooks();
    SetCursorPos(before_.x, before_.y);
    return false;
  }
  if (check_timer_ == 0) {
    check_timer_ = SetTimer(nullptr, 0, kCheckEvery, nullptr);
  }
  // Without the check, a lock or a dropped hook would go unnoticed.
  if (check_timer_ == 0) {
    RemoveHooks();
    SetCursorPos(before_.x, before_.y);
    return false;
  }
  return true;
}

void WindowsInputCapture::LetGo() {
  bool capturing = false;
  bool tracking = false;
  {
    std::lock_guard<std::mutex> lock(mutex_);
    capturing = filter_.capturing();
    tracking = filter_.tracking();
  }
  // A new capture started meanwhile: it holds them now.
  if (capturing) {
    return;
  }

  if (mouse_hook_ != nullptr) {
    UnhookWindowsHookEx(mouse_hook_);
    mouse_hook_ = nullptr;
    ShowWindow(cover_window_, SW_HIDE);
    SetCursorPos(before_.x, before_.y);
  }
  if (!tracking) {
    RemoveHooks();
  }
}

void WindowsInputCapture::RemoveHooks() {
  // A pointer pinned goes back where it was, also after a start Dart had
  // given up on.
  if (mouse_hook_ != nullptr) {
    SetCursorPos(before_.x, before_.y);
  }
  if (keyboard_hook_ != nullptr) {
    UnhookWindowsHookEx(keyboard_hook_);
    keyboard_hook_ = nullptr;
  }
  if (mouse_hook_ != nullptr) {
    UnhookWindowsHookEx(mouse_hook_);
    mouse_hook_ = nullptr;
  }
  if (check_timer_ != 0) {
    KillTimer(nullptr, check_timer_);
    check_timer_ = 0;
  }
  if (cover_window_ != nullptr) {
    ShowWindow(cover_window_, SW_HIDE);
  }
}

// macOS tells a tap it was turned off; Windows drops a slow hook without a
// word, and the secure desktop takes the keyboard without one either.
void WindowsInputCapture::CheckHold() {
  if (!OnDefaultDesktop()) {
    // Decided and done under one lock: a capture that started meanwhile is
    // ended as one, never reset as if idle.
    bool capturing = false;
    {
      std::lock_guard<std::mutex> lock(mutex_);
      capturing = filter_.capturing();
      if (!capturing) {
        // Releases there never reach the hook: forget what was tracked.
        filter_.Reset();
      }
    }
    if (capturing) {
      EndHere(NativeCaptureEnd::kLocked);
      return;
    }
    RemoveHooks();
    return;
  }

  bool capturing = false;
  {
    std::lock_guard<std::mutex> lock(mutex_);
    capturing = filter_.capturing();
  }
  // Windows drops a hook that was slow without a word, and nothing tells
  // a dropped keyboard hook from an idle keyboard: putting fresh ones in
  // every check brings a dropped one back. One that can't be put in may be
  // gone already: the keyboard would type here while the switch says it
  // went, so the capture ends.
  //
  // A fresh hook can't know what came up while the old one was gone, so
  // with keys held back it isn't swapped: held keys repeat, and a live hook
  // keeps hearing them. Held keys and nothing heard for a whole check: the
  // hook is gone, or missed their release. Either way the capture ends.
  bool keys_held = false;
  bool buttons_held = false;
  {
    std::lock_guard<std::mutex> lock(mutex_);
    keys_held = filter_.holds_keys();
    buttons_held = filter_.holds_buttons();
  }
  // A button the hook swallows never shows as down to Windows: one that
  // does, and wasn't down before, got past a hook that is gone.
  if (capturing) {
    bool missed = false;
    {
      std::lock_guard<std::mutex> lock(mutex_);
      for (const int button : {VK_LBUTTON, VK_RBUTTON, VK_MBUTTON}) {
        if ((GetAsyncKeyState(button) & 0x8000) &&
            !filter_.button_down_before(button)) {
          missed = true;
        }
      }
    }
    if (missed) {
      EndHere(NativeCaptureEnd::kTapFailed);
      return;
    }
  }

  // The first repeat may come up to a second after a press: silence
  // counts only over checks that outlast it.
  const bool heard_keys = keyboard_events_ != keyboard_events_checked_;
  keyboard_events_checked_ = keyboard_events_;
  silent_checks_ = 0;
  if (keys_held && !heard_keys) {
    silent_checks_ = previous_silent_checks_ + 1;
  }
  previous_silent_checks_ = silent_checks_;
  if (capturing && silent_checks_ >= kSilentChecksToFail) {
    previous_silent_checks_ = 0;
    EndHere(NativeCaptureEnd::kTapFailed);
    return;
  }
  // Buttons don't repeat: with one held, the mouse hook stays as it is,
  // and a dead one shows as the pointer moving with nothing heard.
  const bool rehooked = Rehook(!keys_held, !buttons_held);
  if (!capturing) {
    return;
  }
  if (!rehooked) {
    EndHere(NativeCaptureEnd::kTapFailed);
    return;
  }

  POINT now = {};
  GetCursorPos(&now);
  const bool moved = now.x != pin_.x || now.y != pin_.y;
  const bool heard = mouse_events_ != mouse_events_checked_;
  mouse_events_checked_ = mouse_events_;
  if (!moved) {
    misses = 0;
    return;
  }
  if (!heard) {
    misses++;
  }
  if (misses >= kMissesToFail) {
    EndHere(NativeCaptureEnd::kTapFailed);
    return;
  }
  // Something else moved it, such as an app: back to the pin.
  SetCursorPos(pin_.x, pin_.y);
}

bool WindowsInputCapture::Rehook(bool keyboard, bool mouse) {
  const HINSTANCE instance = GetModuleHandle(nullptr);
  bool all = true;
  if (keyboard && keyboard_hook_ != nullptr) {
    // The new one first, then the old: no moment without one.
    HHOOK fresh = SetWindowsHookExW(WH_KEYBOARD_LL, KeyboardProc, instance, 0);
    if (fresh == nullptr) {
      all = false;
    }
    if (fresh != nullptr) {
      UnhookWindowsHookEx(keyboard_hook_);
      keyboard_hook_ = fresh;
    }
  }
  if (mouse && mouse_hook_ != nullptr) {
    HHOOK fresh = SetWindowsHookExW(WH_MOUSE_LL, MouseProc, instance, 0);
    if (fresh == nullptr) {
      all = false;
    }
    if (fresh != nullptr) {
      UnhookWindowsHookEx(mouse_hook_);
      mouse_hook_ = fresh;
    }
  }
  return all;
}

// Ends the capture from the hook thread, and tells Dart why.
void WindowsInputCapture::EndHere(NativeCaptureEnd reason) {
  const int generation = generation_.load();
  {
    std::lock_guard<std::mutex> lock(mutex_);
    filter_.Reset();
  }
  ended_ = generation;
  RemoveHooks();
  SetCursorPos(before_.x, before_.y);
  PostEnd(generation, reason);
}

// Tells Dart a capture ended, until it has heard: a full message queue
// would otherwise leave it showing away while input stays here. Its own
// timer, as the hooks' check goes with them.
void WindowsInputCapture::PostEnd(int generation, NativeCaptureEnd reason) {
  end_generation_ = generation;
  end_reason_ = reason;
  end_pending_ = true;
  RetryEnd();
}

void WindowsInputCapture::RetryEnd() {
  if (!end_pending_) {
    return;
  }
  if (PostMessageW(delivery_window_, kEndedMessage,
                   static_cast<WPARAM>(end_generation_),
                   static_cast<LPARAM>(end_reason_))) {
    end_pending_ = false;
    if (end_timer_ != 0) {
      KillTimer(nullptr, end_timer_);
      end_timer_ = 0;
    }
    return;
  }
  if (end_timer_ == 0) {
    end_timer_ = SetTimer(nullptr, 0, kEndRetryEvery, nullptr);
  }
}

bool WindowsInputCapture::RegisterSwitchKeys() {
  if (switch_keys_on_) {
    return true;
  }

  const UINT modifiers = MOD_CONTROL | MOD_ALT | MOD_NOREPEAT;
  const bool next = RegisterHotKey(nullptr, static_cast<int>(kNextHotKey),
                                   modifiers, VK_RIGHT) != 0;
  const bool home = RegisterHotKey(nullptr, static_cast<int>(kHomeHotKey),
                                   modifiers, VK_ESCAPE) != 0;
  if (!next || !home) {
    UnregisterHotKey(nullptr, static_cast<int>(kNextHotKey));
    UnregisterHotKey(nullptr, static_cast<int>(kHomeHotKey));
    return false;
  }
  switch_keys_on_ = true;
  return true;
}

void WindowsInputCapture::UnregisterSwitchKeys() {
  if (!switch_keys_on_) {
    return;
  }
  UnregisterHotKey(nullptr, static_cast<int>(kNextHotKey));
  UnregisterHotKey(nullptr, static_cast<int>(kHomeHotKey));
  switch_keys_on_ = false;
}

// What [key] types with the modifiers held, in the keyboard layout of the
// app in front. Its keys never reach that app while captured, so the
// dead-key state ToUnicodeEx keeps is this thread's alone: an accent then
// a letter come out as one character, as they would have there. AltGr is
// the right Alt with a left Ctrl Windows adds, both already held here.
std::string WindowsInputCapture::TextOf(const KBDLLHOOKSTRUCT& key) {
  BYTE state[256] = {};
  const auto hold = [this, &state](int side, int either) {
    if (filter_.is_down(side)) {
      state[side] = 0x80;
      state[either] = 0x80;
    }
  };
  hold(VK_LSHIFT, VK_SHIFT);
  hold(VK_RSHIFT, VK_SHIFT);
  hold(VK_LCONTROL, VK_CONTROL);
  hold(VK_RCONTROL, VK_CONTROL);
  hold(VK_LMENU, VK_MENU);
  hold(VK_RMENU, VK_MENU);
  if (caps_lock_on_) {
    state[VK_CAPITAL] = 0x01;
  }

  const HWND front = GetForegroundWindow();
  const HKL layout =
      GetKeyboardLayout(GetWindowThreadProcessId(front, nullptr));
  wchar_t text[16] = {};
  const int length = ToUnicodeEx(key.vkCode, key.scanCode, state, text, 16, 0,
                                 layout);
  return Utf8Of(text, length);
}

LRESULT CALLBACK WindowsInputCapture::KeyboardProc(int code, WPARAM message,
                                                   LPARAM data) {
  if (g_capture == nullptr) {
    return CallNextHookEx(nullptr, code, message, data);
  }
  return g_capture->OnKey(code, message, data);
}

LRESULT CALLBACK WindowsInputCapture::MouseProc(int code, WPARAM message,
                                                LPARAM data) {
  if (g_capture == nullptr) {
    return CallNextHookEx(nullptr, code, message, data);
  }
  return g_capture->OnMouse(code, message, data);
}

LRESULT WindowsInputCapture::OnKey(int code, WPARAM message, LPARAM data) {
  if (code != HC_ACTION) {
    return CallNextHookEx(nullptr, code, message, data);
  }

  keyboard_events_++;
  const auto& key = *reinterpret_cast<const KBDLLHOOKSTRUCT*>(data);
  const bool pressed = message == WM_KEYDOWN || message == WM_SYSKEYDOWN;
  const bool injected = IsOurs(key.flags & LLKHF_INJECTED, key.dwExtraInfo);
  // Another program's: goes over, but never switches.
  const bool synthetic = (key.flags & LLKHF_INJECTED) != 0 && !injected;
  if (pressed && key.vkCode == VK_CAPITAL && !injected) {
    caps_lock_on_ = !caps_lock_on_;
  }

  Verdict verdict = Verdict::kPass;
  SwitchAction action = SwitchAction::kNone;
  bool tracking_over = false;
  {
    std::lock_guard<std::mutex> lock(mutex_);
    std::string text;
    // A character another program typed comes whole, in the scan code.
    if (pressed && key.vkCode == VK_PACKET) {
      text = packets_.Feed(static_cast<uint16_t>(key.scanCode));
    }
    if (pressed && !injected && filter_.capturing() &&
        key.vkCode != VK_PACKET) {
      text = TextOf(key);
    }
    const bool was_tracking = filter_.tracking();
    verdict = filter_.Key(static_cast<int>(key.vkCode), pressed, injected,
                          text, &action, synthetic);
    tracking_over = was_tracking && !filter_.tracking();
    // Home right here: the next event already reaches this PC, whatever
    // Dart is doing.
    if (action == SwitchAction::kHome) {
      filter_.Stop();
      ended_ = generation_.load();
    }
  }
  if (tracking_over) {
    PostThreadMessageW(GetCurrentThreadId(), kTrackingOverMessage, 0, 0);
  }
  AfterHook(action);
  if (verdict == Verdict::kSwallow) {
    return 1;
  }
  return CallNextHookEx(nullptr, code, message, data);
}

LRESULT WindowsInputCapture::OnMouse(int code, WPARAM message, LPARAM data) {
  if (code != HC_ACTION) {
    return CallNextHookEx(nullptr, code, message, data);
  }

  mouse_events_++;
  const auto& mouse = *reinterpret_cast<const MSLLHOOKSTRUCT*>(data);
  // Any program's mouse input stays here: what it clicks is this PC's, and
  // the button check expects it down. Only keys from remappers go over.
  const bool injected = (mouse.flags & LLMHF_INJECTED) != 0;
  const int wheel = static_cast<short>(HIWORD(mouse.mouseData));
  int side_button = 3;
  if (HIWORD(mouse.mouseData) == XBUTTON2) {
    side_button = 4;
  }
  Verdict verdict = Verdict::kPass;
  bool tracking_over = false;
  {
    std::lock_guard<std::mutex> lock(mutex_);
    const bool was_tracking = filter_.tracking();
    switch (message) {
      case WM_MOUSEMOVE:
        verdict = filter_.Move(mouse.pt.x, mouse.pt.y, injected);
        break;
      case WM_LBUTTONDOWN:
      case WM_LBUTTONUP:
        verdict = filter_.Button(0, message == WM_LBUTTONDOWN, injected);
        break;
      case WM_RBUTTONDOWN:
      case WM_RBUTTONUP:
        verdict = filter_.Button(1, message == WM_RBUTTONDOWN, injected);
        break;
      case WM_MBUTTONDOWN:
      case WM_MBUTTONUP:
        verdict = filter_.Button(2, message == WM_MBUTTONDOWN, injected);
        break;
      case WM_XBUTTONDOWN:
      case WM_XBUTTONUP:
        verdict =
            filter_.Button(side_button, message == WM_XBUTTONDOWN, injected);
        break;
      case WM_MOUSEWHEEL:
        verdict = filter_.Wheel(wheel, false, injected);
        break;
      case WM_MOUSEHWHEEL:
        verdict = filter_.Wheel(wheel, true, injected);
        break;
    }
    tracking_over = was_tracking && !filter_.tracking();
  }
  if (tracking_over) {
    PostThreadMessageW(GetCurrentThreadId(), kTrackingOverMessage, 0, 0);
  }
  AfterHook(SwitchAction::kNone);
  if (verdict == Verdict::kSwallow) {
    return 1;
  }
  return CallNextHookEx(nullptr, code, message, data);
}

// Tells the platform thread, without waiting for it: the hook returns at
// once.
void WindowsInputCapture::AfterHook(SwitchAction action) {
  bool has_events = false;
  {
    std::lock_guard<std::mutex> lock(mutex_);
    has_events = filter_.has_events();
  }
  if (has_events && !delivery_posted_.exchange(true) &&
      !PostMessageW(delivery_window_, kDeliverMessage, 0, 0)) {
    // The next event tries again.
    delivery_posted_ = false;
  }
  if (action == SwitchAction::kNext) {
    PostMessageW(delivery_window_, kDeliverMessage, 0, 0);
    PostMessageW(delivery_window_, kSwitchKeyMessage,
                 static_cast<WPARAM>(NativeSwitchKey::kNext), 0);
  }
  if (action == SwitchAction::kHome) {
    PostThreadMessageW(GetCurrentThreadId(), kLetGoMessage, 0, 0);
    PostEnd(generation_.load(), NativeCaptureEnd::kHomeKey);
  }
}

LRESULT CALLBACK WindowsInputCapture::DeliveryProc(HWND window, UINT message,
                                                   WPARAM wparam,
                                                   LPARAM lparam) {
  if (g_capture == nullptr) {
    return DefWindowProcW(window, message, wparam, lparam);
  }

  switch (message) {
    case kDeliverMessage:
      g_capture->Deliver();
      return 0;
    case kSwitchKeyMessage:
      g_capture->flutter_api_->OnSwitchKey(
          static_cast<NativeSwitchKey>(wparam), [] {},
          [](const FlutterError&) {});
      return 0;
    case kEndedMessage:
      g_capture->Ended(static_cast<int>(wparam),
                       static_cast<NativeCaptureEnd>(lparam));
      return 0;
  }
  return DefWindowProcW(window, message, wparam, lparam);
}

void WindowsInputCapture::Deliver() {
  std::vector<Captured> taken;
  {
    std::lock_guard<std::mutex> lock(mutex_);
    delivery_posted_ = false;
    taken = filter_.Take();
  }
  if (taken.empty()) {
    return;
  }

  flutter::EncodableList events;
  events.reserve(taken.size());
  for (const Captured& event : taken) {
    const std::string* text = nullptr;
    if (event.kind == CapturedKind::kKey && event.pressed) {
      text = &event.text;
    }
    events.push_back(flutter::CustomEncodableValue(NativeCapturedEvent(
        KindOf(event.kind), event.x, event.y, event.code, event.pressed,
        event.modifiers, event.is_repeat, text)));
  }
  flutter_api_->OnCaptured(events, [] {}, [](const FlutterError&) {});
}

// The capture ended on its own: what was taken before, then why. Once,
// and only for the capture still current.
void WindowsInputCapture::Ended(int generation, NativeCaptureEnd reason) {
  int expected = generation;
  if (!ended_.compare_exchange_strong(expected, -1)) {
    return;
  }

  Deliver();
  flutter_api_->OnCaptureEnded(reason, [] {}, [](const FlutterError&) {});
}

}  // namespace ferret_remote_input
