#include "capture_filter.h"

#include <gtest/gtest.h>

#include <set>
#include <string>
#include <vector>

namespace ferret_remote_input {
namespace {

constexpr int kA = 0x41;
constexpr int kQ = 0x51;

Verdict Press(CaptureFilter& filter, int key, const std::string& text = "",
              SwitchAction* action = nullptr) {
  SwitchAction ignored;
  return filter.Key(key, true, false, text,
                    action == nullptr ? &ignored : action);
}

Verdict Release(CaptureFilter& filter, int key) {
  SwitchAction ignored;
  return filter.Key(key, false, false, "", &ignored);
}

TEST(CaptureFilter, PassesEverythingWhenNotCapturing) {
  CaptureFilter filter;
  EXPECT_EQ(Press(filter, kA, "a"), Verdict::kPass);
  EXPECT_EQ(filter.Move(10, 10, false), Verdict::kPass);
  EXPECT_EQ(filter.Button(0, true, false), Verdict::kPass);
  EXPECT_TRUE(filter.Take().empty());
}

TEST(CaptureFilter, HoldsBackKeysAndSendsThemWithWhatTheyType) {
  CaptureFilter filter;
  filter.Start({}, 500, 400);

  EXPECT_EQ(Press(filter, kA, "a"), Verdict::kSwallow);
  EXPECT_EQ(Press(filter, kA, "a"), Verdict::kSwallow);
  EXPECT_EQ(Release(filter, kA), Verdict::kSwallow);

  const std::vector<Captured> events = filter.Take();
  ASSERT_EQ(events.size(), 3u);
  EXPECT_EQ(events[0].kind, CapturedKind::kKey);
  EXPECT_EQ(events[0].code, kA);
  EXPECT_TRUE(events[0].pressed);
  EXPECT_FALSE(events[0].is_repeat);
  EXPECT_EQ(events[0].text, "a");
  EXPECT_TRUE(events[1].is_repeat);
  EXPECT_FALSE(events[2].pressed);
}

TEST(CaptureFilter, MovesAreTheDistanceFromThePinAddedUp) {
  CaptureFilter filter;
  filter.Start({}, 500, 400);

  EXPECT_EQ(filter.Move(503, 398, false), Verdict::kSwallow);
  EXPECT_EQ(filter.Move(501, 401, false), Verdict::kSwallow);
  Press(filter, kA, "a");
  filter.Move(500, 410, false);

  const std::vector<Captured> events = filter.Take();
  ASSERT_EQ(events.size(), 3u);
  EXPECT_EQ(events[0].kind, CapturedKind::kMove);
  EXPECT_DOUBLE_EQ(events[0].x, 4);
  EXPECT_DOUBLE_EQ(events[0].y, -1);
  EXPECT_EQ(events[1].kind, CapturedKind::kKey);
  EXPECT_DOUBLE_EQ(events[2].y, 10);
}

TEST(CaptureFilter, ScrollsAsTheMacReportsThem) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);

  filter.Wheel(120, false, false);
  filter.Wheel(120, false, false);
  filter.Wheel(120, true, false);

  const std::vector<Captured> events = filter.Take();
  ASSERT_EQ(events.size(), 1u);
  EXPECT_EQ(events[0].kind, CapturedKind::kScroll);
  EXPECT_DOUBLE_EQ(events[0].y, 2 * kScrollPerNotch);
  EXPECT_DOUBLE_EQ(events[0].x, -kScrollPerNotch);
}

TEST(CaptureFilter, LetsItsOwnAndOtherInjectedInputThrough) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);
  SwitchAction action;

  EXPECT_EQ(filter.Key(kA, true, true, "a", &action), Verdict::kPass);
  EXPECT_EQ(filter.Move(5, 5, true), Verdict::kPass);
  EXPECT_EQ(filter.Button(0, true, true), Verdict::kPass);
  EXPECT_FALSE(filter.has_events());
}

TEST(CaptureFilter, ReleasesOfWhatWasDownBeforeReachWindows) {
  CaptureFilter filter;
  filter.Start({vk::kLeftControl, vk::kLeftMenu, 0x01}, 0, 0);
  EXPECT_EQ(filter.modifiers(), kControlBit | kAltBit);

  EXPECT_EQ(Release(filter, vk::kLeftControl), Verdict::kPass);
  EXPECT_EQ(Release(filter, vk::kLeftMenu), Verdict::kPass);
  EXPECT_EQ(filter.Button(0, false, false), Verdict::kPass);

  // The other computer still hears that they went up.
  const std::vector<Captured> events = filter.Take();
  ASSERT_EQ(events.size(), 2u);
  EXPECT_EQ(events[1].kind, CapturedKind::kModifiers);
  EXPECT_EQ(events[1].modifiers, 0);
}

