// A system library's functions, found once they are there.

#ifndef FERRET_MIRRORING_RETRYING_LOADER_H_
#define FERRET_MIRRORING_RETRYING_LOADER_H_

#include <functional>
#include <mutex>
#include <utility>

namespace ferret_mirroring {

// Loads [Library] the first time it works and keeps it. A failure isn't
// kept: after someone installs what was missing, the next Get finds it,
// with no restart of Ferret.
template <typename Library>
class RetryingLoader {
 public:
  // [load] fills a Library and says whether everything was found.
  explicit RetryingLoader(std::function<bool(Library&)> load)
      : load_(std::move(load)) {}

  // The library, or null while it can't be loaded. Safe from any thread.
  const Library* Get() {
    std::lock_guard<std::mutex> lock(mutex_);
    if (!ready_) {
      Library fresh{};
      ready_ = load_(fresh);
      if (ready_) {
        library_ = std::move(fresh);
      }
    }

    if (!ready_) {
      return nullptr;
    }
    return &library_;
  }

 private:
  std::function<bool(Library&)> load_;
  std::mutex mutex_;
  Library library_{};
  bool ready_ = false;
};

}  // namespace ferret_mirroring

#endif  // FERRET_MIRRORING_RETRYING_LOADER_H_
