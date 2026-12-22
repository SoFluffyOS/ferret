// H.264 through Windows' own decoder, the Media Foundation transform in
// msmpeg2vdec.dll, in low-latency mode, giving NV12. Given a D3D11 device,
// it decodes on the GPU (DXVA) and its pictures stay there, as D3D11
// textures; without one, or where the GPU can't, it decodes on the CPU
// into memory. mfplat.dll is loaded while Ferret runs, so Ferret still
// starts on a Windows N edition without the Media Feature Pack; it then
// says what to install.

#include <windows.h>

#include <mfapi.h>
#include <mferror.h>
#include <mfidl.h>
#include <mftransform.h>
#include <wrl/client.h>

#include <cstdio>
#include <cstring>
#include <memory>
#include <mutex>
#include <optional>
#include <string>

#include "../retrying_loader.h"
#include "d3d_picture_output.h"
#include "windows_backends.h"

namespace ferret_mirroring {

namespace {

using Microsoft::WRL::ComPtr;

// CLSID_CMSH264DecoderMFT, from wmcodecdsp.h.
constexpr GUID kH264DecoderClsid = {
    0x62CE7E72, 0x4C71, 0x4d20, {0xB1, 0x5D, 0x45, 0x28, 0x31, 0xA8, 0x7D, 0x9D}};

struct MediaFoundation {
  HRESULT(STDAPICALLTYPE* startup)(ULONG, DWORD);
  HRESULT(STDAPICALLTYPE* create_media_type)(IMFMediaType**);
  HRESULT(STDAPICALLTYPE* create_sample)(IMFSample**);
  HRESULT(STDAPICALLTYPE* create_memory_buffer)(DWORD, IMFMediaBuffer**);
  // Null on a Windows without it: decoding then stays on the CPU.
  HRESULT(STDAPICALLTYPE* create_dxgi_device_manager)(UINT*,
                                                      IMFDXGIDeviceManager**);
};

// Finds Media Foundation's functions and starts it, for as long as Ferret
// runs. Runs under the loader's lock.
bool LoadMediaFoundationInto(MediaFoundation& mf) {
  HMODULE library =
      LoadLibraryExW(L"mfplat.dll", nullptr, LOAD_LIBRARY_SEARCH_SYSTEM32);
  if (library == nullptr) {
    return false;
  }

  mf.startup = reinterpret_cast<decltype(mf.startup)>(
      GetProcAddress(library, "MFStartup"));
  mf.create_media_type = reinterpret_cast<decltype(mf.create_media_type)>(
      GetProcAddress(library, "MFCreateMediaType"));
  mf.create_sample = reinterpret_cast<decltype(mf.create_sample)>(
      GetProcAddress(library, "MFCreateSample"));
  mf.create_memory_buffer =
      reinterpret_cast<decltype(mf.create_memory_buffer)>(
          GetProcAddress(library, "MFCreateMemoryBuffer"));
  mf.create_dxgi_device_manager =
      reinterpret_cast<decltype(mf.create_dxgi_device_manager)>(
          GetProcAddress(library, "MFCreateDXGIDeviceManager"));
  if (mf.startup == nullptr || mf.create_media_type == nullptr ||
      mf.create_sample == nullptr || mf.create_memory_buffer == nullptr) {
    return false;
  }

  return SUCCEEDED(mf.startup(MF_VERSION, MFSTARTUP_LITE));
}

// Media Foundation, or null where Windows hasn't it (yet).
const MediaFoundation* LoadMediaFoundation() {
  static RetryingLoader<MediaFoundation> loader(LoadMediaFoundationInto);
  return loader.Get();
}

std::string Describe(const char* what, HRESULT result) {
  char text[96];
  std::snprintf(text, sizeof(text), "%s failed (0x%08lx)", what,
                static_cast<unsigned long>(result));
  return text;
}

// The decoder, made on the calling thread, which must have COM.
ComPtr<IMFTransform> CreateDecoder() {
  ComPtr<IMFTransform> transform;
  CoCreateInstance(kH264DecoderClsid, nullptr, CLSCTX_INPROC_SERVER,
                   IID_PPV_ARGS(&transform));
  return transform;
}

class MediaFoundationBackend : public DecoderBackend {
 public:
  MediaFoundationBackend(const MediaFoundation& mf,
                         ComPtr<IMFTransform> transform,
                         std::shared_ptr<D3dDevice> device)
      : mf_(mf), transform_(std::move(transform)), device_(std::move(device)) {}

  ~MediaFoundationBackend() override {
    transform_->ProcessMessage(MFT_MESSAGE_NOTIFY_END_OF_STREAM, 0);
    transform_->ProcessMessage(MFT_MESSAGE_NOTIFY_END_STREAMING, 0);
  }