TEST(CaptureFilter, ModifiersGoOverOnTheirOwnAndWithKeys) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);

  EXPECT_EQ(Press(filter, vk::kLeftControl), Verdict::kSwallow);
  Press(filter, 0x43, "\x03");
  Release(filter, 0x43);
  EXPECT_EQ(Release(filter, vk::kLeftControl), Verdict::kSwallow);

  const std::vector<Captured> events = filter.Take();
  ASSERT_EQ(events.size(), 4u);
  EXPECT_EQ(events[0].kind, CapturedKind::kModifiers);
  EXPECT_EQ(events[0].modifiers, kControlBit);
  EXPECT_EQ(events[1].modifiers, kControlBit);
  EXPECT_EQ(events[3].kind, CapturedKind::kModifiers);
  EXPECT_EQ(events[3].modifiers, 0);
}

TEST(CaptureFilter, CtrlAltEscapeGoesHomeAndIsNeverSent) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);
  Press(filter, vk::kLeftControl);
  Press(filter, vk::kLeftMenu);
  filter.Take();

  SwitchAction action;
  EXPECT_EQ(Press(filter, vk::kEscape, "\x1b", &action), Verdict::kSwallow);
  EXPECT_EQ(action, SwitchAction::kHome);
  EXPECT_EQ(Release(filter, vk::kEscape), Verdict::kSwallow);
  EXPECT_TRUE(filter.Take().empty());
}

TEST(CaptureFilter, CtrlAltRightGoesToTheNextComputer) {
  CaptureFilter filter;
  filter.Start({vk::kRightControl, vk::kLeftMenu}, 0, 0);

  SwitchAction action;
  EXPECT_EQ(Press(filter, vk::kRight, "", &action), Verdict::kSwallow);
  EXPECT_EQ(action, SwitchAction::kNext);
  EXPECT_TRUE(filter.Take().empty());
}

TEST(CaptureFilter, AnotherProgramsKeysStayHereButItsModifiersGoOver) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);
  SwitchAction action;
  // Typing from automation stays on this PC.
  EXPECT_EQ(filter.Key(kA, true, false, "a", &action, true), Verdict::kPass);
  EXPECT_EQ(filter.Key(kA, false, false, "", &action, true), Verdict::kPass);
  EXPECT_FALSE(filter.has_events());

  // A remapper's Ctrl goes over.
  EXPECT_EQ(filter.Key(vk::kLeftControl, true, false, "", &action, true),
            Verdict::kSwallow);
  EXPECT_EQ(filter.modifiers(), kControlBit);
}

TEST(CaptureFilter, AnotherProgramsModifiersNeverMakeASwitch) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);
  SwitchAction action;
  filter.Key(vk::kLeftControl, true, false, "", &action, true);
  Press(filter, vk::kLeftMenu);

  Press(filter, vk::kRight, "", &action);
  EXPECT_EQ(action, SwitchAction::kNone);

  // Nor block one: a synthetic Windows key with the person's Ctrl+Alt.
  CaptureFilter other;
  other.Start({}, 0, 0);
  other.Key(vk::kLeftWin, true, false, "", &action, true);
  Press(other, vk::kLeftControl);
  Press(other, vk::kLeftMenu);
  Press(other, vk::kEscape, "", &action);
  EXPECT_EQ(action, SwitchAction::kHome);
}

TEST(CaptureFilter, AnotherProgramsEscapeNeverBlocksThePersonsHome) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);
  SwitchAction action;
  // A remapper's Escape, still held.
  filter.Key(vk::kEscape, true, false, "", &action, true);
  Press(filter, vk::kLeftControl);
  Press(filter, vk::kLeftMenu);

  // The person's own Escape still goes home.
  filter.Key(vk::kEscape, true, false, "", &action, false);
  EXPECT_EQ(action, SwitchAction::kHome);
}

TEST(CaptureFilter, AnotherProgramsCtrlOnTopOfTheOwnLeavesItHeld) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);
  SwitchAction action;
  Press(filter, vk::kLeftControl);
  // Another program presses and lets go of the same Ctrl.
  filter.Key(vk::kLeftControl, true, false, "", &action, true);
  filter.Key(vk::kLeftControl, false, false, "", &action, true);
  EXPECT_EQ(filter.modifiers(), kControlBit);

  Press(filter, vk::kLeftMenu);
  Press(filter, vk::kEscape, "", &action);
  EXPECT_EQ(action, SwitchAction::kHome);
}

