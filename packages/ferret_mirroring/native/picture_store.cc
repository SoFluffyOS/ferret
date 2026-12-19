#include "picture_store.h"

#include <algorithm>
#include <cstring>

namespace ferret_mirroring {

ColorMatrix MatrixFor(const DecodedImage& image) {
  if (image.matrix != ColorMatrix::kUnknown) {
    return image.matrix;
  }

  const int long_side = std::max(image.width, image.height);
  return long_side >= 1280 ? ColorMatrix::kBt709 : ColorMatrix::kBt601;
}

namespace {

// YUV to RGB in 2.14 fixed point.
struct Coefficients {
  int y_offset;
  int y;
  int r_v;
  int g_u;
  int g_v;
  int b_u;
};

constexpr Coefficients kBt601Limited = {16, 19077, 26149, -6419, -13320, 33050};
constexpr Coefficients kBt709Limited = {16, 19077, 29372, -3494, -8731, 34610};
constexpr Coefficients kBt601Full = {0, 16384, 22970, -5638, -11700, 29032};
constexpr Coefficients kBt709Full = {0, 16384, 25802, -3069, -7670, 30402};

const Coefficients& CoefficientsFor(const DecodedImage& image) {
  if (MatrixFor(image) == ColorMatrix::kBt709) {
    return image.full_range ? kBt709Full : kBt709Limited;
  }

  return image.full_range ? kBt601Full : kBt601Limited;
}

inline uint8_t Clamp(int value) {
  return static_cast<uint8_t>(std::clamp(value >> 14, 0, 255));
}

void ConvertRow(const Coefficients& k, const uint8_t* y_row,
                const uint8_t* u_row, const uint8_t* v_row, int chroma_step,
                int width, uint8_t* out) {
  for (int x = 0; x < width; x++) {
    const int chroma = (x >> 1) * chroma_step;
    const int luma = (y_row[x] - k.y_offset) * k.y + 8192;
    const int u = u_row[chroma] - 128;
    const int v = v_row[chroma] - 128;
    out[0] = Clamp(luma + k.r_v * v);
    out[1] = Clamp(luma + k.g_u * u + k.g_v * v);
    out[2] = Clamp(luma + k.b_u * u);
    out[3] = 255;
    out += 4;
  }
}

}  // namespace

bool ConvertToRgba(const DecodedImage& image, uint8_t* out) {
  if (image.width <= 0 || image.height <= 0 || image.planes[0] == nullptr) {
    return false;
  }

  const size_t row_bytes = static_cast<size_t>(image.width) * 4;
  if (image.layout == PixelLayout::kRgba) {
    for (int y = 0; y < image.height; y++) {
      std::memcpy(out + y * row_bytes,
                  image.planes[0] + static_cast<size_t>(y) * image.strides[0],
                  row_bytes);
    }
    return true;
  }

  const Coefficients& k = CoefficientsFor(image);
  for (int y = 0; y < image.height; y++) {
    const uint8_t* y_row =
        image.planes[0] + static_cast<size_t>(y) * image.strides[0];
    uint8_t* out_row = out + y * row_bytes;
    if (image.layout == PixelLayout::kNv12) {
      if (image.planes[1] == nullptr) {
        return false;
      }

      const uint8_t* uv_row =
          image.planes[1] + static_cast<size_t>(y / 2) * image.strides[1];
      ConvertRow(k, y_row, uv_row, uv_row + 1, 2, image.width, out_row);
      continue;
    }

    if (image.planes[1] == nullptr || image.planes[2] == nullptr) {
      return false;
    }

    const uint8_t* u_row =
        image.planes[1] + static_cast<size_t>(y / 2) * image.strides[1];
    const uint8_t* v_row =
        image.planes[2] + static_cast<size_t>(y / 2) * image.strides[2];
    ConvertRow(k, y_row, u_row, v_row, 1, image.width, out_row);
  }

  return true;
}

bool PictureStore::Put(const DecodedImage& image) {
  if (image.width <= 0 || image.height <= 0 || image.width > kMaxSide ||
      image.height > kMaxSide) {
    return false;
  }

  std::lock_guard<std::mutex> write_lock(write_mutex_);
  Buffer& buffer = buffers_[writing_];
  buffer.pixels.resize(static_cast<size_t>(image.width) * image.height * 4);
  if (!ConvertToRgba(image, buffer.pixels.data())) {
    return false;
  }

  buffer.width = image.width;
  buffer.height = image.height;
  std::lock_guard<std::mutex> swap_lock(swap_mutex_);
  std::swap(writing_, ready_);
  fresh_ = true;
  any_ = true;
  return true;
}

const uint8_t* PictureStore::Acquire(uint32_t* width, uint32_t* height) {
  std::lock_guard<std::mutex> swap_lock(swap_mutex_);
  if (fresh_) {
    std::swap(reading_, ready_);
    fresh_ = false;
  }

  const Buffer& buffer = buffers_[reading_];
  if (!any_ || buffer.pixels.empty()) {
    return nullptr;
  }

  *width = static_cast<uint32_t>(buffer.width);
  *height = static_cast<uint32_t>(buffer.height);
  return buffer.pixels.data();
}

bool PictureStore::Snapshot(std::vector<uint8_t>* rgba, int* width,
                            int* height) {
  std::lock_guard<std::mutex> swap_lock(swap_mutex_);
  if (!any_) {
    return false;
  }

  const Buffer& buffer = fresh_ ? buffers_[ready_] : buffers_[reading_];
  *rgba = buffer.pixels;
  *width = buffer.width;
  *height = buffer.height;
  return !rgba->empty();
}

// The render thread may still be uploading the buffer it read last, so
// the memory stays; only what is offered changes.
void PictureStore::Clear() {
  std::lock_guard<std::mutex> write_lock(write_mutex_);
  std::lock_guard<std::mutex> swap_lock(swap_mutex_);
  fresh_ = false;
  any_ = false;
}

}  // namespace ferret_mirroring