  // The decoder reads the parameter sets from the keyframe itself.
  bool Open(const Bytes& sps, const Bytes& pps, std::string* error) override {
    (void)sps;
    (void)pps;
    if (UseGpu() && OpenTypes(error)) {
      return true;
    }

    // Decoding on the GPU didn't work out: on the CPU, then.
    if (manager_) {
      transform_->ProcessMessage(MFT_MESSAGE_SET_D3D_MANAGER, 0);
      manager_.Reset();
    }
    return OpenTypes(error);
  }

  DecodeResult Decode(const Bytes& access_unit, int64_t pts_us,
                      PictureSink& sink) override {
    ComPtr<IMFSample> sample;
    if (!MakeSample(access_unit, pts_us, &sample)) {
      return DecodeResult::kFailed;
    }

    HRESULT result = transform_->ProcessInput(0, sample.Get(), 0);
    if (result == MF_E_NOTACCEPTING) {
      if (Drain(sink) == DecodeResult::kBroken) {
        return DecodeResult::kBroken;
      }
      result = transform_->ProcessInput(0, sample.Get(), 0);
    }

    if (FAILED(result)) {
      return DecodeResult::kFailed;
    }

    return Drain(sink);
  }

 private:
  // Hands the decoder the device, if it takes one. Before any media type.
  bool UseGpu() {
    if (!device_ || mf_.create_dxgi_device_manager == nullptr) {
      return false;
    }

    ComPtr<IMFAttributes> attributes;
    if (FAILED(transform_->GetAttributes(&attributes)) ||
        MFGetAttributeUINT32(attributes.Get(), MF_SA_D3D11_AWARE, FALSE) ==
            FALSE) {
      return false;
    }

    UINT token = 0;
    if (FAILED(mf_.create_dxgi_device_manager(&token, &manager_)) ||
        FAILED(manager_->ResetDevice(device_->device(), token)) ||
        FAILED(transform_->ProcessMessage(
            MFT_MESSAGE_SET_D3D_MANAGER,
            reinterpret_cast<ULONG_PTR>(manager_.Get())))) {
      manager_.Reset();
      return false;
    }
    return true;
  }

  bool OpenTypes(std::string* error) {
    ComPtr<IMFAttributes> attributes;
    if (SUCCEEDED(transform_->GetAttributes(&attributes))) {
      // Each picture out as soon as its frame is in, not a few frames
      // later.
      attributes->SetUINT32(MF_LOW_LATENCY, TRUE);
    }

    ComPtr<IMFMediaType> input;
    HRESULT result = mf_.create_media_type(&input);
    if (FAILED(result)) {
      *error = Describe("MFCreateMediaType", result);
      return false;
    }

    input->SetGUID(MF_MT_MAJOR_TYPE, MFMediaType_Video);
    input->SetGUID(MF_MT_SUBTYPE, MFVideoFormat_H264);
    input->SetUINT32(MF_MT_INTERLACE_MODE, MFVideoInterlace_Progressive);
    result = transform_->SetInputType(0, input.Get(), 0);
    if (FAILED(result)) {
      *error = Describe("SetInputType", result);
      return false;
    }

    result = ChooseOutputType();
    if (FAILED(result)) {
      *error = Describe("SetOutputType", result);
      return false;
    }

    transform_->ProcessMessage(MFT_MESSAGE_NOTIFY_BEGIN_STREAMING, 0);
    transform_->ProcessMessage(MFT_MESSAGE_NOTIFY_START_OF_STREAM, 0);
    return true;
  }

  // NV12, the decoder's own format, and the picture's size within it.
  HRESULT ChooseOutputType() {
    for (DWORD index = 0;; index++) {
      ComPtr<IMFMediaType> type;
      HRESULT result = transform_->GetOutputAvailableType(0, index, &type);
      if (FAILED(result)) {
        return result;
      }

      GUID subtype = {};
      if (FAILED(type->GetGUID(MF_MT_SUBTYPE, &subtype)) ||
          subtype != MFVideoFormat_NV12) {
        continue;
      }

      result = transform_->SetOutputType(0, type.Get(), 0);
      if (FAILED(result)) {
        return result;
      }

      ReadLayout(type.Get());
      return S_OK;
    }
  }

