#ifndef FLUTTER_PLUGIN_FERRET_MIRRORING_MAIN_THREAD_H_
#define FLUTTER_PLUGIN_FERRET_MIRRORING_MAIN_THREAD_H_

#include <windows.h>

#include <functional>
#include <memory>
#include <mutex>
#include <utility>

namespace ferret_mirroring {

// Runs work on the thread that made it, Flutter's platform thread, from
// any other: platform channel replies and Flutter API calls must come
// from there. A hidden message-only window carries each task.
class MainThread {
 public:
  // What other threads keep to post with. It may outlive the MainThread
  // and be let go on any thread: posting then does nothing.
  class Poster {
   public:
    // Queues [task]. Dropped when the MainThread is gone before it runs.
    void Post(std::function<void()> task);

   private:
    friend class MainThread;

    std::mutex mutex_;
    HWND window_ = nullptr;
  };

  // Made and destroyed on the platform thread.
  MainThread();
  ~MainThread();

  MainThread(const MainThread&) = delete;
  MainThread& operator=(const MainThread&) = delete;

  std::shared_ptr<Poster> poster() const { return poster_; }

  void Post(std::function<void()> task) { poster_->Post(std::move(task)); }

 private:
  static LRESULT CALLBACK WindowProc(HWND window, UINT message, WPARAM wparam,
                                     LPARAM lparam);

  std::shared_ptr<Poster> poster_ = std::make_shared<Poster>();
  HWND window_ = nullptr;
};

}  // namespace ferret_mirroring

#endif  // FLUTTER_PLUGIN_FERRET_MIRRORING_MAIN_THREAD_H_
