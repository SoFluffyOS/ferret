#include "gbm_buffers.h"

#include <fcntl.h>
#include <unistd.h>

#include <cstdio>
#include <string>

#include "../retrying_loader.h"
#include "system_library.h"

namespace ferret_mirroring {

namespace {

constexpr uint32_t kUseRendering = 1 << 2;
constexpr uint32_t kUseLinear = 1 << 4;
constexpr uint32_t kTransferRead = 1 << 0;
constexpr uint32_t kTransferWrite = 1 << 1;

}  // namespace

struct GbmBuffers::Gbm {
  void* (*create_device)(int);
  void (*device_destroy)(void*);
  void* (*bo_create)(void*, uint32_t, uint32_t, uint32_t, uint32_t);
  void (*bo_destroy)(void*);
  int (*bo_get_fd)(void*);
  uint32_t (*bo_get_stride)(void*);
  void* (*bo_map)(void*, uint32_t, uint32_t, uint32_t, uint32_t, uint32_t,
                  uint32_t*, void**);
  void (*bo_unmap)(void*, void*);
};

namespace {

bool LoadGbmInto(GbmBuffers::Gbm& gbm);

}  // namespace

std::unique_ptr<GbmBuffers> GbmBuffers::Open() {
  static RetryingLoader<Gbm> loader(LoadGbmInto);
  const Gbm* gbm = loader.Get();
  if (gbm == nullptr) {
    return nullptr;
  }

  for (int node = 128; node < 136; node++) {
    const std::string path = "/dev/dri/renderD" + std::to_string(node);
    const int fd = open(path.c_str(), O_RDWR | O_CLOEXEC);
    if (fd < 0) {
      continue;
    }

    void* device = gbm->create_device(fd);
    if (device == nullptr) {
      close(fd);
      continue;
    }

    // Some render nodes open and allocate nothing, such as a virtual
    // machine's vgem: only one that makes a buffer counts.
    auto buffers =
        std::unique_ptr<GbmBuffers>(new GbmBuffers(*gbm, fd, device));
    if (buffers->Make(64, 64, 1)) {
      buffers->Free();
      return buffers;
    }
  }
  return nullptr;
}

GbmBuffers::GbmBuffers(const Gbm& gbm, int device_fd, void* device)
    : gbm_(gbm), device_fd_(device_fd), device_(device) {}

GbmBuffers::~GbmBuffers() {
  Free();
  gbm_.device_destroy(device_);
  close(device_fd_);
}

bool GbmBuffers::Make(int width, int height, size_t count) {
  Free();
  for (size_t index = 0; index < count; index++) {
    Buffer buffer;
    buffer.bo = gbm_.bo_create(device_, static_cast<uint32_t>(width),
                               static_cast<uint32_t>(height), kDrmAbgr8888,
                               kUseRendering | kUseLinear);
    if (buffer.bo == nullptr) {
      Free();
      return false;
    }

    buffer.fd = gbm_.bo_get_fd(buffer.bo);
    buffer.stride = gbm_.bo_get_stride(buffer.bo);
    buffers_.push_back(buffer);
    if (buffer.fd < 0) {
      Free();
      return false;
    }
  }
  width_ = width;
  height_ = height;
  return true;
}

DmabufPlane GbmBuffers::plane(size_t index) const {
  const Buffer& buffer = buffers_[index];
  return {buffer.fd, buffer.stride, buffer.offset};
}

uint8_t* GbmBuffers::Begin(size_t index, bool write, uint32_t* stride) {
  Buffer& buffer = buffers_[index];
  void* pixels = gbm_.bo_map(
      buffer.bo, 0, 0, static_cast<uint32_t>(width_),
      static_cast<uint32_t>(height_), write ? kTransferWrite : kTransferRead,
      stride, &buffer.mapping);
  if (pixels == nullptr) {
    buffer.mapping = nullptr;
  }
  return static_cast<uint8_t*>(pixels);
}

void GbmBuffers::End(size_t index) {
  Buffer& buffer = buffers_[index];
  if (buffer.mapping != nullptr) {
    gbm_.bo_unmap(buffer.bo, buffer.mapping);
    buffer.mapping = nullptr;
  }
}

void GbmBuffers::Free() {
  for (Buffer& buffer : buffers_) {
    if (buffer.fd >= 0) {
      close(buffer.fd);
    }
    if (buffer.bo != nullptr) {
      gbm_.bo_destroy(buffer.bo);
    }
  }
  buffers_.clear();
  width_ = 0;
  height_ = 0;
}

namespace {

bool LoadGbmInto(GbmBuffers::Gbm& gbm) {
  static SystemLibrary library({"libgbm.so.1"});
  return library.Find("gbm_create_device", &gbm.create_device) &&
         library.Find("gbm_device_destroy", &gbm.device_destroy) &&
         library.Find("gbm_bo_create", &gbm.bo_create) &&
         library.Find("gbm_bo_destroy", &gbm.bo_destroy) &&
         library.Find("gbm_bo_get_fd", &gbm.bo_get_fd) &&
         library.Find("gbm_bo_get_stride", &gbm.bo_get_stride) &&
         library.Find("gbm_bo_map", &gbm.bo_map) &&
         library.Find("gbm_bo_unmap", &gbm.bo_unmap);
}

}  // namespace

}  // namespace ferret_mirroring
