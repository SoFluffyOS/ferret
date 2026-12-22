#include "drop_target.h"

#include <commctrl.h>

#include <utility>

namespace ferret_drag {
namespace {

constexpr UINT_PTR kSubclassId = 0x46445247;

}  // namespace

DropTarget::DropTarget(HWND window, DropEvents events)
    : window_(window), events_(std::move(events)) {
  ::CoCreateInstance(CLSID_DragDropHelper, nullptr, CLSCTX_INPROC_SERVER,
                     IID_PPV_ARGS(&picture_));
}

bool DropTarget::Register() {
  if (FAILED(::RegisterDragDrop(window_, this))) {
    return false;
  }
  registered_ = true;
  ::SetWindowSubclass(window_, SubclassProc, kSubclassId,
                      reinterpret_cast<DWORD_PTR>(this));
  return true;
}

void DropTarget::Revoke() {
  if (!registered_) {
    return;
  }
  // Windows lets go of this object, which may be the last to hold it.
  Microsoft::WRL::ComPtr<DropTarget> self(this);
  registered_ = false;
  accepting_ = false;
  ::RemoveWindowSubclass(window_, SubclassProc, kSubclassId);
  ::RevokeDragDrop(window_);
}

// static
LRESULT CALLBACK DropTarget::SubclassProc(HWND window, UINT message,
                                          WPARAM wparam, LPARAM lparam,
                                          UINT_PTR id, DWORD_PTR data) {
  if (message == WM_DESTROY) {
    reinterpret_cast<DropTarget*>(data)->Revoke();
  }
  return ::DefSubclassProc(window, message, wparam, lparam);
}

DWORD DropTarget::Effect(DWORD offered) const {
  if (!accepting_ || !allowed_) {
    return DROPEFFECT_NONE;
  }
  if ((offered & DROPEFFECT_COPY) != 0) {
    return DROPEFFECT_COPY;
  }
  return offered & DROPEFFECT_LINK;
}

POINT DropTarget::InWindow(POINTL point) const {
  POINT local = {point.x, point.y};
  ::ScreenToClient(window_, &local);
  return local;
}

IFACEMETHODIMP DropTarget::DragEnter(IDataObject* data, DWORD keys,
                                     POINTL point, DWORD* effect) {
  DropPreview preview = PreviewDrop(data);
  accepting_ = registered_ && preview.content != DragContent::kNone;
  // A drag out of the app itself lands only where Dart says yes.
  allowed_ = !events_.is_own_drag();
  *effect = Effect(*effect);
  if (accepting_) {
    events_.entered(InWindow(point), preview);
  }
  if (picture_ != nullptr) {
    POINT screen = {point.x, point.y};
    picture_->DragEnter(window_, data, &screen, *effect);
  }
  return S_OK;
}

IFACEMETHODIMP DropTarget::DragOver(DWORD keys, POINTL point, DWORD* effect) {
  if (accepting_) {
    events_.moved(InWindow(point));
  }
  *effect = Effect(*effect);
  if (picture_ != nullptr) {
    POINT screen = {point.x, point.y};
    picture_->DragOver(&screen, *effect);
  }
  return S_OK;
}

IFACEMETHODIMP DropTarget::DragLeave() {
  if (picture_ != nullptr) {
    picture_->DragLeave();
  }
  if (std::exchange(accepting_, false)) {
    events_.exited();
  }
  return S_OK;
}

IFACEMETHODIMP DropTarget::Drop(IDataObject* data, DWORD keys, POINTL point,
                                DWORD* effect) {
  *effect = Effect(*effect);
  if (picture_ != nullptr) {
    POINT screen = {point.x, point.y};
    picture_->Drop(data, &screen, *effect);
  }
  if (!std::exchange(accepting_, false)) {
    return S_OK;
  }
  if (*effect == DROPEFFECT_NONE) {
    events_.exited();
    return S_OK;
  }

  // Reading can take a while and lets messages through, among them the
  // window closing.
  Microsoft::WRL::ComPtr<DropTarget> self(this);
  POINT local = InWindow(point);
  DropData drop = ReadDrop(data);
  if (!registered_) {
    *effect = DROPEFFECT_NONE;
    DiscardDrop(drop);
    return S_OK;
  }
  if (drop.paths.empty() && drop.text.empty()) {
    *effect = DROPEFFECT_NONE;
    events_.exited();
    return S_OK;
  }
  events_.dropped(local, std::move(drop));
  return S_OK;
}

}  // namespace ferret_drag
