#ifndef FLUTTER_PLUGIN_FERRET_MIRRORING_MAIN_THREAD_H_
#define FLUTTER_PLUGIN_FERRET_MIRRORING_MAIN_THREAD_H_

#include <windows.h>

#include <deque>
#include <functional>
#include <memory>
#include <mutex>
#include <utility>

namespace ferret_mirroring {

// Runs work on the thread that made it, Flutter's platform thread, from
// any other: platform channel replies and Flutter API calls must come
// from there. Tasks wait in a queue of this process's own; a hidden
// message-only window only gets a wake-up, which carries nothing, so a
// message from anyone else can at most make it look at its own queue.
class MainThread {
 public:
  // What other threads keep to post with. It may outlive the MainThread
  // and be let go on any thread: posting then does nothing.
  class Poster {
   public:
    // Queues [task]. A task is never lost while the MainThread lives:
    // when Windows refuses the wake-up, it stays queued and the next post
    // asks again. Dropped only when the MainThread is gone.
    void Post(std::function<void()> task);

   private:
    friend class MainThread;

    // Every task queued so far, for the platform thread to run.
    std::deque<std::function<void()>> Take();

    std::mutex mutex_;
    HWND window_ = nullptr;
    std::deque<std::function<void()>> tasks_;

    // A wake-up is on its way, so another isn't needed.
    bool woken_ = false;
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
