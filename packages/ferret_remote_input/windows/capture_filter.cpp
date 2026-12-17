#include "capture_filter.h"

#include <utility>

namespace ferret_remote_input {

namespace {

// Buttons go in the same sets as keys, by their virtual-key codes.
int ButtonKey(int button) {
  switch (button) {
    case 0:
      return 0x01;  // VK_LBUTTON
    case 1:
      return 0x02;  // VK_RBUTTON
    case 2:
      return 0x04;  // VK_MBUTTON
    case 4:
      return 0x06;  // VK_XBUTTON2
  }
  return 0x05;  // VK_XBUTTON1, for every other button
}

bool IsPrintable(const std::string& text) {
  if (text.empty()) {
    return false;
  }
  for (const unsigned char byte : text) {
    if (byte < 0x20 || byte == 0x7f) {
      return false;
    }
  }
  return true;
}

}  // namespace

void CaptureFilter::Start(const std::set<int>& down, int x, int y) {
  if (!tracking_) {
    keys_down_.clear();
    held_back_.clear();
    switch_keys_.clear();
  }
  capturing_ = true;
  tracking_ = false;
  buttons_before_.clear();
  pin_x_ = x;
  pin_y_ = y;
  move_x_ = 0;
  move_y_ = 0;
  scroll_x_ = 0;
  scroll_y_ = 0;
  queued_.clear();
  for (const int key : down) {
    // Keys that stay here come up past the filter: never counted as held.
    if (IsKeyboardKey(key) && !StaysHere(key)) {
      keys_down_.insert(key);
    }
    if (IsButtonKey(key)) {
      buttons_before_.insert(key);
    }
  }
  sent_modifiers_ = modifiers();
}

void CaptureFilter::Stop() {
  capturing_ = false;
  synthetic_down_.clear();
  tracking_ = !held_back_.empty();
  if (!tracking_) {
    switch_keys_.clear();
  }
}

void CaptureFilter::Reset() {
  capturing_ = false;
  synthetic_down_.clear();
  tracking_ = false;
  keys_down_.clear();
  held_back_.clear();
  switch_keys_.clear();
}

// Left and right only: the hooks never report the either-side codes, so
// one of those from GetAsyncKeyState would never come up again.
int64_t CaptureFilter::modifiers() const {
  int64_t bits = 0;
  if (keys_down_.count(vk::kLeftShift) || keys_down_.count(vk::kRightShift)) {
    bits |= kShiftBit;
  }
  if (keys_down_.count(vk::kLeftControl) ||
      keys_down_.count(vk::kRightControl)) {
    bits |= kControlBit;
  }
  if (keys_down_.count(vk::kLeftMenu) || keys_down_.count(vk::kRightMenu)) {
    bits |= kAltBit;
  }
  if (keys_down_.count(vk::kLeftWin) || keys_down_.count(vk::kRightWin)) {
    bits |= kMetaBit;
  }
  return bits;
}

bool CaptureFilter::IsButtonKey(int virtual_key) {
  return virtual_key == 0x01 || virtual_key == 0x02 ||
         (virtual_key >= 0x04 && virtual_key <= 0x06);
}

// Not a mouse button, nor a modifier's either-side code, which the hooks
// never report.
bool CaptureFilter::IsKeyboardKey(int virtual_key) {
  switch (virtual_key) {
    case 0x01:  // VK_LBUTTON
    case 0x02:  // VK_RBUTTON
    case 0x04:  // VK_MBUTTON
    case 0x05:  // VK_XBUTTON1
    case 0x06:  // VK_XBUTTON2
    case vk::kShift:
    case vk::kControl:
    case vk::kMenu:
      return false;
  }
  return true;
}

bool CaptureFilter::right_alt_down() const {
  return keys_down_.count(vk::kRightMenu) > 0;
}

bool CaptureFilter::IsModifier(int virtual_key) {
  switch (virtual_key) {
    case vk::kShift:
    case vk::kControl:
    case vk::kMenu:
    case vk::kLeftShift:
    case vk::kRightShift:
    case vk::kLeftControl:
    case vk::kRightControl:
    case vk::kLeftMenu:
    case vk::kRightMenu:
    case vk::kLeftWin:
    case vk::kRightWin:
      return true;
  }
  return false;
}

// Keys that keep working here. The lock keys, as Deskflow leaves them:
// Caps Lock then shapes the text that goes over. The browser, volume,
// media and launch keys (VK_BROWSER_BACK to VK_LAUNCH_APP2), which a Mac
// keeps for itself too.
bool CaptureFilter::StaysHere(int virtual_key) {
  return virtual_key == vk::kCapital || virtual_key == vk::kNumLock ||
         virtual_key == vk::kScrollLock ||
         (virtual_key >= vk::kBrowserBack && virtual_key <= vk::kLaunchApp2);
}

Verdict CaptureFilter::Key(int virtual_key, bool pressed, bool injected,
                           const std::string& text, SwitchAction* action,
                           bool synthetic) {
  *action = SwitchAction::kNone;
  if (injected || StaysHere(virtual_key)) {
    return Verdict::kPass;
  }

  if (!capturing_) {
    return Track(virtual_key, pressed);
  }

  // Another program's keys, other than modifiers, kept apart from the
  // person's: never a repeat of a physical key, never a switch.
  if (synthetic && !IsModifier(virtual_key)) {
    return SyntheticKey(virtual_key, pressed, text);
  }

  if (!pressed) {
    keys_down_.erase(virtual_key);
    const bool was_held_back = held_back_.erase(virtual_key) > 0;
    const bool was_switch = switch_keys_.erase(virtual_key) > 0;
    if (IsModifier(virtual_key)) {
      QueueModifiers();
    }
    if (!was_held_back) {
      return Verdict::kPass;
    }
    if (!was_switch && !IsModifier(virtual_key)) {
      Captured event;
      event.kind = CapturedKind::kKey;
      event.code = virtual_key;
      event.modifiers = modifiers();
      Queue(std::move(event));
    }
    return Verdict::kSwallow;
  }

  // Down since before the capture, and repeating: Windows saw its press,
  // so its release goes there, and nothing of it goes over.
  if (keys_down_.count(virtual_key) && !held_back_.count(virtual_key)) {
    return Verdict::kSwallow;
  }

  const bool is_repeat = held_back_.count(virtual_key) > 0;
  keys_down_.insert(virtual_key);
  held_back_.insert(virtual_key);
  if (IsModifier(virtual_key)) {
    QueueModifiers();
    return Verdict::kSwallow;
  }
  // A switch key held down switches once.
  if (switch_keys_.count(virtual_key)) {
    return Verdict::kSwallow;
  }

  int64_t bits = modifiers();
  const bool is_switch = !is_repeat && !synthetic && (bits & kControlBit) &&
                         (bits & kAltBit) && !(bits & kMetaBit) &&
                         !IsPrintable(text);
  if (is_switch && virtual_key == vk::kEscape) {
    switch_keys_.insert(virtual_key);
    *action = SwitchAction::kHome;
    return Verdict::kSwallow;
  }
  if (is_switch && virtual_key == vk::kRight) {
    switch_keys_.insert(virtual_key);
    *action = SwitchAction::kNext;
    return Verdict::kSwallow;
  }

  // AltGr is Ctrl and Alt to Windows; what it types goes over as text,
  // not as a Ctrl+Alt shortcut.
  if (right_alt_down() && IsPrintable(text)) {
    bits &= ~(kControlBit | kAltBit);
  }

  Captured event;
  event.kind = CapturedKind::kKey;
  event.code = virtual_key;
  event.pressed = true;
  event.modifiers = bits;
  event.is_repeat = is_repeat;
  event.text = text;
  Queue(std::move(event));
  return Verdict::kSwallow;
}

// Between captures: keys held back stay known until they come up, and
// their release stays held back, as Windows never saw them go down.
Verdict CaptureFilter::Track(int key, bool pressed) {
  if (!tracking_) {
    return Verdict::kPass;
  }
  if (pressed) {
    keys_down_.insert(key);
    return Verdict::kPass;
  }

  keys_down_.erase(key);
  switch_keys_.erase(key);
  const bool was_held_back = held_back_.erase(key) > 0;
  if (held_back_.empty()) {
    tracking_ = false;
  }
  if (was_held_back) {
    return Verdict::kSwallow;
  }
  return Verdict::kPass;
}

void CaptureFilter::QueueModifiers() {
  const int64_t bits = modifiers();
  if (bits == sent_modifiers_) {
    return;
  }
  sent_modifiers_ = bits;
  Captured event;
  event.kind = CapturedKind::kModifiers;
  event.modifiers = bits;
  Queue(std::move(event));
}

Verdict CaptureFilter::SyntheticKey(int virtual_key, bool pressed,
                                    const std::string& text) {
  if (!pressed) {
    if (synthetic_down_.erase(virtual_key) == 0) {
      return Verdict::kPass;
    }
    Captured event;
    event.kind = CapturedKind::kKey;
    event.code = virtual_key;
    event.modifiers = modifiers();
    Queue(std::move(event));
    return Verdict::kSwallow;
  }

  const bool is_repeat = synthetic_down_.count(virtual_key) > 0;
  synthetic_down_.insert(virtual_key);
  Captured event;
  event.kind = CapturedKind::kKey;
  event.code = virtual_key;
  event.pressed = true;
  event.modifiers = modifiers();
  event.is_repeat = is_repeat;
  event.text = text;
  Queue(std::move(event));
  return Verdict::kSwallow;
}

namespace {

void AppendUtf8(std::string* out, uint32_t code_point) {
  if (code_point < 0x80) {
    out->push_back(static_cast<char>(code_point));
    return;
  }
  if (code_point < 0x800) {
    out->push_back(static_cast<char>(0xC0 | (code_point >> 6)));
    out->push_back(static_cast<char>(0x80 | (code_point & 0x3F)));
    return;
  }
  if (code_point < 0x10000) {
    out->push_back(static_cast<char>(0xE0 | (code_point >> 12)));
    out->push_back(static_cast<char>(0x80 | ((code_point >> 6) & 0x3F)));
    out->push_back(static_cast<char>(0x80 | (code_point & 0x3F)));
    return;
  }
  out->push_back(static_cast<char>(0xF0 | (code_point >> 18)));
  out->push_back(static_cast<char>(0x80 | ((code_point >> 12) & 0x3F)));
  out->push_back(static_cast<char>(0x80 | ((code_point >> 6) & 0x3F)));
  out->push_back(static_cast<char>(0x80 | (code_point & 0x3F)));
}

constexpr uint32_t kReplacement = 0xFFFD;

}  // namespace

std::string Utf16Joiner::Feed(uint16_t unit) {
  std::string out;
  const bool is_high = unit >= 0xD800 && unit <= 0xDBFF;
  const bool is_low = unit >= 0xDC00 && unit <= 0xDFFF;
  if (is_low && high_ != 0) {
    const uint32_t code_point =
        0x10000 + ((static_cast<uint32_t>(high_) - 0xD800) << 10) +
        (static_cast<uint32_t>(unit) - 0xDC00);
    high_ = 0;
    AppendUtf8(&out, code_point);
    return out;
  }
  // A high one left waiting, with no low one after it.
  if (high_ != 0) {
    AppendUtf8(&out, kReplacement);
    high_ = 0;
  }
  if (is_high) {
    high_ = unit;
    return out;
  }
  if (is_low) {
    AppendUtf8(&out, kReplacement);
    return out;
  }
  AppendUtf8(&out, unit);
  return out;
}

Verdict CaptureFilter::Move(int x, int y, bool injected) {
  if (!capturing_ || injected) {
    return Verdict::kPass;
  }

  move_x_ += x - pin_x_;
  move_y_ += y - pin_y_;
  return Verdict::kSwallow;
}

Verdict CaptureFilter::Button(int button, bool pressed, bool injected) {
  const int key = ButtonKey(button);
  // Ferret's own, for a computer controlling this one: it passes, and
  // Windows shows it down, as it should.
  if (injected) {
    if (pressed) {
      buttons_before_.insert(key);
    }
    if (!pressed) {
      buttons_before_.erase(key);
    }
    return Verdict::kPass;
  }

  if (!capturing_) {
    return Track(key, pressed);
  }
  if (!pressed && held_back_.erase(key) == 0) {
    buttons_before_.erase(key);
    return Verdict::kPass;
  }
  if (pressed) {
    held_back_.insert(key);
  }
  if (button < 0 || button > 2) {
    return Verdict::kSwallow;
  }

  Captured event;
  event.kind = CapturedKind::kButton;
  event.code = button;
  event.pressed = pressed;
  Queue(std::move(event));
  return Verdict::kSwallow;
}

Verdict CaptureFilter::Wheel(int delta, bool horizontal, bool injected) {
  if (!capturing_ || injected) {
    return Verdict::kPass;
  }

  // As the Mac reports it: positive y moves the content down, positive x
  // moves it right. A wheel turned away from you scrolls up, which moves
  // the content down; tilted right, the content moves left.
  const double points = delta * kScrollPerNotch / kWheelDelta;
  if (horizontal) {
    scroll_x_ -= points;
    return Verdict::kSwallow;
  }
  scroll_y_ += points;
  return Verdict::kSwallow;
}

std::vector<Captured> CaptureFilter::Take() {
  TakeMotion();
  std::vector<Captured> events = std::move(queued_);
  queued_.clear();
  return events;
}

bool CaptureFilter::HasMotion() const {
  return move_x_ != 0 || move_y_ != 0 || scroll_x_ != 0 || scroll_y_ != 0;
}

void CaptureFilter::Queue(Captured event) {
  TakeMotion();
  queued_.push_back(std::move(event));
}

// Moves and scrolls that added up go before what comes next.
void CaptureFilter::TakeMotion() {
  if (move_x_ != 0 || move_y_ != 0) {
    Captured move;
    move.kind = CapturedKind::kMove;
    move.x = move_x_;
    move.y = move_y_;
    queued_.push_back(move);
    move_x_ = 0;
    move_y_ = 0;
  }
  if (scroll_x_ != 0 || scroll_y_ != 0) {
    Captured scroll;
    scroll.kind = CapturedKind::kScroll;
    scroll.x = scroll_x_;
    scroll.y = scroll_y_;
    queued_.push_back(scroll);
    scroll_x_ = 0;
    scroll_y_ = 0;
  }
}

}  // namespace ferret_remote_input
