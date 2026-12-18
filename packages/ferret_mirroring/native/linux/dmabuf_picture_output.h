// Pictures for Flutter that stay on the GPU: dmabufs Flutter imports into
// its own GL context and draws without a copy. A decoder on the GPU hands
// over its own buffers; a picture decoded on the CPU is written into
// buffers this output allocates with GBM.

#ifndef FERRET_MIRRORING_DMABUF_PICTURE_OUTPUT_H_
#define FERRET_MIRRORING_DMABUF_PICTURE_OUTPUT_H_

#include <sys/types.h>

#include <cstdint>
#include <map>
#include <memory>
#include <mutex>
#include <utility>
#include <vector>

#include "../picture_store.h"

namespace ferret_mirroring {

// DRM_FORMAT_ARGB8888: B, G, R, A in memory.
constexpr uint32_t kDrmArgb8888 = 0x34325241;
// DRM_FORMAT_ABGR8888: R, G, B, A in memory.
constexpr uint32_t kDrmAbgr8888 = 0x34324241;
// DRM_FORMAT_MOD_LINEAR.
constexpr uint64_t kDrmModLinear = 0;

// A picture a decoder left on the GPU, for DecodedImage::gpu: a dmabuf
// with one plane in a DRM format GL samples as RGB, and the buffer it
// belongs to, which the output keeps from going back to the decoder until
// Flutter is done with it.
struct DmabufFrame {
  int fd = -1;
  uint32_t stride = 0;
  uint32_t offset = 0;
  uint32_t fourcc = kDrmArgb8888;
  uint64_t modifier = kDrmModLinear;
  void* owner = nullptr;
  void (*keep)(void* owner) = nullptr;
  void (*let_go)(void* owner) = nullptr;
};

struct DmabufPlane {
  int fd;
  uint32_t stride;
  uint32_t offset;
};

// What shows the buffers: in Ferret, a sofluffy_texture texture.
class DmabufPresenter {
 public:
  virtual ~DmabufPresenter() = default;

  // [count] buffers of one size and format, as set [generation]. The
  // presenter duplicates the descriptors. False when they can't be shown.
  virtual bool SetBuffers(uint32_t generation, uint32_t width,
                          uint32_t height, uint32_t fourcc, uint64_t modifier,
                          const DmabufPlane* planes, size_t count) = 0;

  // Shows buffer [index] of set [generation], drawn and done.
  virtual void Present(uint32_t generation, int32_t index) = 0;
};

class GbmBuffers;

class DmabufPictureOutput : public PictureOutput {
 public:
  // Buffers of its own for pictures from the CPU: one Flutter draws, one
  // waiting, one being written.
  static constexpr size_t kOwnBuffers = 3;
  // A decoder's buffers it tells apart before starting a new set, should a
  // decoder keep making new ones.
  static constexpr size_t kMaxDecoderBuffers = 16;

  // [own] allocates the buffers for pictures from the CPU; without it,
  // only pictures already on the GPU are shown.
  DmabufPictureOutput(std::unique_ptr<GbmBuffers> own,
                      DmabufPresenter* presenter);
  ~DmabufPictureOutput() override;

  DmabufPictureOutput(const DmabufPictureOutput&) = delete;
  DmabufPictureOutput& operator=(const DmabufPictureOutput&) = delete;

  // Takes a kGpu image of a DmabufFrame, or one in memory (RGBA, I420 or
  // NV12), which is written into a buffer of its own.
  bool Put(const DecodedImage& image) override;

  // Reads the newest picture back, when its buffer is linear.
  bool Snapshot(std::vector<uint8_t>* rgba, int* width, int* height) override;

  // Flutter is done with buffer [index] of set [generation]. Any thread:
  // the buffer goes back at the next Put.
  void Released(uint32_t generation, int32_t index);

 private:
  enum class Kind { kNone, kDecoder, kOwn };

  struct Known {
    // Ours: a duplicate of the decoder's descriptor, so the buffer stays
    // the same buffer, and its inode tells it apart.
    int fd;
    ino_t inode;
    DmabufPlane plane;
  };

  struct Held {
    void* owner;
    void (*let_go)(void* owner);
  };

  bool PutDecoders(const DecodedImage& image, int32_t* index);
  bool PutOwn(const DecodedImage& image, int32_t* index);
  bool StartSet(Kind kind, int width, int height, uint32_t fourcc,
                uint64_t modifier);
  bool Describe();
  void ForgetKnown();
  void LetGoOfReleased();

  std::unique_ptr<GbmBuffers> own_;
  DmabufPresenter* presenter_;

  // Put and Snapshot touch these, under mutex_.
  std::mutex mutex_;
  Kind kind_ = Kind::kNone;
  int width_ = 0;
  int height_ = 0;
  uint32_t fourcc_ = 0;
  uint64_t modifier_ = 0;
  std::vector<Known> known_;
  int32_t shown_ = -1;

  // Released runs on Flutter's raster thread: it only touches these.
  std::mutex held_mutex_;
  uint32_t generation_ = 0;
  std::map<std::pair<uint32_t, int32_t>, Held> held_;
  std::vector<Held> released_;
  bool own_free_[kOwnBuffers] = {};
};

}  // namespace ferret_mirroring

#endif  // FERRET_MIRRORING_DMABUF_PICTURE_OUTPUT_H_
