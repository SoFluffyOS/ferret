#ifndef FERRET_DRAG_DROP_TARGET_H_
#define FERRET_DRAG_DROP_TARGET_H_

#include <oleidl.h>
#include <shlobj.h>
#include <windows.h>
#include <wrl/client.h>
#include <wrl/implements.h>

#include <functional>

#include "drop_data.h"

namespace ferret_drag {

// What a view's window is told about a drag over it, in physical pixels
// from its top left.
struct DropEvents {
  std::function<void(POINT, const DropPreview&)> entered;
  std::function<void(POINT)> moved;
  std::function<void()> exited;
  std::function<void(POINT, DropData)> dropped;
  // Whether a drag started in this app is under way.
  std::function<bool()> is_own_drag;
};

// Takes drags over one window for as long as it lives.
class DropTarget
    : public Microsoft::WRL::RuntimeClass<
          Microsoft::WRL::RuntimeClassFlags<Microsoft::WRL::ClassicCom>,
          IDropTarget> {
 public:
  DropTarget(HWND window, DropEvents events);

  // False when Windows refused.
  bool Register();
  // No more events come after this.
  void Revoke();

  bool registered() const { return registered_; }
  void set_allowed(bool allowed) { allowed_ = allowed; }

  IFACEMETHODIMP DragEnter(IDataObject* data, DWORD keys, POINTL point,
                           DWORD* effect) override;
  IFACEMETHODIMP DragOver(DWORD keys, POINTL point, DWORD* effect) override;
  IFACEMETHODIMP DragLeave() override;
  IFACEMETHODIMP Drop(IDataObject* data, DWORD keys, POINTL point,
                      DWORD* effect) override;

 private:
  static LRESULT CALLBACK SubclassProc(HWND window, UINT message,
                                       WPARAM wparam, LPARAM lparam,
                                       UINT_PTR id, DWORD_PTR data);

  DWORD Effect(DWORD offered) const;
  POINT InWindow(POINTL point) const;

  HWND window_;
  DropEvents events_;
  // Draws the picture of what is dragged, which the window under the
  // pointer has to do.
  Microsoft::WRL::ComPtr<IDropTargetHelper> picture_;
  bool registered_ = false;
  bool accepting_ = false;
  // Whether a drop where the pointer is now would be taken; Dart says so as
  // the pointer moves over its targets.
  bool allowed_ = false;
};

}  // namespace ferret_drag

#endif  // FERRET_DRAG_DROP_TARGET_H_
