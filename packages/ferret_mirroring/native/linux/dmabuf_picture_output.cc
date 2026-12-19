#include "dmabuf_picture_output.h"

#include <fcntl.h>
#include <linux/dma-buf.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>

#include <algorithm>
#include <cstring>

#include "gbm_buffers.h"

namespace ferret_mirroring {

DmabufPictureOutput::DmabufPictureOutput(std::unique_ptr<GbmBuffers> own,
                                         DmabufPresenter* presenter)
    : own_(std::move(own)), presenter_(presenter) {}

DmabufPictureOutput::~DmabufPictureOutput() {
  LetGoOfReleased();
  for (auto& [key, held] : held_) {
    if (held.owner != nullptr) {
      held.let_go(held.owner);
    }
  }
  ForgetKnown();
}

bool DmabufPictureOutput::Put(const DecodedImage& image) {
  if (image.width <= 0 || image.height <= 0 ||
      image.width > PictureStore::kMaxSide ||
      image.height > PictureStore::kMaxSide) {
    return false;
  }

  std::lock_guard<std::mutex> lock(mutex_);
  LetGoOfReleased();
  int32_t index = -1;
  const bool taken = image.layout == PixelLayout::kGpu
                         ? PutDecoders(image, &index)
                         : PutOwn(image, &index);
  if (!taken) {
    return false;
  }

  uint32_t generation = 0;
  {
    std::lock_guard<std::mutex> held_lock(held_mutex_);
    generation = generation_;
  }
  shown_ = index;
  presenter_->Present(generation, index);
  return true;
}

// The decoder's own buffer, told apart from the others by its inode: one
// seen for the first time joins the set, which is described again.
bool DmabufPictureOutput::PutDecoders(const DecodedImage& image,
                                      int32_t* index) {
  const auto* frame = static_cast<const DmabufFrame*>(image.gpu);
  if (frame == nullptr || frame->fd < 0 || frame->keep == nullptr ||
      frame->let_go == nullptr) {
    return false;
  }

  const bool same = kind_ == Kind::kDecoder && image.width == width_ &&
                    image.height == height_ && frame->fourcc == fourcc_ &&
                    frame->modifier == modifier_;
  if (!same && !StartSet(Kind::kDecoder, image.width, image.height,
                         frame->fourcc, frame->modifier)) {
    return false;
  }

  struct stat file = {};
  if (fstat(frame->fd, &file) != 0) {
    return false;
  }

  auto found = std::find_if(known_.begin(), known_.end(),
                            [&file](const Known& known) {
                              return known.inode == file.st_ino;
                            });
  if (found == known_.end()) {
    if (known_.size() >= kMaxDecoderBuffers) {
      ForgetKnown();
    }

    const int copy = fcntl(frame->fd, F_DUPFD_CLOEXEC, 0);
    if (copy < 0) {
      return false;
    }
    known_.push_back({copy, file.st_ino, {copy, frame->stride, frame->offset}});
    if (!Describe()) {
      return false;
    }
    found = known_.end() - 1;
  }

  *index = static_cast<int32_t>(found - known_.begin());
  frame->keep(frame->owner);
  std::lock_guard<std::mutex> held_lock(held_mutex_);
  const auto key = std::make_pair(generation_, *index);
  const auto before = held_.find(key);
  if (before != held_.end()) {
    released_.push_back(before->second);
  }
  held_[key] = {frame->owner, frame->let_go};
  return true;
}

// A picture in memory, written into a free buffer of the output's own.
bool DmabufPictureOutput::PutOwn(const DecodedImage& image, int32_t* index) {
  if (!own_) {
    return false;
  }

  const bool same = kind_ == Kind::kOwn && image.width == width_ &&
                    image.height == height_;
  if (!same && !StartSet(Kind::kOwn, image.width, image.height, kDrmAbgr8888,
                         kDrmModLinear)) {
    return false;
  }

  {
    std::lock_guard<std::mutex> held_lock(held_mutex_);
    for (size_t each = 0; each < kOwnBuffers; each++) {
      if (own_free_[each]) {
        own_free_[each] = false;
        *index = static_cast<int32_t>(each);
        break;
      }
    }
  }
  if (*index < 0) {
    return false;
  }

  uint32_t stride = 0;
  uint8_t* pixels = own_->Begin(*index, true, &stride);
  bool written = pixels != nullptr;
  const size_t row_bytes = static_cast<size_t>(image.width) * 4;
  if (written && stride == row_bytes) {
    written = ConvertToRgba(image, pixels);
  }
  if (written && stride != row_bytes) {
    std::vector<uint8_t> rgba(row_bytes * image.height);
    written = ConvertToRgba(image, rgba.data());
    for (int y = 0; written && y < image.height; y++) {
      std::memcpy(pixels + static_cast<size_t>(y) * stride,
                  rgba.data() + y * row_bytes, row_bytes);
    }
  }
  if (pixels != nullptr) {
    own_->End(*index);
  }

  std::lock_guard<std::mutex> held_lock(held_mutex_);
  if (!written) {
    own_free_[*index] = true;
    return false;
  }
  held_[std::make_pair(generation_, *index)] = {nullptr, nullptr};
  return true;
}

// A new set for pictures of this kind and size. A decoder's set is
// described once its first buffer comes; the output's own at once.
bool DmabufPictureOutput::StartSet(Kind kind, int width, int height,
                                   uint32_t fourcc, uint64_t modifier) {
  ForgetKnown();
  kind_ = Kind::kNone;
  shown_ = -1;
  if (kind == Kind::kOwn && !own_->Make(width, height, kOwnBuffers)) {
    return false;
  }

  kind_ = kind;
  width_ = width;
  height_ = height;
  fourcc_ = fourcc;
  modifier_ = modifier;
  if (kind == Kind::kOwn) {
    for (size_t index = 0; index < kOwnBuffers; index++) {
      const DmabufPlane plane = own_->plane(index);
      known_.push_back({-1, 0, plane});
    }
    return Describe();
  }
  return true;
}

bool DmabufPictureOutput::Describe() {
  std::vector<DmabufPlane> planes;
  for (const Known& known : known_) {
    planes.push_back(known.plane);
  }

  uint32_t generation = 0;
  {
    std::lock_guard<std::mutex> held_lock(held_mutex_);
    generation = ++generation_;
    std::fill(std::begin(own_free_), std::end(own_free_), kind_ == Kind::kOwn);
  }
  if (presenter_->SetBuffers(generation, static_cast<uint32_t>(width_),
                             static_cast<uint32_t>(height_), fourcc_,
                             modifier_, planes.data(), planes.size())) {
    return true;
  }

  ForgetKnown();
  kind_ = Kind::kNone;
  return false;
}

bool DmabufPictureOutput::Snapshot(std::vector<uint8_t>* rgba, int* width,
                                   int* height) {
  std::lock_guard<std::mutex> lock(mutex_);
  if (shown_ < 0 || static_cast<size_t>(shown_) >= known_.size()) {
    return false;
  }

  const size_t row_bytes = static_cast<size_t>(width_) * 4;
  rgba->resize(row_bytes * height_);
  if (kind_ == Kind::kOwn) {
    uint32_t stride = 0;
    const uint8_t* pixels = own_->Begin(shown_, false, &stride);
    if (pixels == nullptr) {
      return false;
    }
    for (int y = 0; y < height_; y++) {
      std::memcpy(rgba->data() + y * row_bytes,
                  pixels + static_cast<size_t>(y) * stride, row_bytes);
    }
    own_->End(shown_);
    *width = width_;
    *height = height_;
    return true;
  }

  // A decoder's buffer reads back as it is only when it is linear.
  if (modifier_ != kDrmModLinear || fourcc_ != kDrmArgb8888) {
    return false;
  }

  const DmabufPlane& plane = known_[shown_].plane;
  const size_t length =
      plane.offset + static_cast<size_t>(plane.stride) * height_;
  void* mapped = mmap(nullptr, length, PROT_READ, MAP_SHARED, plane.fd, 0);
  if (mapped == MAP_FAILED) {
    return false;
  }

  dma_buf_sync sync = {DMA_BUF_SYNC_START | DMA_BUF_SYNC_READ};
  ioctl(plane.fd, DMA_BUF_IOCTL_SYNC, &sync);
  const uint8_t* pixels = static_cast<const uint8_t*>(mapped) + plane.offset;
  for (int y = 0; y < height_; y++) {
    const uint8_t* from = pixels + static_cast<size_t>(y) * plane.stride;
    uint8_t* to = rgba->data() + y * row_bytes;
    for (size_t x = 0; x < row_bytes; x += 4) {
      to[x] = from[x + 2];
      to[x + 1] = from[x + 1];
      to[x + 2] = from[x];
      to[x + 3] = 255;
    }
  }
  sync.flags = DMA_BUF_SYNC_END | DMA_BUF_SYNC_READ;
  ioctl(plane.fd, DMA_BUF_IOCTL_SYNC, &sync);
  munmap(mapped, length);
  *width = width_;
  *height = height_;
  return true;
}

void DmabufPictureOutput::Released(uint32_t generation, int32_t index) {
  std::lock_guard<std::mutex> lock(held_mutex_);
  const auto found = held_.find(std::make_pair(generation, index));
  if (found == held_.end()) {
    return;
  }

  if (found->second.owner != nullptr) {
    released_.push_back(found->second);
  }
  held_.erase(found);
  if (generation == generation_ && index >= 0 &&
      index < static_cast<int32_t>(kOwnBuffers)) {
    own_free_[index] = true;
  }
}

void DmabufPictureOutput::ForgetKnown() {
  for (const Known& known : known_) {
    if (known.fd >= 0) {
      close(known.fd);
    }
  }
  known_.clear();
}

// Gives the decoder back the buffers Flutter is done with. Not inside
// Released: that runs on Flutter's raster thread, which must not wait on
// the decoder's pool.
void DmabufPictureOutput::LetGoOfReleased() {
  std::vector<Held> released;
  {
    std::lock_guard<std::mutex> lock(held_mutex_);
    released.swap(released_);
  }
  for (const Held& held : released) {
    held.let_go(held.owner);
  }
}

}  // namespace ferret_mirroring
