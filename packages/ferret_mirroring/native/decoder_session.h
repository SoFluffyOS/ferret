// Decodes one mirrored screen on a thread of its own, with the first
// backend that works, and moves on to the next when one breaks.

#ifndef FERRET_MIRRORING_DECODER_SESSION_H_
#define FERRET_MIRRORING_DECODER_SESSION_H_

#include <atomic>
#include <chrono>
#include <condition_variable>
#include <deque>
#include <functional>
#include <memory>
#include <mutex>
#include <optional>
#include <set>
#include <string>
#include <thread>
#include <vector>

#include "annex_b.h"
#include "decoder_backend.h"
#include "picture_store.h"

namespace ferret_mirroring {

enum class ConfigureResult {
  kReady,
  // No backend's libraries are on this computer.
  kNoDecoder,
  // Some are, but none took these parameter sets, or all of them broke.
  kRefused,
  // A newer configuration came before this one was set up, and takes its
  // place.
  kSuperseded,
};

// Status codes [Callbacks::on_error] reports.
constexpr int kErrorDecodeFailed = 1;
constexpr int kErrorFellBehind = 2;
constexpr int kErrorNoBackendLeft = 3;

class DecoderSession : private PictureSink {
 public:
  using Clock = std::chrono::steady_clock;

  struct Callbacks {
    // A picture is in the store. Runs on a decoding thread.
    std::function<void(int64_t pts_us, int width, int height)> on_picture;

    // A frame couldn't be decoded; the next one shown is a keyframe.
    std::function<void(int status)> on_error;

    // Which backend decodes from now on, for the log.
    std::function<void(const std::string& id)> on_backend;
  };

  using ConfigureDone =
      std::function<void(ConfigureResult result, const std::string& detail)>;

  // A backend that took a keyframe and shows nothing this long after is
  // taken for broken, as is one that holds frames without progress.
  static constexpr std::chrono::milliseconds kStallTimeout{2000};

  // Frames a backend with a thread of its own may hold before the session
  // waits for it.
  static constexpr size_t kMaxPending = 8;

  // Bytes of frames waiting to be decoded at which they are dropped, up
  // to the next keyframe. Below it, frames are all decoded, and only the
  // newest picture is shown.
  static constexpr size_t kMaxQueuedBytes = 32u << 20;

  // Bytes kept since the last keyframe, to replay into the next backend.
  static constexpr size_t kMaxReplayedBytes = 32u << 20;

  // While behind, a picture still shows this often, so the screen moves.
  static constexpr std::chrono::milliseconds kShowEvery{100};

  // How often a backend holding frames is checked for a stall while no
  // new frame comes.
  static constexpr std::chrono::milliseconds kStallCheckEvery{250};

  DecoderSession(std::vector<BackendFactory> factories, PictureOutput* store,
                 Callbacks callbacks);
  ~DecoderSession() override;

  DecoderSession(const DecoderSession&) = delete;
  DecoderSession& operator=(const DecoderSession&) = delete;

  // Sets up for a stream with these parameter sets, trying each backend
  // in order, on the decoding thread. [done] runs there too, unless the
  // session closes first. One that waits with nothing queued after it is
  // replaced by the next, which answers it kSuperseded: configurations
  // never pile up.
  void ConfigureAsync(const Bytes& sps, const Bytes& pps, ConfigureDone done);

  // The same, waiting for the answer. [detail] says why, when the result
  // isn't kReady.
  ConfigureResult Configure(const Bytes& sps, const Bytes& pps,
                            std::string* detail);

  // Queues one Annex-B access unit.
  void Decode(const uint8_t* data, size_t size, int64_t pts_us, bool keyframe);

  // The backend decoding now, empty when none is.
  std::string backend();

  // The session is closing: nothing more is decoded. For tests.
  bool closing() const { return stopping_flag_; }

 private:
  struct Frame {
    Bytes data;
    int64_t pts_us;
    bool keyframe;
  };

  // A configuration waiting for the decoding thread.
  struct PendingConfigure {
    Bytes sps;
    Bytes pps;
    std::shared_ptr<ConfigureDone> done;
  };

  void Run();
  void Post(std::function<void()> task);
  void RunConfigure(const std::shared_ptr<PendingConfigure>& pending);
  static size_t BytesOf(const PendingConfigure& pending);
  ConfigureResult OpenFrom(size_t first, std::string* detail);
  void DecodeNow(const Frame& frame);

  // Hands [frame] to the backend once it has room. False when the backend
  // broke or stalled.
  bool Feed(const Frame& frame, DecodeResult* result);
  bool Stalled(Clock::time_point now) const;
  void FailOver();
  void OnImage(const DecodedImage& image) override;

  std::vector<BackendFactory> factories_;
  PictureOutput* store_;
  Callbacks callbacks_;

  std::mutex mutex_;
  std::condition_variable wake_;
  std::deque<std::function<void()>> tasks_;
  size_t queued_bytes_ = 0;
  std::atomic<size_t> queued_frames_{0};
  bool stopping_ = false;
  std::atomic<bool> stopping_flag_{false};
  bool dropping_ = false;
  std::string backend_id_;
  std::vector<std::shared_ptr<ConfigureDone>> waiting_configures_;

  // The configuration last in the queue, while nothing is queued after it
  // and it hasn't started: the next one takes its place.
  std::shared_ptr<PendingConfigure> last_configure_;

  // Only the decoding thread touches these.
  std::unique_ptr<DecoderBackend> backend_;
  size_t backend_index_ = 0;
  std::set<size_t> broken_;
  Bytes sps_;
  Bytes pps_;
  bool needs_keyframe_ = true;
  std::optional<Clock::time_point> keyframe_fed_at_;

  // When the backend last went from holding nothing to holding a frame.
  Clock::time_point busy_since_;
  int fed_after_keyframe_ = 0;
  std::vector<Frame> since_keyframe_;
  size_t since_keyframe_bytes_ = 0;
  bool since_keyframe_complete_ = false;

  // Pictures out of the backend, shown or not, and when the last came.
  std::atomic<int> decoded_{0};
  std::atomic<int64_t> last_decoded_ns_{0};
  std::atomic<int64_t> last_shown_ns_{0};

  // What the SPS says of its colours, for decoders that don't: H.264's
  // matrix_coefficients, and the full range flag (-1 when unsaid).
  std::atomic<int> sps_matrix_{0};
  std::atomic<int> sps_range_{-1};
  std::thread thread_;
};

}  // namespace ferret_mirroring

#endif  // FERRET_MIRRORING_DECODER_SESSION_H_