TEST(CaptureFilter, AnotherProgramsKeyStaysItsAcrossASwitch) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);
  SwitchAction action;
  filter.Key(vk::kLeftWin, true, false, "", &action, true);
  Press(filter, vk::kLeftControl);
  Press(filter, vk::kLeftMenu);
  Press(filter, vk::kRight, "", &action);
  Release(filter, vk::kRight);
  filter.Stop();

  // On the next computer, still another program's: no veto on Home.
  filter.Start({}, 0, 0);
  Press(filter, vk::kEscape, "", &action);
  EXPECT_EQ(action, SwitchAction::kHome);
}

TEST(CaptureFilter, AModifierDownAtTheStartComesUpWithAnotherProgramsRelease) {
  // A remapper's Ctrl, held when the capture starts.
  CaptureFilter filter;
  filter.Start({vk::kLeftControl}, 0, 0);
  SwitchAction action;
  filter.Key(vk::kLeftControl, false, false, "", &action, true);
  EXPECT_EQ(filter.modifiers(), 0);

  Press(filter, kA, "a");
  EXPECT_EQ(filter.Take().back().modifiers, 0);
}

TEST(CaptureFilter, WindowsKeyWithCtrlAltIsNoSwitch) {
  CaptureFilter filter;
  filter.Start({vk::kLeftControl, vk::kLeftMenu, vk::kLeftWin}, 0, 0);

  SwitchAction action;
  Press(filter, vk::kEscape, "\x1b", &action);
  EXPECT_EQ(action, SwitchAction::kNone);
  EXPECT_EQ(filter.Take().size(), 1u);
}

TEST(CaptureFilter, WhatAltGrTypesGoesAsTextNotAShortcut) {
  CaptureFilter filter;
  // AltGr: Windows adds a left Ctrl to the right Alt.
  filter.Start({}, 0, 0);
  Press(filter, vk::kLeftControl);
  Press(filter, vk::kRightMenu);
  filter.Take();

  Press(filter, kQ, "@");
  const std::vector<Captured> events = filter.Take();
  ASSERT_EQ(events.size(), 1u);
  EXPECT_EQ(events[0].text, "@");
  EXPECT_EQ(events[0].modifiers, 0);
}

TEST(CaptureFilter, LockKeysStayOnThisComputer) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);
  EXPECT_EQ(Press(filter, vk::kCapital), Verdict::kPass);
  EXPECT_EQ(Release(filter, vk::kCapital), Verdict::kPass);
  EXPECT_FALSE(filter.has_events());
}

TEST(CaptureFilter, VolumeAndMediaKeysStayOnThisComputer) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);
  EXPECT_EQ(Press(filter, vk::kVolumeUp), Verdict::kPass);
  EXPECT_EQ(Release(filter, vk::kVolumeUp), Verdict::kPass);
  EXPECT_FALSE(filter.has_events());
}

TEST(CaptureFilter, OtherButtonsAreHeldBackButNotSent) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);
  EXPECT_EQ(filter.Button(3, true, false), Verdict::kSwallow);
  EXPECT_EQ(filter.Button(3, false, false), Verdict::kSwallow);
  EXPECT_EQ(filter.Button(1, true, false), Verdict::kSwallow);

  const std::vector<Captured> events = filter.Take();
  ASSERT_EQ(events.size(), 1u);
  EXPECT_EQ(events[0].kind, CapturedKind::kButton);
  EXPECT_EQ(events[0].code, 1);
}

TEST(CaptureFilter, AfterStopAHeldBackKeyStaysHeldBackUntilItComesUp) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);
  Press(filter, kA, "a");
  filter.Stop();
  EXPECT_TRUE(filter.tracking());

  // Windows never saw it go down.
  EXPECT_EQ(Release(filter, kA), Verdict::kSwallow);
  EXPECT_FALSE(filter.tracking());
  EXPECT_EQ(Press(filter, kA, "a"), Verdict::kPass);
}

TEST(CaptureFilter, EitherSideCodesFromTheScanAreLeftOut) {
  // GetAsyncKeyState reports VK_CONTROL and VK_MENU too; the hooks only
  // ever report left and right.
  CaptureFilter filter;
  filter.Start({vk::kControl, vk::kLeftControl, vk::kMenu, vk::kLeftMenu,
                0x01},
               0, 0);
  Release(filter, vk::kLeftControl);
  Release(filter, vk::kLeftMenu);
  EXPECT_EQ(filter.modifiers(), 0);

  SwitchAction action;
  Press(filter, vk::kEscape, "\x1b", &action);
  EXPECT_EQ(action, SwitchAction::kNone);
  Press(filter, kA, "a");
  const std::vector<Captured> events = filter.Take();
  ASSERT_FALSE(events.empty());
  EXPECT_EQ(events.back().modifiers, 0);
}

