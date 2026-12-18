#include "d3d_picture_output.h"

#include <d3d11_1.h>

#include <algorithm>
#include <chrono>
#include <cstring>
#include <thread>

namespace ferret_mirroring {

namespace {

using Microsoft::WRL::ComPtr;

// Longer than any conversion takes: past it, the picture is shown anyway.
constexpr std::chrono::milliseconds kFinishTimeout{100};

D3D11_TEXTURE2D_DESC TextureOf(int width, int height, DXGI_FORMAT format) {
  D3D11_TEXTURE2D_DESC description = {};
  description.Width = static_cast<UINT>(width);
  description.Height = static_cast<UINT>(height);
  description.MipLevels = 1;
  description.ArraySize = 1;
  description.Format = format;
  description.SampleDesc.Count = 1;
  description.Usage = D3D11_USAGE_DEFAULT;
  return description;
}

}  // namespace

D3dPictureOutput::D3dPictureOutput(std::shared_ptr<D3dDevice> device,
                                   D3dPresenter* presenter)
    : device_(std::move(device)), presenter_(presenter) {}

D3dPictureOutput::~D3dPictureOutput() = default;

bool D3dPictureOutput::Put(const DecodedImage& image) {
  if (image.width <= 0 || image.height <= 0 ||
      image.width > PictureStore::kMaxSide ||
      image.height > PictureStore::kMaxSide) {
    return false;
  }

  std::lock_guard<std::mutex> lock(device_->lock());
  Source source = {};
  switch (image.layout) {
    case PixelLayout::kGpu: {
      const auto* frame = static_cast<const D3dFrame*>(image.gpu);
      if (frame == nullptr || frame->texture == nullptr) {
        return false;
      }
      source = {frame->texture, frame->subresource, frame->visible};
      break;
    }
    case PixelLayout::kNv12:
      if (!Upload(image, &source)) {
        return false;
      }
      break;
    default:
      return false;
  }

  if ((image.width != width_ || image.height != height_) &&
      !MakeSet(image.width, image.height)) {
    return false;
  }

  D3D11_TEXTURE2D_DESC input = {};
  source.texture->GetDesc(&input);
  const bool same_input = input.Width == processor_input_.Width &&
                          input.Height == processor_input_.Height &&
                          input.Format == processor_input_.Format;
  const bool same_output =
      width_ == processor_width_ && height_ == processor_height_;
  if ((!processor_ || !same_input || !same_output) &&
      !MakeProcessor(input, width_, height_)) {
    return false;
  }

  const int32_t index = TakeFree();
  if (index < 0) {
    return false;
  }

  uint32_t generation = 0;
  if (!Convert(source, index, image)) {
    std::lock_guard<std::mutex> free_lock(free_mutex_);
    free_[index] = true;
    return false;
  }
  Finish();

  {
    std::lock_guard<std::mutex> free_lock(free_mutex_);
    generation = generation_;
  }
  shown_ = index;
  presenter_->Present(generation, index);
  return true;
}

bool D3dPictureOutput::Snapshot(std::vector<uint8_t>* rgba, int* width,
                                int* height) {
  std::lock_guard<std::mutex> lock(device_->lock());
  if (shown_ < 0) {
    return false;
  }

  D3D11_TEXTURE2D_DESC wanted =
      TextureOf(width_, height_, DXGI_FORMAT_B8G8R8A8_UNORM);
  wanted.Usage = D3D11_USAGE_STAGING;
  wanted.CPUAccessFlags = D3D11_CPU_ACCESS_READ;
  D3D11_TEXTURE2D_DESC have = {};
  if (snapshot_) {
    snapshot_->GetDesc(&have);
  }
  if ((!snapshot_ || have.Width != wanted.Width ||
       have.Height != wanted.Height) &&
      FAILED(device_->device()->CreateTexture2D(&wanted, nullptr,
                                                 snapshot_.ReleaseAndGetAddressOf()))) {
    return false;
  }

  ID3D11DeviceContext* context = device_->context();
  context->CopyResource(snapshot_.Get(), buffers_[shown_].Get());
  D3D11_MAPPED_SUBRESOURCE mapped = {};
  if (FAILED(context->Map(snapshot_.Get(), 0, D3D11_MAP_READ, 0, &mapped))) {
    return false;
  }

  const size_t row_bytes = static_cast<size_t>(width_) * 4;
  rgba->resize(row_bytes * static_cast<size_t>(height_));
  for (int y = 0; y < height_; y++) {
    const uint8_t* from =
        static_cast<const uint8_t*>(mapped.pData) + y * mapped.RowPitch;
    uint8_t* to = rgba->data() + y * row_bytes;
    for (size_t x = 0; x < row_bytes; x += 4) {
      to[x] = from[x + 2];
      to[x + 1] = from[x + 1];
      to[x + 2] = from[x];
      to[x + 3] = 255;
    }
  }
  context->Unmap(snapshot_.Get(), 0);
  *width = width_;
  *height = height_;
  return true;
}

void D3dPictureOutput::Released(uint32_t generation, int32_t index) {
  std::lock_guard<std::mutex> lock(free_mutex_);
  if (generation == generation_ && index >= 0 &&
      index < static_cast<int32_t>(kBuffers)) {
    free_[index] = true;
  }
}

// An NV12 picture in memory, copied into a texture the video processor
// reads: through one the CPU writes, then into one on the GPU.
bool D3dPictureOutput::Upload(const DecodedImage& image, Source* source) {
  if (image.planes[0] == nullptr || image.planes[1] == nullptr) {
    return false;
  }

  const int width = (image.width + 1) & ~1;
  const int height = (image.height + 1) & ~1;
  D3D11_TEXTURE2D_DESC have = {};
  if (upload_) {
    upload_->GetDesc(&have);
  }
  if (!upload_ || have.Width != static_cast<UINT>(width) ||
      have.Height != static_cast<UINT>(height)) {
    D3D11_TEXTURE2D_DESC staging =
        TextureOf(width, height, DXGI_FORMAT_NV12);
    staging.Usage = D3D11_USAGE_STAGING;
    staging.CPUAccessFlags = D3D11_CPU_ACCESS_WRITE;
    D3D11_TEXTURE2D_DESC gpu = TextureOf(width, height, DXGI_FORMAT_NV12);
    // The video processor takes no NV12 input that is only a shader
    // resource.
    gpu.BindFlags = D3D11_BIND_RENDER_TARGET;
    upload_.Reset();
    if (FAILED(device_->device()->CreateTexture2D(
            &staging, nullptr, upload_staging_.ReleaseAndGetAddressOf())) ||
        FAILED(device_->device()->CreateTexture2D(&gpu, nullptr, &upload_))) {
      upload_.Reset();
      return false;
    }
  }

  ID3D11DeviceContext* context = device_->context();
  D3D11_MAPPED_SUBRESOURCE mapped = {};
  if (FAILED(context->Map(upload_staging_.Get(), 0, D3D11_MAP_WRITE, 0,
                          &mapped))) {
    return false;
  }

  uint8_t* luma = static_cast<uint8_t*>(mapped.pData);
  for (int y = 0; y < image.height; y++) {
    std::memcpy(luma + static_cast<size_t>(y) * mapped.RowPitch,
                image.planes[0] + static_cast<size_t>(y) * image.strides[0],
                static_cast<size_t>(image.width));
  }
  // The chroma plane follows the texture's whole luma plane.
  uint8_t* chroma = luma + static_cast<size_t>(mapped.RowPitch) * height;
  const size_t chroma_bytes = static_cast<size_t>((image.width + 1) / 2) * 2;
  for (int y = 0; y < (image.height + 1) / 2; y++) {
    std::memcpy(chroma + static_cast<size_t>(y) * mapped.RowPitch,
                image.planes[1] + static_cast<size_t>(y) * image.strides[1],
                chroma_bytes);
  }
  context->Unmap(upload_staging_.Get(), 0);
  context->CopyResource(upload_.Get(), upload_staging_.Get());
  *source = {upload_.Get(), 0, {0, 0, image.width, image.height}};
  return true;
}

// A new set of textures for pictures of this size, which Flutter takes
// over from the old one with the next picture.
bool D3dPictureOutput::MakeSet(int width, int height) {
  D3D11_TEXTURE2D_DESC description =
      TextureOf(width, height, DXGI_FORMAT_B8G8R8A8_UNORM);
  description.BindFlags = D3D11_BIND_RENDER_TARGET | D3D11_BIND_SHADER_RESOURCE;
  // A legacy shared handle: the kind Flutter can open.
  description.MiscFlags = D3D11_RESOURCE_MISC_SHARED;
  ComPtr<ID3D11Texture2D> made[kBuffers];
  ID3D11Texture2D* raw[kBuffers] = {};
  for (size_t index = 0; index < kBuffers; index++) {
    if (FAILED(device_->device()->CreateTexture2D(&description, nullptr,
                                                   &made[index]))) {
      return false;
    }
    raw[index] = made[index].Get();
  }

  uint32_t generation = 0;
  {
    std::lock_guard<std::mutex> lock(free_mutex_);
    generation = ++generation_;
    std::fill(std::begin(free_), std::end(free_), true);
  }
  if (!presenter_->SetTextures(generation, raw, kBuffers)) {
    width_ = 0;
    height_ = 0;
    return false;
  }

  for (size_t index = 0; index < kBuffers; index++) {
    buffers_[index] = made[index];
    views_[index].Reset();
  }
  width_ = width;
  height_ = height;
  shown_ = -1;
  return true;
}

bool D3dPictureOutput::MakeProcessor(const D3D11_TEXTURE2D_DESC& input,
                                     int width, int height) {
  processor_.Reset();
  enumerator_.Reset();
  for (auto& view : views_) {
    view.Reset();
  }

  D3D11_VIDEO_PROCESSOR_CONTENT_DESC content = {};
  content.InputFrameFormat = D3D11_VIDEO_FRAME_FORMAT_PROGRESSIVE;
  content.InputFrameRate = {60, 1};
  content.InputWidth = input.Width;
  content.InputHeight = input.Height;
  content.OutputFrameRate = {60, 1};
  content.OutputWidth = static_cast<UINT>(width);
  content.OutputHeight = static_cast<UINT>(height);
  content.Usage = D3D11_VIDEO_USAGE_PLAYBACK_NORMAL;
  ID3D11VideoDevice* video = device_->video_device();
  UINT input_support = 0;
  UINT output_support = 0;
  if (FAILED(video->CreateVideoProcessorEnumerator(&content, &enumerator_)) ||
      FAILED(enumerator_->CheckVideoProcessorFormat(input.Format,
                                                    &input_support)) ||
      (input_support & D3D11_VIDEO_PROCESSOR_FORMAT_SUPPORT_INPUT) == 0 ||
      FAILED(enumerator_->CheckVideoProcessorFormat(
          DXGI_FORMAT_B8G8R8A8_UNORM, &output_support)) ||
      (output_support & D3D11_VIDEO_PROCESSOR_FORMAT_SUPPORT_OUTPUT) == 0 ||
      FAILED(video->CreateVideoProcessor(enumerator_.Get(), 0, &processor_))) {
    processor_.Reset();
    enumerator_.Reset();
    return false;
  }

  ID3D11VideoContext* context = device_->video_context();
  // Only the conversion: no denoising or sharpening the driver might like.
  context->VideoProcessorSetStreamAutoProcessingMode(processor_.Get(), 0,
                                                     FALSE);
  context->VideoProcessorSetStreamFrameFormat(
      processor_.Get(), 0, D3D11_VIDEO_FRAME_FORMAT_PROGRESSIVE);
  processor_input_ = input;
  processor_width_ = width;
  processor_height_ = height;
  return true;
}

bool D3dPictureOutput::Convert(const Source& source, int32_t index,
                               const DecodedImage& image) {
  ID3D11VideoDevice* video = device_->video_device();
  ID3D11VideoContext* context = device_->video_context();
  if (!views_[index]) {
    D3D11_VIDEO_PROCESSOR_OUTPUT_VIEW_DESC output = {};
    output.ViewDimension = D3D11_VPOV_DIMENSION_TEXTURE2D;
    if (FAILED(video->CreateVideoProcessorOutputView(
            buffers_[index].Get(), enumerator_.Get(), &output,
            &views_[index]))) {
      return false;
    }
  }

  D3D11_TEXTURE2D_DESC texture = {};
  source.texture->GetDesc(&texture);
  const UINT mips = std::max<UINT>(texture.MipLevels, 1);
  D3D11_VIDEO_PROCESSOR_INPUT_VIEW_DESC described = {};
  described.ViewDimension = D3D11_VPIV_DIMENSION_TEXTURE2D;
  described.Texture2D.MipSlice = source.subresource % mips;
  described.Texture2D.ArraySlice = source.subresource / mips;
  ComPtr<ID3D11VideoProcessorInputView> input;
  if (FAILED(video->CreateVideoProcessorInputView(
          source.texture, enumerator_.Get(), &described, &input))) {
    return false;
  }

  SetColours(image);
  const RECT target = {0, 0, width_, height_};
  context->VideoProcessorSetStreamSourceRect(processor_.Get(), 0, TRUE,
                                             &source.visible);
  context->VideoProcessorSetStreamDestRect(processor_.Get(), 0, TRUE, &target);
  context->VideoProcessorSetOutputTargetRect(processor_.Get(), TRUE, &target);
  D3D11_VIDEO_PROCESSOR_STREAM stream = {};
  stream.Enable = TRUE;
  stream.pInputSurface = input.Get();
  return SUCCEEDED(context->VideoProcessorBlt(
      processor_.Get(), views_[index].Get(), 0, 1, &stream));
}

void D3dPictureOutput::SetColours(const DecodedImage& image) {
  const bool bt709 = MatrixFor(image) == ColorMatrix::kBt709;
  const bool full = image.full_range;
  ComPtr<ID3D11VideoContext1> newer;
  if (SUCCEEDED(device_->video_context()->QueryInterface(
          IID_PPV_ARGS(&newer)))) {
    DXGI_COLOR_SPACE_TYPE input = DXGI_COLOR_SPACE_YCBCR_STUDIO_G22_LEFT_P601;
    if (bt709 && full) {
      input = DXGI_COLOR_SPACE_YCBCR_FULL_G22_LEFT_P709;
    }
    if (bt709 && !full) {
      input = DXGI_COLOR_SPACE_YCBCR_STUDIO_G22_LEFT_P709;
    }
    if (!bt709 && full) {
      input = DXGI_COLOR_SPACE_YCBCR_FULL_G22_LEFT_P601;
    }
    newer->VideoProcessorSetStreamColorSpace1(processor_.Get(), 0, input);
    newer->VideoProcessorSetOutputColorSpace1(
        processor_.Get(), DXGI_COLOR_SPACE_RGB_FULL_G22_NONE_P709);
    return;
  }

  D3D11_VIDEO_PROCESSOR_COLOR_SPACE input = {};
  input.YCbCr_Matrix = bt709 ? 1 : 0;
  input.Nominal_Range = full ? D3D11_VIDEO_PROCESSOR_NOMINAL_RANGE_0_255
                             : D3D11_VIDEO_PROCESSOR_NOMINAL_RANGE_16_235;
  device_->video_context()->VideoProcessorSetStreamColorSpace(
      processor_.Get(), 0, &input);
  D3D11_VIDEO_PROCESSOR_COLOR_SPACE output = {};
  device_->video_context()->VideoProcessorSetOutputColorSpace(processor_.Get(),
                                                              &output);
}

void D3dPictureOutput::Finish() {
  ID3D11DeviceContext* context = device_->context();
  if (!done_) {
    D3D11_QUERY_DESC query = {D3D11_QUERY_EVENT, 0};
    device_->device()->CreateQuery(&query, &done_);
  }
  if (!done_) {
    context->Flush();
    return;
  }

  context->End(done_.Get());
  context->Flush();
  const auto give_up = std::chrono::steady_clock::now() + kFinishTimeout;
  BOOL finished = FALSE;
  while (context->GetData(done_.Get(), &finished, sizeof(finished), 0) ==
             S_FALSE &&
         std::chrono::steady_clock::now() < give_up) {
    std::this_thread::yield();
  }
}

int32_t D3dPictureOutput::TakeFree() {
  std::lock_guard<std::mutex> lock(free_mutex_);
  for (size_t index = 0; index < kBuffers; index++) {
    if (free_[index]) {
      free_[index] = false;
      return static_cast<int32_t>(index);
    }
  }
  return -1;
}

}  // namespace ferret_mirroring
