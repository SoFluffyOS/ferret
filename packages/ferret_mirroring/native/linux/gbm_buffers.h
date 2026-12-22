// Linear RGBA buffers on the GPU, allocated with the system's GBM and
// shared as dmabufs, which the CPU writes pictures into.

#ifndef FERRET_MIRRORING_GBM_BUFFERS_H_
#define FERRET_MIRRORING_GBM_BUFFERS_H_

#include <cstddef>
#include <cstdint>
#include <memory>
#include <vector>

#include "dmabuf_picture_output.h"

namespace ferret_mirroring {

class GbmBuffers {
 public:
  // On the first render node GBM opens, or null where there is no libgbm
  // or no render node this user may open.
  static std::unique_ptr<GbmBuffers> Open();

  ~GbmBuffers();

  GbmBuffers(const GbmBuffers&) = delete;
  GbmBuffers& operator=(const GbmBuffers&) = delete;

  // Replaces every buffer with [count] linear kDrmAbgr8888 ones of this
  // size. False when GBM refused one; then there are none.
  bool Make(int width, int height, size_t count);

  // Buffer [index]'s dmabuf, which this keeps open.
  DmabufPlane plane(size_t index) const;

  // Buffer [index]'s pixels, rows [*stride] bytes apart, until End.
  uint8_t* Begin(size_t index, bool write, uint32_t* stride);
  void End(size_t index);

  // GBM's functions, found once.
  struct Gbm;

 private:
  struct Buffer {
    void* bo = nullptr;
    int fd = -1;
    uint32_t stride = 0;
    uint32_t offset = 0;
    void* mapping = nullptr;
  };

  GbmBuffers(const Gbm& gbm, int device_fd, void* device);
  void Free();

  const Gbm& gbm_;
  int device_fd_;
  void* device_;
  int width_ = 0;
  int height_ = 0;
  std::vector<Buffer> buffers_;
};

}  // namespace ferret_mirroring

#endif  // FERRET_MIRRORING_GBM_BUFFERS_H_
