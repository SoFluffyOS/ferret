// A system library opened while Ferret runs, so building needs none of its
// headers and the app starts without it.

#ifndef FERRET_MIRRORING_SYSTEM_LIBRARY_H_
#define FERRET_MIRRORING_SYSTEM_LIBRARY_H_

#include <dlfcn.h>

#include <initializer_list>
#include <string>

namespace ferret_mirroring {

class SystemLibrary {
 public:
  // The first of [names] that loads. Libraries stay loaded until Ferret
  // quits: GStreamer and FFmpeg keep threads and registries that don't
  // survive being unloaded.
  explicit SystemLibrary(std::initializer_list<const char*> names) {
    for (const char* name : names) {
      handle_ = dlopen(name, RTLD_NOW | RTLD_LOCAL);
      if (handle_ != nullptr) {
        name_ = name;
        return;
      }
    }
  }

  bool loaded() const { return handle_ != nullptr; }

  // Such as `libavcodec.so.62`.
  const std::string& name() const { return name_; }

  // Points [function] at [symbol]; false when the library hasn't it.
  template <typename Function>
  bool Find(const char* symbol, Function* function) const {
    if (handle_ == nullptr) {
      return false;
    }

    *function = reinterpret_cast<Function>(dlsym(handle_, symbol));
    return *function != nullptr;
  }

 private:
  void* handle_ = nullptr;
  std::string name_;
};

}  // namespace ferret_mirroring

#endif  // FERRET_MIRRORING_SYSTEM_LIBRARY_H_
