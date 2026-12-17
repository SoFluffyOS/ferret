#include "windows_input_capture.h"

#include <future>
#include <set>
#include <utility>
#include <vector>

namespace ferret_remote_input {

namespace {

// Hook thread messages.
constexpr UINT kStartMessage = WM_APP + 1;
constexpr UINT kStopMessage = WM_APP + 2;
constexpr UINT kSwitchKeysMessage = WM_APP + 3;

// Delivery window messages.
constexpr UINT kDeliverMessage = WM_APP + 10;
constexpr UINT kSwitchKeyMessage = WM_APP + 11;
constexpr UINT kHomeMessage = WM_APP + 12;

constexpr int kNextHotKey = 1;
constexpr int kHomeHotKey = 2;

// Half the cover window's side: the pointer can't leave it, as every move
// is held back.
constexpr int kCoverHalf = 32;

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

ErrorOr<bool> WindowsInputCapture::SecureInputOn() { return false; }

ErrorOr<bool> WindowsInputCapture::SetSwitchKeys(bool enabled) {
  return AskHookThread(kSwitchKeysMessage, enabled ? 1 : 0);
}

ErrorOr<int64_t> WindowsInputCapture::StartCapture() {
  {
    std::lock_guard<std::mutex> lock(mutex_);
    if (filter_.capturing()) {
      return filter_.modifiers();
    }
  }

  std::set<int> down;
  for (int key = 1; key < 0xFF; key++) {
    if (GetAsyncKeyState(key) & 0x8000) {
      down.insert(key);
    }
  }
  POINT pointer = {};
  GetCursorPos(&pointer);

  int64_t held = 0;
  {
    std::lock_guard<std::mutex> lock(mutex_);
    filter_.Start(down, pointer.x, pointer.y);
    held = filter_.modifiers();
  }
  generation_++;

  if (!AskHookThread(kStartMessage, 0, pointer.x, pointer.y)) {
    std::lock_guard<std::mutex> lock(mutex_);
    filter_.Stop();
    return static_cast<int64_t>(-1);
  }
  return held;
}

// Hands everything waiting to Dart, then gives the keyboard and mouse
// back.
std::optional<FlutterError> WindowsInputCapture::StopCapture() {
  {
    std::lock_guard<std::mutex> lock(mutex_);
    if (!filter_.capturing()) {
      return std::nullopt;
    }
  }

  Deliver();
  AskHookThread(kStopMessage, 0);
  std::lock_guard<std::mutex> lock(mutex_);
  filter_.Stop();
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
  const HINSTANCE instance = GetModuleHandle(nullptr);
  BYTE and_mask[128];
  BYTE xor_mask[128];
  memset(and_mask, 0xFF, sizeof(and_mask));
  memset(xor_mask, 0x00, sizeof(xor_mask));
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
      return InstallHooks(x, y);
    case kStopMessage:
      RemoveHooks();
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
  if (keyboard_hook_ != nullptr) {
    return true;
  }

  // The cover first: once the hooks hold moves back, Windows wouldn't ask
  // the window under the pointer for its cursor again. Putting the pointer
  // where it is makes it ask now: the answer is none.
  SetWindowPos(cover_window_, HWND_TOPMOST, x - kCoverHalf, y - kCoverHalf,
               kCoverHalf * 2, kCoverHalf * 2,
               SWP_NOACTIVATE | SWP_SHOWWINDOW);
  SetCursorPos(x, y);
  caps_lock_on_ = (GetKeyState(VK_CAPITAL) & 1) != 0;

  const HINSTANCE instance = GetModuleHandle(nullptr);
  keyboard_hook_ = SetWindowsHookExW(WH_KEYBOARD_LL, KeyboardProc, instance, 0);
  mouse_hook_ = SetWindowsHookExW(WH_MOUSE_LL, MouseProc, instance, 0);
  if (keyboard_hook_ == nullptr || mouse_hook_ == nullptr) {
    RemoveHooks();
    return false;
  }
  return true;
}

void WindowsInputCapture::RemoveHooks() {
  if (keyboard_hook_ != nullptr) {
    UnhookWindowsHookEx(keyboard_hook_);
    keyboard_hook_ = nullptr;
  }
  if (mouse_hook_ != nullptr) {
    UnhookWindowsHookEx(mouse_hook_);
    mouse_hook_ = nullptr;
  }
  if (cover_window_ != nullptr) {
    ShowWindow(cover_window_, SW_HIDE);
  }
}

bool WindowsInputCapture::RegisterSwitchKeys() {
  if (switch_keys_on_) {
    return true;
  }

  const UINT modifiers = MOD_CONTROL | MOD_ALT | MOD_NOREPEAT;
  const bool next = RegisterHotKey(nullptr, kNextHotKey, modifiers, VK_RIGHT);
  const bool home = RegisterHotKey(nullptr, kHomeHotKey, modifiers, VK_ESCAPE);
  if (!next || !home) {
    UnregisterHotKey(nullptr, kNextHotKey);
    UnregisterHotKey(nullptr, kHomeHotKey);
    return false;
  }
  switch_keys_on_ = true;
  return true;
}

void WindowsInputCapture::UnregisterSwitchKeys() {
  if (!switch_keys_on_) {
    return;
  }
  UnregisterHotKey(nullptr, kNextHotKey);
  UnregisterHotKey(nullptr, kHomeHotKey);
  switch_keys_on_ = false;
}

// What [key] types with the modifiers held, in the keyboard layout of the
// app in front. Its keys never reach that app while captured, so the
// dead-key state ToUnicodeEx keeps is this thread's alone: an accent then
// a letter come out as one character, as they would have there.
std::string WindowsInputCapture::TextOf(const KBDLLHOOKSTRUCT& key) {
  BYTE state[256] = {};
  const auto hold = [&state](int virtual_key) { state[virtual_key] = 0x80; };
  if (filter_.is_down(VK_LSHIFT) || filter_.is_down(VK_RSHIFT)) {
    hold(VK_SHIFT);
  }
  if (filter_.is_down(VK_LCONTROL) || filter_.is_down(VK_RCONTROL)) {
    hold(VK_CONTROL);
  }
  if (filter_.is_down(VK_LMENU) || filter_.is_down(VK_RMENU)) {
    hold(VK_MENU);
  }
  if (filter_.right_alt_down()) {
    hold(VK_RMENU);
    hold(VK_CONTROL);
  }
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

  const auto& key = *reinterpret_cast<const KBDLLHOOKSTRUCT*>(data);
  const bool pressed = message == WM_KEYDOWN || message == WM_SYSKEYDOWN;
  const bool injected = (key.flags & LLKHF_INJECTED) != 0;
  if (pressed && key.vkCode == VK_CAPITAL && !injected) {
    caps_lock_on_ = !caps_lock_on_;
  }

  Verdict verdict = Verdict::kPass;
  SwitchAction action = SwitchAction::kNone;
  {
    std::lock_guard<std::mutex> lock(mutex_);
    std::string text;
    if (pressed && !injected && filter_.capturing()) {
      text = TextOf(key);
    }
    verdict = filter_.Key(static_cast<int>(key.vkCode), pressed, injected,
                          text, &action);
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

  const auto& mouse = *reinterpret_cast<const MSLLHOOKSTRUCT*>(data);
  const bool injected = (mouse.flags & LLMHF_INJECTED) != 0;
  const int wheel = static_cast<short>(HIWORD(mouse.mouseData));
  Verdict verdict = Verdict::kPass;
  {
    std::lock_guard<std::mutex> lock(mutex_);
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
        verdict = filter_.Button(3, message == WM_XBUTTONDOWN, injected);
        break;
      case WM_MOUSEWHEEL:
        verdict = filter_.Wheel(wheel, false, injected);
        break;
      case WM_MOUSEHWHEEL:
        verdict = filter_.Wheel(wheel, true, injected);
        break;
    }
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
  if (has_events && !delivery_posted_.exchange(true)) {
    PostMessageW(delivery_window_, kDeliverMessage, 0, 0);
  }
  if (action == SwitchAction::kNext) {
    PostMessageW(delivery_window_, kDeliverMessage, 0, 0);
    PostMessageW(delivery_window_, kSwitchKeyMessage,
                 static_cast<WPARAM>(NativeSwitchKey::kNext), 0);
  }
  if (action == SwitchAction::kHome) {
    PostMessageW(delivery_window_, kHomeMessage,
                 static_cast<WPARAM>(generation_.load()), 0);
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
    case kHomeMessage:
      g_capture->EndFromHook(static_cast<int>(wparam));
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

void WindowsInputCapture::EndFromHook(int generation) {
  if (generation != generation_.load()) {
    return;
  }
  {
    std::lock_guard<std::mutex> lock(mutex_);
    if (!filter_.capturing()) {
      return;
    }
  }

  StopCapture();
  flutter_api_->OnCaptureEnded(NativeCaptureEnd::kHomeKey, [] {},
                               [](const FlutterError&) {});
}

}  // namespace ferret_remote_input
