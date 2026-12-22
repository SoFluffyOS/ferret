#ifndef RUNNER_TRAY_POPOVER_H_
#define RUNNER_TRAY_POPOVER_H_

#include <windows.h>

#include <functional>

// The small window by the tray icon, as the popover under a Mac's menubar
// icon: no frame, above other windows, out of the taskbar and Alt+Tab, and
// gone on a click anywhere else. Flutter makes the window and shows it once
// its first frame is drawn; this takes it over from then on.
class TrayPopover {
 public:
  // |owner| and |icon_id| name the tray icon. |on_visible| hears the
  // popover showing and hiding.
  TrayPopover(HWND owner, UINT icon_id, std::function<void(bool)> on_visible);
  ~TrayPopover();

  TrayPopover(const TrayPopover&) = delete;
  TrayPopover& operator=(const TrayPopover&) = delete;

  // Takes over |window|, not shown yet, to show |width| by |height| points.
  bool Adopt(HWND window, int width, int height);

  // Hides the popover and gives its window back.
  void Release();

  bool has_window() const { return window_ != nullptr; }

  // Where the icon was clicked, on the screen: the popover opens there.
  // Only the click knows, since an icon under the ^ arrow has no place of its
  // own once that flyout closes.
  void SetAnchor(POINT anchor) { anchor_ = anchor; }

  // Opens the popover, or closes it when it is open.
  void OnIconClicked();

  void Hide();

  // Keeps the popover open while something else takes the focus for a
  // moment, such as the Windows Hello prompt.
  void SetHeldOpen(bool held_open);

 private:
  static LRESULT CALLBACK SubclassProc(HWND window, UINT message,
                                       WPARAM wparam, LPARAM lparam,
                                       UINT_PTR id, DWORD_PTR data);
  LRESULT OnMessage(HWND window, UINT message, WPARAM wparam, LPARAM lparam);
  void Show();
  void Place();
  bool IsPressOnIcon() const;

  HWND owner_;
  UINT icon_id_;
  std::function<void(bool)> on_visible_;
  HWND window_ = nullptr;
  POINT anchor_ = {};
  int width_ = 0;
  int height_ = 0;
  bool drawn_ = false;
  bool held_open_ = false;
  bool placing_ = false;
  // When a press on the icon itself closed the popover, or 0.
  ULONGLONG closed_by_icon_at_ = 0;
};

#endif  // RUNNER_TRAY_POPOVER_H_