  void ReadLayout(IMFMediaType* type) {
    UINT32 width = 0;
    UINT32 height = 0;
    MFGetAttributeSize(type, MF_MT_FRAME_SIZE, &width, &height);
    coded_width_ = static_cast<int>(width);
    coded_height_ = static_cast<int>(height);
    visible_ = {0, 0, coded_width_, coded_height_};

    MFVideoArea aperture = {};
    UINT32 size = 0;
    if (SUCCEEDED(type->GetBlob(MF_MT_MINIMUM_DISPLAY_APERTURE,
                                reinterpret_cast<UINT8*>(&aperture),
                                sizeof(aperture), &size)) &&
        size == sizeof(aperture) && aperture.Area.cx > 0 &&
        aperture.Area.cy > 0 && aperture.OffsetX.value >= 0 &&
        aperture.OffsetY.value >= 0 &&
        aperture.OffsetX.value + aperture.Area.cx <= coded_width_ &&
        aperture.OffsetY.value + aperture.Area.cy <= coded_height_) {
      visible_ = {aperture.OffsetX.value, aperture.OffsetY.value,
                  static_cast<int>(aperture.Area.cx),
                  static_cast<int>(aperture.Area.cy)};
    }

    matrix_ = ColorMatrix::kUnknown;
    switch (MFGetAttributeUINT32(type, MF_MT_YUV_MATRIX,
                                 MFVideoTransferMatrix_Unknown)) {
      case MFVideoTransferMatrix_BT709:
        matrix_ = ColorMatrix::kBt709;
        break;
      case MFVideoTransferMatrix_BT601:
        matrix_ = ColorMatrix::kBt601;
        break;
      default:
        break;
    }
    full_range_ = MFGetAttributeUINT32(type, MF_MT_VIDEO_NOMINAL_RANGE,
                                       MFNominalRange_Unknown) ==
                  MFNominalRange_0_255;
  }

  bool MakeSample(const Bytes& data, int64_t pts_us,
                  ComPtr<IMFSample>* sample) {
    ComPtr<IMFMediaBuffer> buffer;
    if (FAILED(mf_.create_memory_buffer(static_cast<DWORD>(data.size()),
                                        &buffer))) {
      return false;
    }

    BYTE* bytes = nullptr;
    if (FAILED(buffer->Lock(&bytes, nullptr, nullptr))) {
      return false;
    }
    std::memcpy(bytes, data.data(), data.size());
    buffer->Unlock();
    buffer->SetCurrentLength(static_cast<DWORD>(data.size()));

    if (FAILED(mf_.create_sample(sample->GetAddressOf())) ||
        FAILED((*sample)->AddBuffer(buffer.Get()))) {
      return false;
    }

    // Media Foundation counts time in 100 ns.
    (*sample)->SetSampleTime(pts_us * 10);
    return true;
  }

  // Every picture the decoder has ready.
  DecodeResult Drain(PictureSink& sink) {
    while (true) {
      MFT_OUTPUT_STREAM_INFO info = {};
      if (FAILED(transform_->GetOutputStreamInfo(0, &info))) {
        return DecodeResult::kBroken;
      }

      ComPtr<IMFSample> sample;
      const bool provides = (info.dwFlags & (MFT_OUTPUT_STREAM_PROVIDES_SAMPLES |
                                             MFT_OUTPUT_STREAM_CAN_PROVIDE_SAMPLES)) != 0;
      if (!provides) {
        ComPtr<IMFMediaBuffer> buffer;
        if (FAILED(mf_.create_memory_buffer(info.cbSize, &buffer)) ||
            FAILED(mf_.create_sample(&sample)) ||
            FAILED(sample->AddBuffer(buffer.Get()))) {
          return DecodeResult::kFailed;
        }
      }

      MFT_OUTPUT_DATA_BUFFER output = {};
      output.pSample = sample.Get();
      DWORD status = 0;
      const HRESULT result = transform_->ProcessOutput(0, 1, &output, &status);
      if (output.pEvents != nullptr) {
        output.pEvents->Release();
      }

      ComPtr<IMFSample> decoded;
      if (provides && output.pSample != nullptr) {
        decoded.Attach(output.pSample);
      }
      if (!provides) {
        decoded = sample;
      }

      if (result == MF_E_TRANSFORM_NEED_MORE_INPUT) {
        return DecodeResult::kOk;
      }

      if (result == MF_E_TRANSFORM_STREAM_CHANGE) {
        if (FAILED(ChooseOutputType())) {
          return DecodeResult::kBroken;
        }
        continue;
      }

      if (FAILED(result)) {
        return DecodeResult::kFailed;
      }

      Show(decoded.Get(), sink);
    }
  }

