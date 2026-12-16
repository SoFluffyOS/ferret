// H.264 through the system's FFmpeg (libavcodec 58 to 62), in software.
// Only the start of AVPacket and AVFrame is read, which has stayed the
// same across those versions, so building needs no FFmpeg headers.

#include <glib.h>

#include <cstdint>
#include <cstring>
#include <memory>
#include <mutex>
#include <optional>
#include <string>

#include "../retrying_loader.h"
#include "linux_backends.h"
#include "system_library.h"

namespace ferret_mirroring {

namespace {

struct AvPacketStart {
  void* buf;
  int64_t pts;
  int64_t dts;
  uint8_t* data;
  int size;
};

struct AvFrameStart {
  uint8_t* data[8];
  int linesize[8];
  uint8_t** extended_data;
  int width;
  int height;
  int nb_samples;
  int format;
};

// AVFrame.pts sits here in libavutil 56 to 60.
constexpr size_t kFramePtsOffset = 136;

constexpr int kPixelFormatYuv420p = 0;
constexpr int kPixelFormatYuvj420p = 12;
constexpr int kPixelFormatNv12 = 23;
constexpr int kErrorAgain = -11;
// AVERROR_EOF: FFERRTAG('E', 'O', 'F', ' ').
constexpr int kErrorEof = -541478725;

struct Av {
  void* (*find_decoder_by_name)(const char*);
  void* (*alloc_context3)(const void*);
  int (*open2)(void*, const void*, void**);
  void (*free_context)(void**);
  int (*send_packet)(void*, const void*);
  int (*receive_frame)(void*, void*);
  void* (*packet_alloc)();
  void (*packet_free)(void**);
  int (*new_packet)(void*, int);
  void (*packet_unref)(void*);
  void* (*frame_alloc)();
  void (*frame_free)(void**);
  void (*frame_unref)(void*);
  int (*dict_set)(void**, const char*, const char*, int);
  void (*dict_free)(void**);
  void* (*dict_get)(const void*, const char*, const void*, int);
  std::string library;
};

// Finds FFmpeg's functions. Runs under the loader's lock.
bool LoadAvInto(Av& av) {
  static std::unique_ptr<SystemLibrary> library;

  library = std::make_unique<SystemLibrary>(std::initializer_list<const char*>{
      "libavcodec.so.62", "libavcodec.so.61", "libavcodec.so.60",
      "libavcodec.so.59", "libavcodec.so.58"});
  const SystemLibrary& codec = *library;
  // libavutil's functions come through libavcodec, which loaded the
  // version it was built with.
  const bool found = codec.loaded() &&
          codec.Find("avcodec_find_decoder_by_name",
                     &av.find_decoder_by_name) &&
          codec.Find("avcodec_alloc_context3", &av.alloc_context3) &&
          codec.Find("avcodec_open2", &av.open2) &&
          codec.Find("avcodec_free_context", &av.free_context) &&
          codec.Find("avcodec_send_packet", &av.send_packet) &&
          codec.Find("avcodec_receive_frame", &av.receive_frame) &&
          codec.Find("av_packet_alloc", &av.packet_alloc) &&
          codec.Find("av_packet_free", &av.packet_free) &&
          codec.Find("av_new_packet", &av.new_packet) &&
          codec.Find("av_packet_unref", &av.packet_unref) &&
          codec.Find("av_frame_alloc", &av.frame_alloc) &&
          codec.Find("av_frame_free", &av.frame_free) &&
          codec.Find("av_frame_unref", &av.frame_unref) &&
          codec.Find("av_dict_set", &av.dict_set) &&
          codec.Find("av_dict_free", &av.dict_free) &&
          codec.Find("av_dict_get", &av.dict_get);
  av.library = codec.name();
  return found;
}

// FFmpeg, or null when this system hasn't it yet.
const Av* LoadAv() {
  static RetryingLoader<Av> loader(LoadAvInto);
  return loader.Get();
}

// FFmpeg's own H.264 decoder, or Cisco's OpenH264 where FFmpeg was built
// without it, as Fedora's is.
const void* FindDecoder(const Av& av, std::string* name) {
  for (const char* candidate : {"h264", "libopenh264"}) {
    const void* codec = av.find_decoder_by_name(candidate);
    if (codec != nullptr) {
      *name = candidate;
      return codec;
    }
  }
  return nullptr;
}

class LibavcodecBackend : public DecoderBackend {
 public:
  explicit LibavcodecBackend(const Av& av) : av_(av) {}

  ~LibavcodecBackend() override {
    if (frame_ != nullptr) {
      av_.frame_free(&frame_);
    }
    if (packet_ != nullptr) {
      av_.packet_free(&packet_);
    }
    if (context_ != nullptr) {
      av_.free_context(&context_);
    }
  }

