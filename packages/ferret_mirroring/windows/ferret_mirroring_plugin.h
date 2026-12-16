#ifndef FLUTTER_PLUGIN_FERRET_MIRRORING_PLUGIN_H_
#define FLUTTER_PLUGIN_FERRET_MIRRORING_PLUGIN_H_

#include <flutter/plugin_registrar_windows.h>
#include <flutter/texture_registrar.h>

#include <memory>
#include <string>
#include <vector>

#include "../native/decoder_session.h"
#include "../native/picture_store.h"
#include "main_thread.h"
#include "messages.g.h"

namespace ferret_mirroring {

// Decodes mirrored screens with Media Foundation into a Flutter texture.
class FerretMirroringPlugin : public flutter::Plugin,
                              public MirrorDecoderHostApi,
                              public DecoderSupportHostApi {
 public:
  static void RegisterWithRegistrar(flutter::PluginRegistrarWindows* registrar);

  explicit FerretMirroringPlugin(flutter::PluginRegistrarWindows* registrar);
  ~FerretMirroringPlugin() override;

  FerretMirroringPlugin(const FerretMirroringPlugin&) = delete;
  FerretMirroringPlugin& operator=(const FerretMirroringPlugin&) = delete;

  ErrorOr<int64_t> Create() override;
  void Configure(
      const std::vector<uint8_t>& sps, const std::vector<uint8_t>& pps,
      std::function<void(std::optional<FlutterError> reply)> result) override;
  std::optional<FlutterError> Decode(const std::vector<uint8_t>& data,
                                     int64_t pts_us, bool keyframe) override;
  std::optional<FlutterError> Dispose() override;
  void SavePicture(const std::string& path,
                   std::function<void(ErrorOr<bool> reply)> result) override;
  ErrorOr<bool> CanFullScreen() override;
  ErrorOr<bool> IsFullScreen() override;
  std::optional<FlutterError> SetFullScreen(bool full_screen) override;

  void Support(
      std::function<void(ErrorOr<NativeDecoderSupport> reply)> result) override;

 private:
  // What one texture needs until Flutter has let go of it.
  struct Picture {
    PictureStore store;
    FlutterDesktopPixelBuffer buffer = {};
    std::unique_ptr<flutter::TextureVariant> texture;
  };

  void CloseDecoder();

  MainThread main_thread_;
  flutter::TextureRegistrar* textures_;
  std::unique_ptr<MirrorDecoderFlutterApi> flutter_api_;
  std::shared_ptr<Picture> picture_;
  int64_t texture_id_ = -1;

  // Counts decoders, so a picture from one that is gone is never told.
  int generation_ = 0;
  std::unique_ptr<DecoderSession> session_;
};

}  // namespace ferret_mirroring

#endif  // FLUTTER_PLUGIN_FERRET_MIRRORING_PLUGIN_H_
