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
  capturing_ = true;
  pin_x_ = x;
  pin_y_ = y;
  move_x_ = 0;
  move_y_ = 0;
  scroll_x_ = 0;
  scroll_y_ = 0;
  keys_down_ = down;
  held_back_.clear();
  switch_keys_.clear();
  queued_.clear();
  sent_modifiers_ = modifiers();
}

void CaptureFilter::Stop() {
  capturing_ = false;
  held_back_.clear();
  switch_keys_.clear();
}

int64_t CaptureFilter::modifiers() const {
  int64_t bits = 0;
  if (keys_down_.count(vk::kLeftShift) || keys_down_.count(vk::kRightShift) ||
      keys_down_.count(vk::kShift)) {
    bits |= kShiftBit;
  }
  if (keys_down_.count(vk::kLeftControl) ||
      keys_down_.count(vk::kRightControl) ||
      keys_down_.count(vk::kControl)) {
    bits |= kControlBit;
  }
  if (keys_down_.count(vk::kLeftMenu) || keys_down_.count(vk::kRightMenu) ||
      keys_down_.count(vk::kMenu)) {
    bits |= kAltBit;
  }
  if (keys_down_.count(vk::kLeftWin) || keys_down_.count(vk::kRightWin)) {
    bits |= kMetaBit;
  }
  return bits;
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
                           const std::string& text, SwitchAction* action) {
  *action = SwitchAction::kNone;
  if (!capturing_ || injected || StaysHere(virtual_key)) {
    return Verdict::kPass;
  }

  if (!pressed) {
    keys_down_.erase(virtual_key);
    const bool was_held_back = held_back_.erase(virtual_key) > 0;
    const bool was_switch = switch_keys_.erase(virtual_key) > 0;
    if (IsModifier(virtual_key)) {
      const int64_t bits = modifiers();
      if (bits != sent_modifiers_) {
        sent_modifiers_ = bits;
        Captured event;
        event.kind = CapturedKind::kModifiers;
        event.modifiers = bits;
        Queue(std::move(event));
      }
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

  const bool is_repeat = held_back_.count(virtual_key) > 0;
  keys_down_.insert(virtual_key);
  held_back_.insert(virtual_key);
  if (IsModifier(virtual_key)) {
    const int64_t bits = modifiers();
    if (bits != sent_modifiers_) {
      sent_modifiers_ = bits;
      Captured event;
      event.kind = CapturedKind::kModifiers;
      event.modifiers = bits;
      Queue(std::move(event));
    }
    return Verdict::kSwallow;
  }

  int64_t bits = modifiers();
  const bool is_switch = (bits & kControlBit) && (bits & kAltBit) &&
                         !(bits & kMetaBit) && !IsPrintable(text);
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
  if (switch_keys_.count(virtual_key)) {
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

Verdict CaptureFilter::Move(int x, int y, bool injected) {
  if (!capturing_ || injected) {
    return Verdict::kPass;
  }

  move_x_ += x - pin_x_;
  move_y_ += y - pin_y_;
  return Verdict::kSwallow;
}

Verdict CaptureFilter::Button(int button, bool pressed, bool injected) {
  if (!capturing_ || injected) {
    return Verdict::kPass;
  }

  const int key = ButtonKey(button);
  if (!pressed && held_back_.erase(key) == 0) {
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