  bool Open(const Bytes& sps, const Bytes& pps, std::string* error) override {
    (void)sps;
    (void)pps;
    std::string name;
    const void* codec = FindDecoder(av_, &name);
    if (codec == nullptr) {
      *error = av_.library + " has no H.264 decoder";
      return false;
    }

    context_ = av_.alloc_context3(codec);
    packet_ = av_.packet_alloc();
    frame_ = av_.frame_alloc();
    if (context_ == nullptr || packet_ == nullptr || frame_ == nullptr) {
      *error = "out of memory";
      return false;
    }

    // Each picture as soon as it is decoded: slices on several threads
    // instead of whole frames, which would hold pictures back.
    // A picture bigger than Ferret would show is refused before FFmpeg
    // allocates it.
    const std::string max_pixels = std::to_string(
        static_cast<int64_t>(PictureStore::kMaxSide) * PictureStore::kMaxSide);
    void* options = nullptr;
    const bool set = av_.dict_set(&options, "flags", "low_delay", 0) >= 0 &&
                     av_.dict_set(&options, "threads", "auto", 0) >= 0 &&
                     av_.dict_set(&options, "thread_type", "slice", 0) >= 0 &&
                     av_.dict_set(&options, "max_pixels", max_pixels.c_str(),
                                  0) >= 0;
    if (!set) {
      av_.dict_free(&options);
      *error = "av_dict_set failed";
      return false;
    }

    const int opened = av_.open2(context_, codec, &options);
    // avcodec_open2 leaves the options it didn't take: the picture cap
    // must have been taken.
    const bool capped =
        av_.dict_get(options, "max_pixels", nullptr, 0) == nullptr;
    av_.dict_free(&options);
    if (opened < 0) {
      *error = "avcodec_open2 failed (" + std::to_string(opened) + ")";
      return false;
    }

    if (!capped) {
      *error = av_.library + " didn't take max_pixels";
      return false;
    }

    return true;
  }

  DecodeResult Decode(const Bytes& access_unit, int64_t pts_us,
                      PictureSink& sink) override {
    if (access_unit.empty()) {
      return DecodeResult::kOk;
    }

    if (av_.new_packet(packet_, static_cast<int>(access_unit.size())) < 0) {
      return DecodeResult::kFailed;
    }

    auto* packet = static_cast<AvPacketStart*>(packet_);
    std::memcpy(packet->data, access_unit.data(), access_unit.size());
    packet->pts = pts_us;
    const int sent = av_.send_packet(context_, packet_);
    av_.packet_unref(packet_);
    if (sent < 0 && sent != kErrorAgain) {
      return DecodeResult::kFailed;
    }

    while (true) {
      const int received = av_.receive_frame(context_, frame_);
      if (received == kErrorAgain || received == kErrorEof) {
        return DecodeResult::kOk;
      }
      if (received < 0) {
        return DecodeResult::kFailed;
      }

      Show(sink);
      av_.frame_unref(frame_);
    }
  }

 private:
  void Show(PictureSink& sink) {
    const auto* frame = static_cast<const AvFrameStart*>(frame_);
    DecodedImage image;
    switch (frame->format) {
      case kPixelFormatYuv420p:
        image.layout = PixelLayout::kI420;
        break;
      case kPixelFormatYuvj420p:
        image.layout = PixelLayout::kI420;
        image.full_range = true;
        break;
      case kPixelFormatNv12:
        image.layout = PixelLayout::kNv12;
        break;
      default:
        g_warning("ferret_mirroring: libavcodec gave pixel format %d",
                  frame->format);
        return;
    }

    int64_t pts = 0;
    std::memcpy(&pts, reinterpret_cast<const uint8_t*>(frame_) + kFramePtsOffset,
                sizeof(pts));
    for (int plane = 0; plane < 3; plane++) {
      image.planes[plane] = frame->data[plane];
      image.strides[plane] = frame->linesize[plane];
    }
    image.width = frame->width;
    image.height = frame->height;
    image.pts_us = pts;
    sink.OnImage(image);
  }

  const Av& av_;
  void* context_ = nullptr;
  void* packet_ = nullptr;
  void* frame_ = nullptr;
};

}  // namespace

BackendFactory LibavcodecFactory() {
  return {
      "libavcodec",
      []() -> std::optional<std::string> {
        const Av* av = LoadAv();
        std::string name;
        if (av == nullptr || FindDecoder(*av, &name) == nullptr) {
          return std::nullopt;
        }
        return av->library + " (" + name + ")";
      },
      []() -> std::unique_ptr<DecoderBackend> {
        const Av* av = LoadAv();
        std::string name;
        if (av == nullptr || FindDecoder(*av, &name) == nullptr) {
          return nullptr;
        }
        return std::make_unique<LibavcodecBackend>(*av);
      },
  };
}

}  // namespace ferret_mirroring
