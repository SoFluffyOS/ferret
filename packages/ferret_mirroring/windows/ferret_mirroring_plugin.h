#ifndef FLUTTER_PLUGIN_FERRET_MIRRORING_PLUGIN_H_
#define FLUTTER_PLUGIN_FERRET_MIRRORING_PLUGIN_H_

#include <flutter/plugin_registrar_windows.h>
#include <flutter/texture_registrar.h>

#include <map>
#include <memory>
#include <string>
#include <vector>

#include "../native/decoder_session.h"
#include "../native/picture_store.h"
#include "main_thread.h"
#include "messages.g.h"

namespace ferret_mirroring {

// Decodes mirrored screens with Media Foundation, each into a Flutter
// texture of its own.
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
  // What one texture needs until Flutter has let go of it.
  struct Picture {
    PictureStore store;
    FlutterDesktopPixelBuffer buffer = {};
    std::unique_ptr<flutter::TextureVariant> texture;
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
  void CloseDecoder(int64_t texture_id);

  MainThread main_thread_;
  flutter::TextureRegistrar* textures_;
  std::unique_ptr<MirrorDecoderFlutterApi> flutter_api_;
  std::map<int64_t, Decoding> decoders_;
  int generation_ = 0;
};

}  // namespace ferret_mirroring

#endif  // FLUTTER_PLUGIN_FERRET_MIRRORING_PLUGIN_H_