TEST(CaptureFilter, AKeyDownBeforeRepeatsIntoNothingAndComesUpOnWindows) {
  CaptureFilter filter;
  filter.Start({vk::kLeftControl, vk::kLeftMenu, vk::kRight}, 0, 0);

  SwitchAction action;
  EXPECT_EQ(Press(filter, vk::kRight, "", &action), Verdict::kSwallow);
  EXPECT_EQ(action, SwitchAction::kNone);
  EXPECT_EQ(Release(filter, vk::kRight), Verdict::kPass);
  EXPECT_TRUE(filter.Take().empty());
}

TEST(CaptureFilter, ASwitchKeyHeldDownSwitchesOnce) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);
  Press(filter, vk::kLeftControl);
  Press(filter, vk::kLeftMenu);

  SwitchAction action;
  Press(filter, vk::kRight, "", &action);
  EXPECT_EQ(action, SwitchAction::kNext);
  EXPECT_EQ(Press(filter, vk::kRight, "", &action), Verdict::kSwallow);
  EXPECT_EQ(action, SwitchAction::kNone);
  EXPECT_EQ(Release(filter, vk::kRight), Verdict::kSwallow);
}

TEST(CaptureFilter, CtrlAltHeldFromOneComputerToTheNext) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);
  Press(filter, vk::kLeftControl);
  Press(filter, vk::kLeftMenu);
  SwitchAction action;
  Press(filter, vk::kRight, "", &action);
  Release(filter, vk::kRight);
  filter.Stop();

  // Windows never saw Ctrl and Alt go down, so its scan doesn't have them.
  filter.Start({}, 0, 0);
  EXPECT_EQ(filter.modifiers(), kControlBit | kAltBit);
  Press(filter, vk::kRight, "", &action);
  EXPECT_EQ(action, SwitchAction::kNext);
  EXPECT_EQ(Release(filter, vk::kLeftControl), Verdict::kSwallow);
}

TEST(CaptureFilter, ResetForgetsEveryKey) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);
  Press(filter, vk::kLeftWin);
  filter.Reset();
  EXPECT_FALSE(filter.tracking());
  filter.Start({}, 0, 0);
  EXPECT_EQ(filter.modifiers(), 0);
}

TEST(CaptureFilter, KnowsWhenKeysAndButtonsAreHeld) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);
  filter.Button(0, true, false);
  EXPECT_FALSE(filter.holds_keys());
  EXPECT_TRUE(filter.holds_buttons());

  Press(filter, vk::kLeftShift);
  EXPECT_TRUE(filter.holds_keys());
  Release(filter, vk::kLeftShift);
  EXPECT_FALSE(filter.holds_keys());
}

TEST(CaptureFilter, AKeyThatStaysHereIsNeverCountedAsHeld) {
  CaptureFilter filter;
  filter.Start({vk::kVolumeUp, vk::kCapital}, 0, 0);
  EXPECT_FALSE(filter.holds_keys());
}

TEST(CaptureFilter, ButtonsDownBeforeAreKnownUntilTheyComeUp) {
  CaptureFilter filter;
  filter.Start({0x01}, 0, 0);
  EXPECT_TRUE(filter.button_down_before(0x01));
  EXPECT_FALSE(filter.button_down_before(0x02));

  EXPECT_EQ(filter.Button(0, false, false), Verdict::kPass);
  EXPECT_FALSE(filter.button_down_before(0x01));
}

TEST(CaptureFilter, FerretsOwnButtonPressIsExpectedDown) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);
  EXPECT_EQ(filter.Button(0, true, true), Verdict::kPass);
  EXPECT_TRUE(filter.button_down_before(0x01));
  EXPECT_EQ(filter.Button(0, false, true), Verdict::kPass);
  EXPECT_FALSE(filter.button_down_before(0x01));
}

TEST(CaptureFilter, AModifierDownSinceBeforeCountsAsHeld) {
  // Sent to the other computer when entering: its release must come too.
  CaptureFilter filter;
  filter.Start({vk::kLeftShift}, 0, 0);
  EXPECT_TRUE(filter.holds_keys());
  Release(filter, vk::kLeftShift);
  EXPECT_FALSE(filter.holds_keys());
}

TEST(CaptureFilter, SideButtonsAreHeldBackOneByOne) {
  CaptureFilter filter;
  filter.Start({}, 0, 0);
  filter.Button(3, true, false);
  filter.Button(4, true, false);
  EXPECT_EQ(filter.Button(3, false, false), Verdict::kSwallow);
  EXPECT_EQ(filter.Button(4, false, false), Verdict::kSwallow);
}

}  // namespace
}  // namespace ferret_remote_input
