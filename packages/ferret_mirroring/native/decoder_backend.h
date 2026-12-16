// One way to decode H.264 on this computer, and the order they are tried.

#ifndef FERRET_MIRRORING_DECODER_BACKEND_H_
#define FERRET_MIRRORING_DECODER_BACKEND_H_

#include <chrono>
#include <cstddef>
#include <functional>
#include <memory>
#include <optional>
#include <string>
#include <vector>

#include "annex_b.h"
#include "picture_store.h"

namespace ferret_mirroring {

// Where a backend hands its pictures. May be called on any thread, such as
// a GStreamer streaming thread, but never twice at the same time.
class PictureSink {
 public:
  virtual ~PictureSink() = default;
  virtual void OnImage(const DecodedImage& image) = 0;
};

enum class DecodeResult {
  // Taken. Pictures may follow now or later.
  kOk,
  // This access unit couldn't be decoded: wait for the next keyframe.
  kFailed,
  // The backend stopped working and won't decode anything more.
  kBroken,
};

// Every call comes from the same thread, the session's own.
class DecoderBackend {
 public:
  virtual ~DecoderBackend() = default;

  // Sets up for a stream with these parameter sets (without start codes).
  // False, with why in [error], when this backend can't decode it.
  virtual bool Open(const Bytes& sps, const Bytes& pps, std::string* error) = 0;

  // Decodes one Annex-B access unit. A keyframe carries its parameter
  // sets in front.
  virtual DecodeResult Decode(const Bytes& access_unit, int64_t pts_us,
                              PictureSink& sink) = 0;

  // Frames taken and not decoded yet, for a backend that decodes on a
  // thread of its own. One that decodes inside Decode holds none.
  virtual size_t Pending() const { return 0; }

  // Waits until fewer than [limit] frames are pending, or [timeout] passed.
  virtual void WaitForRoom(size_t limit, std::chrono::milliseconds timeout) {
    (void)limit;
    (void)timeout;
  }
};

// A backend this computer may have.
struct BackendFactory {
  // Stable and short, such as `gstreamer` or `libavcodec`. Picked by name
  // with the FERRET_H264_DECODER environment variable.
  std::string id;

  // What the system has for it, such as `gstreamer (vah264dec)`, or
  // nothing when its libraries or its H.264 decoder aren't there.
  std::function<std::optional<std::string>()> probe;

  std::function<std::unique_ptr<DecoderBackend>()> create;
};

// [factories] in the order to try them. [choice] is the value of
// FERRET_H264_DECODER: empty or `auto` keeps them all, a comma-separated
// list of ids keeps those in that order, and `none` keeps none.
std::vector<BackendFactory> OrderBackends(std::vector<BackendFactory> factories,
                                          const std::string& choice);

// The factories for this platform, ordered by FERRET_H264_DECODER.
std::vector<BackendFactory> PlatformBackends();

}  // namespace ferret_mirroring

#endif  // FERRET_MIRRORING_DECODER_BACKEND_H_
