#ifndef FLUTTER_PLUGIN_FERRET_REMOTE_INPUT_CAPTURE_FILTER_H_
#define FLUTTER_PLUGIN_FERRET_REMOTE_INPUT_CAPTURE_FILTER_H_

#include <cstdint>
#include <set>
#include <string>
#include <vector>

namespace ferret_remote_input {

// The virtual-key codes the filter knows by name, as windows.h has them.
// Plain numbers, so the filter builds and is tested off Windows too.
namespace vk {
constexpr int kShift = 0x10;
constexpr int kControl = 0x11;
constexpr int kMenu = 0x12;
constexpr int kCapital = 0x14;
constexpr int kEscape = 0x1B;
constexpr int kRight = 0x27;
constexpr int kLeftWin = 0x5B;
constexpr int kRightWin = 0x5C;
constexpr int kNumLock = 0x90;
constexpr int kScrollLock = 0x91;
constexpr int kLeftShift = 0xA0;
constexpr int kRightShift = 0xA1;
constexpr int kLeftControl = 0xA2;
constexpr int kRightControl = 0xA3;
constexpr int kLeftMenu = 0xA4;
constexpr int kRightMenu = 0xA5;
constexpr int kBrowserBack = 0xA6;
constexpr int kVolumeUp = 0xAF;
constexpr int kLaunchApp2 = 0xB7;
}  // namespace vk

// Modifier bits, as in NativeCapturedEvent: the Windows key is meta.
constexpr int64_t kShiftBit = 1;
constexpr int64_t kControlBit = 2;
constexpr int64_t kAltBit = 4;
constexpr int64_t kMetaBit = 8;

// Pixels of scrolling per wheel notch, as the injector uses.
constexpr double kScrollPerNotch = 40;
constexpr double kWheelDelta = 120;

enum class CapturedKind { kMove, kButton, kScroll, kKey, kModifiers };

// One event taken from this PC's keyboard or mouse, in the form the Mac
// reports them (see NativeCapturedEvent), with Windows virtual-key codes.
struct Captured {
  CapturedKind kind = CapturedKind::kMove;
  double x = 0;
  double y = 0;
  int64_t code = 0;
  bool pressed = false;
  int64_t modifiers = 0;
  bool is_repeat = false;
  std::string text;
};

enum class Verdict {
  // Windows handles the event as usual.
  kPass,
  // Held back: this PC never sees it.
  kSwallow,
};

enum class SwitchAction { kNone, kNext, kHome };

// What the low-level hooks decide while this PC's keyboard and mouse are
// used on another computer: which events Windows never sees, what goes to
// Dart, and the switch keys Ctrl+Alt+→ and Ctrl+Alt+Esc, caught here so
// home works even when Dart is busy. No Windows calls, so it is tested
// anywhere; the hooks feed it and act on what it says.
class CaptureFilter {
 public:
  // Starts capturing with the pointer pinned at (x, y). [down] are the keys
  // held down right now, as Windows knows them: their releases still reach
  // it, or it would think them held for good. Keys held back by the capture
  // before, still down, stay known: Windows never heard of them.
  void Start(const std::set<int>& down, int x, int y);

  // Stops capturing. While keys whose press was held back are still down,
  // the filter goes on tracking them (see tracking), so their release stays
  // held back and the next capture knows they are held, such as Ctrl and
  // Alt between two Ctrl+Alt+→.
  void Stop();

  // Forgets every key, as after the PC locked: releases it may have missed.
  void Reset();

  bool capturing() const { return capturing_; }

  // Not capturing, but keys whose press was held back are still down: the
  // keyboard hook stays, letting everything else through.
  bool tracking() const { return tracking_; }

  // The modifier bits held, from the keys this filter saw.
  int64_t modifiers() const;

  // The same, from the person's own keys only.
  int64_t physical_modifiers() const;

  // A key went down or up. [text] is what it types with the modifiers
  // held, as Windows says. [action] tells the caller to switch. [injected]
  // is Ferret's own input, which always passes: another program's counts as
  // the person's.
  // [synthetic] is another program's input: its modifiers go over like the
  // person's, its other keys stay here, and none counts toward a switch.
  Verdict Key(int virtual_key, bool pressed, bool injected,
              const std::string& text, SwitchAction* action,
              bool synthetic = false);

  // The pointer would move to (x, y): its distance from the pin is the
  // move, and the pointer stays put.
  Verdict Move(int x, int y, bool injected);

  // [button] is 0 left, 1 right, 2 middle, 3 and 4 the side buttons, held
  // back and not sent.
  Verdict Button(int button, bool pressed, bool injected);

  // A wheel turned by [delta] (120 a notch, positive away from you or to
  // the right).
  Verdict Wheel(int delta, bool horizontal, bool injected);

  // Whether the right Alt key is down, which is AltGr on many layouts.
  bool right_alt_down() const;

  // Whether keys are down, held back or down since before the capture:
  // the other computer may hold them too, so their release must still come
  // through the hook.
  bool holds_keys() const { return !keys_down_.empty(); }

  // Whether the button [virtual_key] (VK_LBUTTON…) went down past the
  // filter, before the capture or as Ferret's own input, and Windows hasn't
  // seen it come up: it may show as down.
  bool button_down_before(int virtual_key) const {
    return buttons_before_.count(virtual_key) > 0;
  }

  // Whether mouse buttons are held back.
  bool holds_buttons() const {
    for (const int key : held_back_) {
      if (key <= 0x06) {
        return true;
      }
    }
    return false;
  }

  // Whether [virtual_key] is down, as far as this filter saw.
  bool is_down(int virtual_key) const {
    return keys_down_.count(virtual_key) > 0;
  }

  // What was taken since the last call, in order, with moves and scrolls
  // added up in between.
  std::vector<Captured> Take();

  // Whether anything waits for Take.
  bool has_events() const { return !queued_.empty() || HasMotion(); }

 private:
  static bool IsModifier(int virtual_key);
  static bool IsKeyboardKey(int virtual_key);
  static bool IsButtonKey(int virtual_key);
  static bool StaysHere(int virtual_key);

  Verdict Track(int key, bool pressed);
  bool StillHeldByOther(int virtual_key) const;
  void QueueModifiers();
  void TakeMotion();
  bool HasMotion() const;
  void Queue(Captured event);

  bool capturing_ = false;
  bool tracking_ = false;
  int pin_x_ = 0;
  int pin_y_ = 0;
  double move_x_ = 0;
  double move_y_ = 0;
  double scroll_x_ = 0;
  double scroll_y_ = 0;

  // Keys down now, wherever their press went: the modifiers held.
  std::set<int> keys_down_;
  // Keys and buttons whose press was held back: only their release is
  // held back too. Any other release reaches Windows, which saw the press.
  std::set<int> held_back_;
  // Switch keys held back on the way down: their release isn't sent.
  std::set<int> switch_keys_;
  // Modifiers the person holds, and modifiers another program holds, apart:
  // both go over, only the person's count toward a switch key.
  std::set<int> own_modifiers_;
  std::set<int> others_modifiers_;
  // Modifiers found down at the start, by whoever: the first release of
  // either kind brings them up.
  std::set<int> scanned_modifiers_;
  // Buttons down past the filter, until Windows sees them come up.
  std::set<int> buttons_before_;
  int64_t sent_modifiers_ = 0;
  std::vector<Captured> queued_;
};

}  // namespace ferret_remote_input

#endif  // FLUTTER_PLUGIN_FERRET_REMOTE_INPUT_CAPTURE_FILTER_H_
