#include "main_thread.h"

#include <utility>

namespace ferret_mirroring {

namespace {

constexpr UINT kWake = WM_APP + 1;
constexpr wchar_t kWindowClass[] = L"FerretMirroringMainThread";

}  // namespace

void MainThread::Poster::Post(std::function<void()> task) {
  std::lock_guard<std::mutex> lock(mutex_);
  if (window_ == nullptr) {
    return;
  }

  tasks_.push_back(std::move(task));
  if (!woken_) {
    woken_ = PostMessageW(window_, kWake, 0, 0) != FALSE;
  }
}

std::deque<std::function<void()>> MainThread::Poster::Take() {
  std::lock_guard<std::mutex> lock(mutex_);
  woken_ = false;
  std::deque<std::function<void()>> taken;
  taken.swap(tasks_);
  return taken;
}

MainThread::MainThread() {
  WNDCLASSW window_class = {};
  window_class.lpfnWndProc = &MainThread::WindowProc;
  window_class.hInstance = GetModuleHandleW(nullptr);
  window_class.lpszClassName = kWindowClass;
  RegisterClassW(&window_class);
  window_ = CreateWindowExW(0, kWindowClass, L"", 0, 0, 0, 0, 0, HWND_MESSAGE,
                            nullptr, window_class.hInstance, nullptr);
  if (window_ == nullptr) {
    return;
  }

  SetWindowLongPtrW(window_, GWLP_USERDATA,
                    reinterpret_cast<LONG_PTR>(poster_.get()));
  std::lock_guard<std::mutex> lock(poster_->mutex_);
  poster_->window_ = window_;
}

MainThread::~MainThread() {
  // From here on, posting from any thread does nothing, and what is still
  // queued is let go without running.
  std::deque<std::function<void()>> dropped;
  {
    std::lock_guard<std::mutex> lock(poster_->mutex_);
    poster_->window_ = nullptr;
    poster_->woken_ = false;
    dropped.swap(poster_->tasks_);
  }
  if (window_ == nullptr) {
    return;
  }

  SetWindowLongPtrW(window_, GWLP_USERDATA, 0);
  DestroyWindow(window_);
}

LRESULT CALLBACK MainThread::WindowProc(HWND window, UINT message,
                                        WPARAM wparam, LPARAM lparam) {
  if (message != kWake) {
    return DefWindowProcW(window, message, wparam, lparam);
  }

  // The message itself is never trusted: it only says to look at the
  // queue, which only this process fills.
  auto* poster =
      reinterpret_cast<Poster*>(GetWindowLongPtrW(window, GWLP_USERDATA));
  if (poster == nullptr) {
    return 0;
  }

  for (auto& task : poster->Take()) {
    task();
  }
  return 0;
}

}  // namespace ferret_mirroring
