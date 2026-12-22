// Decoded pictures as RGBA in memory, handed from the decoder to Flutter's
// render thread without either one waiting for the other: the way pictures
// reach Flutter where the GPU can't take them.

#ifndef FERRET_MIRRORING_PICTURE_STORE_H_
#define FERRET_MIRRORING_PICTURE_STORE_H_

#include <cstdint>
#include <mutex>
#include <vector>

namespace ferret_mirroring {

enum class PixelLayout {
  // Three planes: Y, then U and V at half the width and height.
  kI420,
  // Two planes: Y, then U and V interleaved at half the width and height.
  kNv12,
  // One plane, 4 bytes a pixel, already as Flutter wants it.
  kRgba,
  // Still on the GPU, as [DecodedImage::gpu] says: only the platform's own
  // output reads it.
  kGpu,
};

// How a decoder's YUV maps to RGB. H.264 says it in the SPS's VUI when the
// encoder bothered to; when it didn't, a picture 1280 or more on its long
// side is BT.709, a smaller one BT.601.
enum class ColorMatrix { kUnknown, kBt601, kBt709 };

// One picture as a decoder hands it over. Nothing is owned: it is only
// valid during the call it comes with.
struct DecodedImage {
  PixelLayout layout = PixelLayout::kI420;
  const uint8_t* planes[3] = {nullptr, nullptr, nullptr};
  int strides[3] = {0, 0, 0};

  // For kGpu: the platform's description of the picture, such as a
  // D3dFrame on Windows.
  const void* gpu = nullptr;
  // The part that is the picture, without the decoder's padding.
  int width = 0;
  int height = 0;
  int64_t pts_us = 0;
  ColorMatrix matrix = ColorMatrix::kUnknown;
  bool full_range = false;

  // Frames the decoder still holds after this one. A picture with more
  // behind it may be skipped rather than shown.
  int backlog = 0;
};

// Converts [image] to tightly packed RGBA in [out], which must hold
// width × height × 4 bytes. False when the image makes no sense, or is
// still on the GPU.
bool ConvertToRgba(const DecodedImage& image, uint8_t* out);

// The matrix to read [image]'s colours with: its own, or when it doesn't
// say, BT.709 for a picture 1280 or more on its long side, else BT.601.
ColorMatrix MatrixFor(const DecodedImage& image);

// Where a decoding session puts its pictures for Flutter to show.
class PictureOutput {
 public:
  virtual ~PictureOutput() = default;

  // Makes [image] the newest picture. False when it is dropped: too big,
  // nonsense, or a kind this output can't show.
  virtual bool Put(const DecodedImage& image) = 0;

  // A copy of the newest picture as tightly packed RGBA, such as for a
  // screenshot. False before the first one.
  virtual bool Snapshot(std::vector<uint8_t>* rgba, int* width,
                        int* height) = 0;
};

// Three RGBA buffers: the decoder fills one, the newest finished one
// waits, and the render thread reads the third. Put and Acquire can run on
// different threads at the same time.
class PictureStore : public PictureOutput {
 public:
  // The longest side a picture may have: H.264 level 6.2 tops out at
  // 8192, and a sender claiming more can't make Ferret hold gigabytes.
  static constexpr int kMaxSide = 8192;

  // Converts [image] into a free buffer and makes it the newest. False
  // for an image bigger than kMaxSide or one that makes no sense.
  bool Put(const DecodedImage& image) override;

  // The newest picture, for the render thread. Stays valid and unchanged
  // until the next Acquire. Null before the first picture.
  const uint8_t* Acquire(uint32_t* width, uint32_t* height);

  // A copy of the newest picture, such as for a screenshot. False before
  // the first one.
  bool Snapshot(std::vector<uint8_t>* rgba, int* width,
                int* height) override;

  // Forgets every picture.
  void Clear();

 private:
  struct Buffer {
    std::vector<uint8_t> pixels;
    int width = 0;
    int height = 0;
  };

  std::mutex write_mutex_;
  std::mutex swap_mutex_;
  Buffer buffers_[3];
  int writing_ = 0;
  int ready_ = 1;
  int reading_ = 2;
  bool fresh_ = false;
  bool any_ = false;
};

}  // namespace ferret_mirroring

#endif  // FERRET_MIRRORING_PICTURE_STORE_H_
