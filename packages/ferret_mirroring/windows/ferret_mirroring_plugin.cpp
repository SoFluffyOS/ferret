#include "ferret_mirroring_plugin.h"

#include <dxgi.h>
#include <objbase.h>
#include <wincodec.h>
#include <wrl/client.h>

#include <filesystem>
#include <thread>
#include <utility>

#include "../native/windows/windows_backends.h"

namespace ferret_mirroring {

namespace {

using Microsoft::WRL::ComPtr;

std::wstring Utf16FromUtf8(const std::string& utf8) {
  if (utf8.empty()) {
    return std::wstring();
  }

  const int length = MultiByteToWideChar(CP_UTF8, 0, utf8.data(),
                                         static_cast<int>(utf8.size()),
                                         nullptr, 0);
  std::wstring utf16(length, L'\0');
  MultiByteToWideChar(CP_UTF8, 0, utf8.data(), static_cast<int>(utf8.size()),
                      utf16.data(), length);
  return utf16;
}

// Writes RGBA pixels as a PNG file with the Windows Imaging Component.
bool WritePng(const std::wstring& path, std::vector<uint8_t> rgba, int width,
              int height) {
  // WIC's PNG encoder takes BGRA everywhere.
  for (size_t at = 0; at + 3 < rgba.size(); at += 4) {
    std::swap(rgba[at], rgba[at + 2]);
  }

  ComPtr<IWICImagingFactory> factory;
  ComPtr<IWICStream> stream;
  ComPtr<IWICBitmapEncoder> encoder;
  ComPtr<IWICBitmapFrameEncode> frame;
  WICPixelFormatGUID format = GUID_WICPixelFormat32bppBGRA;
  const UINT stride = static_cast<UINT>(width) * 4;
  return SUCCEEDED(CoCreateInstance(CLSID_WICImagingFactory, nullptr,
                                    CLSCTX_INPROC_SERVER,
                                    IID_PPV_ARGS(&factory))) &&
         SUCCEEDED(factory->CreateStream(&stream)) &&
         SUCCEEDED(stream->InitializeFromFilename(path.c_str(), GENERIC_WRITE)) &&
         SUCCEEDED(factory->CreateEncoder(GUID_ContainerFormatPng, nullptr,
                                          &encoder)) &&
         SUCCEEDED(encoder->Initialize(stream.Get(), WICBitmapEncoderNoCache)) &&
         SUCCEEDED(encoder->CreateNewFrame(&frame, nullptr)) &&
         SUCCEEDED(frame->Initialize(nullptr)) &&
         SUCCEEDED(frame->SetSize(width, height)) &&
         SUCCEEDED(frame->SetPixelFormat(&format)) &&
         format == GUID_WICPixelFormat32bppBGRA &&
         SUCCEEDED(frame->WritePixels(height, stride,
                                      static_cast<UINT>(rgba.size()),
                                      rgba.data())) &&
         SUCCEEDED(frame->Commit()) && SUCCEEDED(encoder->Commit());
}

}  // namespace

void FerretMirroringPlugin::RegisterWithRegistrar(
    flutter::PluginRegistrarWindows* registrar,
    FlutterDesktopPluginRegistrarRef raw) {
  auto plugin = std::make_unique<FerretMirroringPlugin>(registrar, raw);
  MirrorDecoderHostApi::SetUp(registrar->messenger(), plugin.get());
  DecoderSupportHostApi::SetUp(registrar->messenger(), plugin.get());
  registrar->AddPlugin(std::move(plugin));
}

FerretMirroringPlugin::FerretMirroringPlugin(
    flutter::PluginRegistrarWindows* registrar,
    FlutterDesktopPluginRegistrarRef raw)
    : registrar_(raw),
      textures_(registrar->texture_registrar()),
      flutter_api_(
          std::make_unique<MirrorDecoderFlutterApi>(registrar->messenger())) {}

FerretMirroringPlugin::~FerretMirroringPlugin() {
  while (!decoders_.empty()) {
    CloseDecoder(decoders_.begin()->first);
  }
}

bool FerretMirroringPlugin::Holds(int64_t texture_id, int generation) const {
  const auto found = decoders_.find(texture_id);
  return found != decoders_.end() && found->second.generation == generation;
}

bool FerretMirroringPlugin::SharedTexture::SetTextures(
    uint32_t generation, ID3D11Texture2D* const* textures, size_t count) {
  return sft_texture_set_d3d11_textures(texture, generation, textures, count);
}

void FerretMirroringPlugin::SharedTexture::Present(uint32_t generation,
                                                   int32_t index) {
  sft_texture_present(texture, generation, index);
}

std::shared_ptr<D3dDevice> FerretMirroringPlugin::OnGpu(Picture& picture,
                                                        int64_t* texture_id) {
  // Textures Flutter opens must be on its own GPU.
  LUID luid = {};
  bool has_luid = false;
  IDXGIAdapter* adapter = nullptr;
  if (FlutterDesktopPluginRegistrarGetGraphicsAdapter(registrar_, &adapter) &&
      adapter != nullptr) {
    DXGI_ADAPTER_DESC description = {};
    if (SUCCEEDED(adapter->GetDesc(&description))) {
      luid = description.AdapterLuid;
      has_luid = true;
    }
    adapter->Release();
  }

  std::string error;
  std::shared_ptr<D3dDevice> device =
      D3dDevice::Create(has_luid ? &luid : nullptr, &error);
  if (!device) {
    OutputDebugStringA(("ferret_mirroring: on the CPU: " + error + "\n").c_str());
    return nullptr;
  }

  picture.gpu = std::make_unique<D3dPictureOutput>(device, &picture.shared);
  picture.shared.texture = sft_texture_create(
      FlutterDesktopRegistrarGetTextureRegistrar(registrar_),
      [](void* output, uint32_t generation, int32_t index) {
        static_cast<D3dPictureOutput*>(output)->Released(generation, index);
      },
      picture.gpu.get());
  if (picture.shared.texture == nullptr) {
    picture.gpu.reset();
    return nullptr;
  }

  *texture_id = sft_texture_id(picture.shared.texture);
  return device;
}

int64_t FerretMirroringPlugin::OnCpu(const std::shared_ptr<Picture>& picture) {
  Picture* raw = picture.get();
  picture->texture = std::make_unique<flutter::TextureVariant>(
      flutter::PixelBufferTexture([raw](size_t, size_t)
                                      -> const FlutterDesktopPixelBuffer* {
        uint32_t width = 0;
        uint32_t height = 0;
        const uint8_t* pixels = raw->store.Acquire(&width, &height);
        if (pixels == nullptr) {
          return nullptr;
        }

        raw->buffer.buffer = pixels;
        raw->buffer.width = width;
        raw->buffer.height = height;
        return &raw->buffer;
      }));
  return textures_->RegisterTexture(picture->texture.get());
}

ErrorOr<int64_t> FerretMirroringPlugin::Create() {
  auto picture = std::make_shared<Picture>();
  int64_t texture_id = -1;
  std::shared_ptr<D3dDevice> device = OnGpu(*picture, &texture_id);
  if (!device) {
    texture_id = OnCpu(picture);
  }
  if (texture_id < 0) {
    return FlutterError("no_texture", "Flutter didn't take the texture");
  }

  const int generation = ++generation_;
  std::shared_ptr<MainThread::Poster> poster = main_thread_.poster();
  DecoderSession::Callbacks callbacks;
  const bool on_gpu = device != nullptr;
  callbacks.on_picture = [this, poster, generation, texture_id, on_gpu](
                             int64_t pts_us, int width, int height) {
    // sofluffy_texture tells Flutter itself.
    if (!on_gpu) {
      textures_->MarkTextureFrameAvailable(texture_id);
    }
    poster->Post([this, generation, texture_id, pts_us, width, height] {
      if (!Holds(texture_id, generation)) {
        return;
      }
      flutter_api_->OnDecoded(texture_id, pts_us, width, height, [] {},
                              [](const FlutterError&) {});
    });
  };
  callbacks.on_error = [this, poster, generation, texture_id](int status) {
    poster->Post([this, generation, texture_id, status] {
      if (!Holds(texture_id, generation)) {
        return;
      }
      flutter_api_->OnDecodeError(texture_id, status, [] {},
                                  [](const FlutterError&) {});
    });
  };
  callbacks.on_backend = [](const std::string& id) {
    OutputDebugStringA(("ferret_mirroring: decoding with " + id + "\n").c_str());
  };
  Decoding& decoding = decoders_[texture_id];
  decoding.generation = generation;
  decoding.picture = picture;
  decoding.session = std::make_unique<DecoderSession>(
      WindowsBackends(device), picture->output(), callbacks);
  return texture_id;
}

// Opening a decoder can take a while: the answer comes once it is open,
// and Flutter's thread goes on meanwhile.
void FerretMirroringPlugin::Configure(
    int64_t texture_id, const std::vector<uint8_t>& sps,
    const std::vector<uint8_t>& pps,
    std::function<void(std::optional<FlutterError> reply)> result) {
  const auto found = decoders_.find(texture_id);
  if (found == decoders_.end()) {
    result(FlutterError("no_decoder", "Call create first"));
    return;
  }

  std::shared_ptr<MainThread::Poster> poster = main_thread_.poster();
  found->second.session->ConfigureAsync(
      sps, pps,
      [poster, result](ConfigureResult opened, const std::string& detail) {
        poster->Post([result, opened, detail] {
          switch (opened) {
            case ConfigureResult::kReady:
              result(std::nullopt);
              return;
            case ConfigureResult::kNoDecoder:
              result(FlutterError("decoder_missing", detail));
              return;
            case ConfigureResult::kSuperseded:
              result(FlutterError("decoder_superseded", detail));
              return;
            case ConfigureResult::kRefused:
              break;
          }
          result(FlutterError("decoder_refused", detail));
        });
      });
}

std::optional<FlutterError> FerretMirroringPlugin::Decode(
    int64_t texture_id, const std::vector<uint8_t>& data, int64_t pts_us,
    bool keyframe) {
  const auto found = decoders_.find(texture_id);
  if (found != decoders_.end()) {
    found->second.session->Decode(data.data(), data.size(), pts_us, keyframe);
  }
  return std::nullopt;
}

std::optional<FlutterError> FerretMirroringPlugin::Dispose(int64_t texture_id) {
  CloseDecoder(texture_id);
  return std::nullopt;
}

void FerretMirroringPlugin::SavePicture(
    int64_t texture_id, const std::string& path,
    std::function<void(ErrorOr<bool> reply)> result) {
  std::vector<uint8_t> rgba;
  int width = 0;
  int height = 0;
  const auto found = decoders_.find(texture_id);
  if (found == decoders_.end() ||
      !found->second.picture->output()->Snapshot(&rgba, &width, &height)) {
    result(false);
    return;
  }

  const std::wstring file = Utf16FromUtf8(path);
  std::error_code error;
  std::filesystem::create_directories(std::filesystem::path(file).parent_path(),
                                      error);
  result(WritePng(file, std::move(rgba), width, height));
}

ErrorOr<bool> FerretMirroringPlugin::CanFullScreen() { return false; }

ErrorOr<bool> FerretMirroringPlugin::IsFullScreen() { return false; }

std::optional<FlutterError> FerretMirroringPlugin::SetFullScreen(bool) {
  return std::nullopt;
}

// Only the best decoder is looked for: the others' libraries stay
// unloaded. Loading Media Foundation can take a moment, so it happens on a
// thread of its own.
void FerretMirroringPlugin::Support(
    std::function<void(ErrorOr<NativeDecoderSupport> reply)> result) {
  std::shared_ptr<MainThread::Poster> poster = main_thread_.poster();
  std::thread([poster, result = std::move(result)]() mutable {
    const HRESULT com = CoInitializeEx(nullptr, COINIT_MULTITHREADED);
    flutter::EncodableList decoders;
    for (const BackendFactory& factory : PlatformBackends()) {
      if (auto found = factory.probe()) {
        decoders.emplace_back(*found);
        break;
      }
    }
    if (SUCCEEDED(com)) {
      CoUninitialize();
    }

    poster->Post([result = std::move(result), decoders]() {
      result(NativeDecoderSupport(decoders));
    });
  }).detach();
}

void FerretMirroringPlugin::CloseDecoder(int64_t texture_id) {
  const auto found = decoders_.find(texture_id);
  if (found == decoders_.end()) {
    return;
  }

  // Joins the decoding thread: nothing touches the store after this.
  found->second.session.reset();
  std::shared_ptr<Picture> picture = std::move(found->second.picture);
  decoders_.erase(found);

  // Every buffer is the output's again once this returns.
  if (picture->gpu) {
    sft_texture_dispose(picture->shared.texture);
    return;
  }

  // The texture and its pixels stay until Flutter has let go of them.
  auto* kept = new std::shared_ptr<Picture>(std::move(picture));
  textures_->UnregisterTexture(texture_id, [kept] { delete kept; });
}

}  // namespace ferret_mirroring
