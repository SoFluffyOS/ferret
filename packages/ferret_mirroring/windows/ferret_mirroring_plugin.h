#ifndef FLUTTER_PLUGIN_FERRET_MIRRORING_PLUGIN_H_
#define FLUTTER_PLUGIN_FERRET_MIRRORING_PLUGIN_H_

#include <flutter/plugin_registrar_windows.h>
#include <flutter/texture_registrar.h>

#include <map>
#include <memory>
#include <string>
#include <vector>

#include <sofluffy_texture/sofluffy_texture.h>

#include "../native/decoder_session.h"
#include "../native/picture_store.h"
#include "../native/windows/d3d_picture_output.h"
#include "main_thread.h"
#include "messages.g.h"

namespace ferret_mirroring {

// Decodes mirrored screens with Media Foundation, each into a Flutter
// texture of its own: on the GPU, into textures Flutter draws as they are,
// or where the GPU can't, on the CPU, into pixels Flutter copies up.
class FerretMirroringPlugin : public flutter::Plugin,
                              public MirrorDecoderHostApi,
                              public DecoderSupportHostApi {
 public:
  // [raw] is the C registrar [registrar] wraps, for what only the C API
  // has.
  static void RegisterWithRegistrar(flutter::PluginRegistrarWindows* registrar,
                                    FlutterDesktopPluginRegistrarRef raw);

  FerretMirroringPlugin(flutter::PluginRegistrarWindows* registrar,
                        FlutterDesktopPluginRegistrarRef raw);
  ~FerretMirroringPlugin() override;

  FerretMirroringPlugin(const FerretMirroringPlugin&) = delete;
  FerretMirroringPlugin& operator=(const FerretMirroringPlugin&) = delete;

  ErrorOr<int64_t> Create() override;
  void Configure(
      int64_t texture_id, const std::vector<uint8_t>& sps,
      const std::vector<uint8_t>& pps,
      std::function<void(std::optional<FlutterError> reply)> result) override;
  std::optional<FlutterError> Decode(int64_t texture_id,
                                     const std::vector<uint8_t>& data,
                                     int64_t pts_us, bool keyframe) override;
  std::optional<FlutterError> Dispose(int64_t texture_id) override;
  void SavePicture(int64_t texture_id, const std::string& path,
                   std::function<void(ErrorOr<bool> reply)> result) override;
  ErrorOr<bool> CanFullScreen() override;
  ErrorOr<bool> IsFullScreen() override;
  std::optional<FlutterError> SetFullScreen(bool full_screen) override;

  void Support(
      std::function<void(ErrorOr<NativeDecoderSupport> reply)> result) override;

 private:
  // Shows a D3dPictureOutput's textures with sofluffy_texture.
  class SharedTexture : public D3dPresenter {
   public:
    SftTexture* texture = nullptr;

    bool SetTextures(uint32_t generation, ID3D11Texture2D* const* textures,
                     size_t count) override;
    void Present(uint32_t generation, int32_t index) override;
  };

  // What one texture needs until Flutter has let go of it.
  struct Picture {
    // On the GPU.
    std::unique_ptr<D3dPictureOutput> gpu;
    SharedTexture shared;
    // On the CPU, where the GPU can't.
    PictureStore store;
    FlutterDesktopPixelBuffer buffer = {};
    std::unique_ptr<flutter::TextureVariant> texture;

    PictureOutput* output() {
      if (gpu) {
        return gpu.get();
      }
      return &store;
    }
  };

  // One texture and the decoder drawing on it.
  struct Decoding {
    std::shared_ptr<Picture> picture;
    std::unique_ptr<DecoderSession> session;
    // Tells this decoder from an earlier one, so a picture from one that
    // is gone is never told.
    int generation = 0;
  };

  // Whether [texture_id] still has the decoder [generation] made.
  bool Holds(int64_t texture_id, int generation) const;

  // Sets [picture] up on the GPU Flutter draws with, and returns its
  // device and texture id. Null where the GPU can't.
  std::shared_ptr<D3dDevice> OnGpu(Picture& picture, int64_t* texture_id);
  // Sets [picture] up on the CPU. -1 when Flutter refused the texture.
  int64_t OnCpu(const std::shared_ptr<Picture>& picture);
  void CloseDecoder(int64_t texture_id);

  MainThread main_thread_;
  FlutterDesktopPluginRegistrarRef registrar_;
  flutter::TextureRegistrar* textures_;
  std::unique_ptr<MirrorDecoderFlutterApi> flutter_api_;
  std::map<int64_t, Decoding> decoders_;
  int generation_ = 0;
};

}  // namespace ferret_mirroring

#endif  // FLUTTER_PLUGIN_FERRET_MIRRORING_PLUGIN_H_
