#include "main_thread.h"

#include <utility>

namespace ferret_mirroring {

namespace {

constexpr UINT kRunTask = WM_APP + 1;
constexpr wchar_t kWindowClass[] = L"FerretMirroringMainThread";

}  // namespace

void MainThread::Poster::Post(std::function<void()> task) {
  auto* queued = new std::function<void()>(std::move(task));
  std::lock_guard<std::mutex> lock(mutex_);
  if (window_ == nullptr ||
      !PostMessageW(window_, kRunTask, 0, reinterpret_cast<LPARAM>(queued))) {
    delete queued;
  }
}

MainThread::MainThread() {
  WNDCLASSW window_class = {};
  window_class.lpfnWndProc = &MainThread::WindowProc;
  window_class.hInstance = GetModuleHandleW(nullptr);
  window_class.lpszClassName = kWindowClass;
  RegisterClassW(&window_class);
  window_ = CreateWindowExW(0, kWindowClass, L"", 0, 0, 0, 0, 0, HWND_MESSAGE,
                            nullptr, window_class.hInstance, nullptr);
  std::lock_guard<std::mutex> lock(poster_->mutex_);
  poster_->window_ = window_;
}

MainThread::~MainThread() {
  // From here on, posting from any thread does nothing.
  {
    std::lock_guard<std::mutex> lock(poster_->mutex_);
    poster_->window_ = nullptr;
  }
  if (window_ == nullptr) {
    return;
  }

  // Tasks still queued are taken out and let go without running.
  MSG message;
  while (PeekMessageW(&message, window_, kRunTask, kRunTask, PM_REMOVE)) {
    delete reinterpret_cast<std::function<void()>*>(message.lParam);
  }
  DestroyWindow(window_);
}

LRESULT CALLBACK MainThread::WindowProc(HWND window, UINT message,
                                        WPARAM wparam, LPARAM lparam) {
  if (message != kRunTask) {
    return DefWindowProcW(window, message, wparam, lparam);
  }

  std::unique_ptr<std::function<void()>> task(
      reinterpret_cast<std::function<void()>*>(lparam));
  (*task)();
  return 0;
}

}  // namespace ferret_mirroring
