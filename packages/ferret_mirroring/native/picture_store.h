// Decoded pictures as RGBA, handed from the decoder to Flutter's render
// thread without either one waiting for the other.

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
// width × height × 4 bytes. False when the image makes no sense.
bool ConvertToRgba(const DecodedImage& image, uint8_t* out);

// Three RGBA buffers: the decoder fills one, the newest finished one
// waits, and the render thread reads the third. Put and Acquire can run on
// different threads at the same time.
class PictureStore {
 public:
  // The longest side a picture may have: H.264 level 6.2 tops out at
  // 8192, and a sender claiming more can't make Ferret hold gigabytes.
  static constexpr int kMaxSide = 8192;

  // Converts [image] into a free buffer and makes it the newest. False
  // for an image bigger than kMaxSide or one that makes no sense.
  bool Put(const DecodedImage& image);

  // The newest picture, for the render thread. Stays valid and unchanged
  // until the next Acquire. Null before the first picture.
  const uint8_t* Acquire(uint32_t* width, uint32_t* height);

  // A copy of the newest picture, such as for a screenshot. False before
  // the first one.
  bool Snapshot(std::vector<uint8_t>* rgba, int* width, int* height);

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