  void Show(IMFSample* sample, PictureSink& sink) {
    if (sample == nullptr || coded_width_ <= 0 || coded_height_ <= 0) {
      return;
    }

    ComPtr<IMFMediaBuffer> first;
    ComPtr<IMFDXGIBuffer> texture;
    if (SUCCEEDED(sample->GetBufferByIndex(0, &first)) &&
        SUCCEEDED(first.As(&texture))) {
      ShowTexture(texture.Get(), sample, sink);
      return;
    }

    ComPtr<IMFMediaBuffer> buffer;
    if (FAILED(sample->ConvertToContiguousBuffer(&buffer))) {
      return;
    }

    BYTE* start = nullptr;
    LONG pitch = 0;
    size_t length = 0;
    ComPtr<IMF2DBuffer2> planar;
    BYTE* buffer_start = nullptr;
    DWORD buffer_length = 0;
    const bool locked_2d =
        SUCCEEDED(buffer.As(&planar)) &&
        SUCCEEDED(planar->Lock2DSize(MF2DBuffer_LockFlags_Read, &start,
                                     &pitch, &buffer_start, &buffer_length));
    if (locked_2d) {
      length = buffer_length - static_cast<size_t>(start - buffer_start);
    }
    if (!locked_2d) {
      DWORD plain_length = 0;
      if (FAILED(buffer->Lock(&start, nullptr, &plain_length))) {
        return;
      }
      pitch = coded_width_;
      length = plain_length;
    }

    // NV12 holds a full-size luma plane and a half-height chroma plane.
    const size_t needed =
        static_cast<size_t>(pitch) * static_cast<size_t>(coded_height_) * 3 / 2;
    if (pitch >= coded_width_ && needed <= length) {
      ShowPlanes(start, pitch, sample, sink);
    }

    if (locked_2d) {
      planar->Unlock2D();
      return;
    }
    buffer->Unlock();
  }

  // A picture the GPU decoded, handed on where it is.
  void ShowTexture(IMFDXGIBuffer* buffer, IMFSample* sample,
                   PictureSink& sink) {
    ComPtr<ID3D11Texture2D> texture;
    UINT subresource = 0;
    if (FAILED(buffer->GetResource(IID_PPV_ARGS(&texture))) ||
        FAILED(buffer->GetSubresourceIndex(&subresource))) {
      return;
    }

    LONGLONG time = 0;
    sample->GetSampleTime(&time);
    D3dFrame frame;
    frame.texture = texture.Get();
    frame.subresource = subresource;
    frame.visible = {visible_.left, visible_.top,
                     visible_.left + visible_.width,
                     visible_.top + visible_.height};
    DecodedImage image;
    image.layout = PixelLayout::kGpu;
    image.gpu = &frame;
    image.width = visible_.width;
    image.height = visible_.height;
    image.pts_us = time / 10;
    image.matrix = matrix_;
    image.full_range = full_range_;
    sink.OnImage(image);
  }

  void ShowPlanes(const BYTE* start, LONG pitch, IMFSample* sample,
                  PictureSink& sink) {
    LONGLONG time = 0;
    sample->GetSampleTime(&time);
    const BYTE* chroma = start + static_cast<size_t>(pitch) * coded_height_;
    DecodedImage image;
    image.layout = PixelLayout::kNv12;
    image.planes[0] =
        start + static_cast<size_t>(visible_.top) * pitch + visible_.left;
    image.planes[1] = chroma + static_cast<size_t>(visible_.top / 2) * pitch +
                      (visible_.left & ~1);
    image.strides[0] = pitch;
    image.strides[1] = pitch;
    image.width = visible_.width;
    image.height = visible_.height;
    image.pts_us = time / 10;
    image.matrix = matrix_;
    image.full_range = full_range_;
    sink.OnImage(image);
  }

  struct Area {
    int left;
    int top;
    int width;
    int height;
  };

  const MediaFoundation& mf_;
  ComPtr<IMFTransform> transform_;
  std::shared_ptr<D3dDevice> device_;
  ComPtr<IMFDXGIDeviceManager> manager_;
  int coded_width_ = 0;
  int coded_height_ = 0;
  Area visible_ = {0, 0, 0, 0};
  ColorMatrix matrix_ = ColorMatrix::kUnknown;
  bool full_range_ = false;
};

}  // namespace

BackendFactory MediaFoundationFactory(std::shared_ptr<D3dDevice> device) {
  return {
      "media-foundation",
      []() -> std::optional<std::string> {
        if (LoadMediaFoundation() == nullptr || !CreateDecoder()) {
          return std::nullopt;
        }
        return std::string("media-foundation (Microsoft H.264 decoder)");
      },
      [device]() -> std::unique_ptr<DecoderBackend> {
        const MediaFoundation* mf = LoadMediaFoundation();
        if (mf == nullptr) {
          return nullptr;
        }

        ComPtr<IMFTransform> transform = CreateDecoder();
        if (!transform) {
          return nullptr;
        }
        return std::make_unique<MediaFoundationBackend>(
            *mf, std::move(transform), device);
      },
  };
}

}  // namespace ferret_mirroring
