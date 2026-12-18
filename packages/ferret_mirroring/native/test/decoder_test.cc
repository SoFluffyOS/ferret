// Tests for the Windows and Linux H.264 decoding, without Flutter. From
// the package folder (packages/ferret_mirroring), on Linux or with Ninja:
//
//   cmake -S native/test -B build/native_test && cmake --build build/native_test
//   build/native_test/decoder_test test/fixtures
//
// On Windows with Visual Studio's generator, which builds into a folder
// per configuration (from a Developer PowerShell):
//
//   cmake -S native/test -B build/native_test
//   cmake --build build/native_test --config Debug
//   build/native_test/Debug/decoder_test.exe test/fixtures
//
// The fixtures are H.264 made with ffmpeg (see test/fixtures/README.md).
// They are fed the way the AirPlay and Ferret feeds deliver a stream: the
// parameter sets once, then one Annex-B access unit per frame without
// them. Every backend this computer has decodes them.

#include <algorithm>
#include <atomic>
#include <chrono>
#include <condition_variable>
#include <deque>
#include <mutex>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iterator>
#include <memory>
#include <optional>
#include <string>
#include <thread>
#include <vector>

#include "../annex_b.h"
#include "../decoder_backend.h"
#include "../decoder_session.h"
#include "../picture_store.h"
#include "../retrying_loader.h"

#ifdef _WIN32
#include "../../windows/main_thread.h"
#include "../windows/d3d_device.h"
#include "../windows/d3d_picture_output.h"
#include "../windows/windows_backends.h"
#endif

#ifdef __linux__
#include "../linux/dmabuf_picture_output.h"
#include "../linux/gbm_buffers.h"
#include "../linux/linux_backends.h"
#endif

using namespace ferret_mirroring;

namespace {

int failures = 0;

#define EXPECT(condition)                                               \
  do {                                                                  \
    if (!(condition)) {                                                 \
      std::fprintf(stderr, "  FAILED %s:%d: %s\n", __FILE__, __LINE__, \
                   #condition);                                         \
      failures++;                                                       \
    }                                                                   \
  } while (false)

struct Stream {
  Bytes sps;
  Bytes pps;
  struct Frame {
    Bytes data;
    bool keyframe;
  };
  std::vector<Frame> frames;
};

// Splits an Annex-B file made with access unit delimiters into what the
// feeds send: SPS and PPS alone, and each picture's other units.
std::optional<Stream> ReadStream(const std::string& path) {
  std::ifstream file(path, std::ios::binary);
  if (!file) {
    return std::nullopt;
  }

  const Bytes bytes((std::istreambuf_iterator<char>(file)),
                    std::istreambuf_iterator<char>());
  std::vector<std::pair<size_t, size_t>> units;
  size_t start = 0;
  bool open = false;
  for (size_t index = 0; index + 3 <= bytes.size(); index++) {
    if (bytes[index] == 0 && bytes[index + 1] == 0 && bytes[index + 2] == 1) {
      size_t end = index;
      if (end > 0 && bytes[end - 1] == 0) {
        end--;
      }
      if (open) {
        units.push_back({start, end});
      }
      start = index + 3;
      open = true;
      index += 2;
    }
  }
  if (open) {
    units.push_back({start, bytes.size()});
  }

  Stream stream;
  Stream::Frame frame{{}, false};
  auto finish = [&] {
    if (!frame.data.empty()) {
      stream.frames.push_back(frame);
    }
    frame = {{}, false};
  };
  for (auto [from, to] : units) {
    const int type = bytes[from] & 0x1f;
    const Bytes unit(bytes.begin() + from, bytes.begin() + to);
    if (type == 9) {
      finish();
      continue;
    }
    if (type == kNalSps) {
      stream.sps = unit;
      continue;
    }
    if (type == kNalPps) {
      stream.pps = unit;
      continue;
    }
    if (type == kNalIdrSlice) {
      frame.keyframe = true;
    }
    frame.data.insert(frame.data.end(), {0, 0, 0, 1});
    frame.data.insert(frame.data.end(), unit.begin(), unit.end());
  }
  finish();
  return stream;
}

struct Rgb {
  int r;
  int g;
  int b;
};

Rgb PixelAt(const std::vector<uint8_t>& rgba, int width, int x, int y) {
  const size_t at = (static_cast<size_t>(y) * width + x) * 4;
  return {rgba[at], rgba[at + 1], rgba[at + 2]};
}

bool Near(Rgb actual, Rgb expected) {
  const int tolerance = 24;
  return std::abs(actual.r - expected.r) <= tolerance &&
         std::abs(actual.g - expected.g) <= tolerance &&
         std::abs(actual.b - expected.b) <= tolerance;
}

void TestAnnexB() {
  std::puts("annex B");
  const Bytes sps = {0x67, 1, 2};
  const Bytes pps = {0x68, 3};
  const Bytes idr = {0, 0, 0, 1, 0x65, 9, 9};
  const Bytes inter = {0, 0, 0, 1, 0x41, 9};

  const Bytes keyframe =
      WithParameterSets(sps, pps, idr.data(), idr.size(), true);
  EXPECT((keyframe == Bytes{0, 0, 0, 1, 0x67, 1, 2, 0, 0, 0, 1, 0x68, 3, 0,
                            0, 0, 1, 0x65, 9, 9}));
  EXPECT(WithParameterSets(sps, pps, inter.data(), inter.size(), false) ==
         inter);
  EXPECT(WithParameterSets(sps, pps, keyframe.data(), keyframe.size(), true) ==
         keyframe);
  EXPECT(ContainsNal(idr.data(), idr.size(), kNalIdrSlice));
  EXPECT(!ContainsNal(inter.data(), inter.size(), kNalIdrSlice));

  // A keyframe with its own SPS but no PPS gets both in front, its own
  // SPS after them.
  const Bytes sps_only = {0, 0, 0, 1, 0x67, 7, 0, 0, 0, 1, 0x65, 9};
  EXPECT((WithParameterSets(sps, pps, sps_only.data(), sps_only.size(),
                            true) == Bytes{0, 0, 0, 1, 0x67, 1, 2, 0, 0, 0, 1,
                                           0x68, 3, 0, 0, 0, 1, 0x67, 7, 0,
                                           0, 0, 1, 0x65, 9}));
}

void TestConversion() {
  std::puts("conversion");
  // BT.601 limited red, green, blue and white, one per 2x2 block.
  const uint8_t y_plane[] = {81, 81, 145, 145, 81, 81, 145, 145,
                             41, 41, 235, 235, 41, 41, 235, 235};
  const uint8_t u_plane[] = {90, 54, 240, 128};
  const uint8_t v_plane[] = {240, 34, 110, 128};
  DecodedImage image;
  image.layout = PixelLayout::kI420;
  image.planes[0] = y_plane;
  image.planes[1] = u_plane;
  image.planes[2] = v_plane;
  image.strides[0] = 4;
  image.strides[1] = 2;
  image.strides[2] = 2;
  image.width = 4;
  image.height = 4;
  std::vector<uint8_t> rgba(4 * 4 * 4);
  EXPECT(ConvertToRgba(image, rgba.data()));
  EXPECT(Near(PixelAt(rgba, 4, 0, 0), {255, 0, 0}));
  EXPECT(Near(PixelAt(rgba, 4, 3, 1), {0, 255, 0}));
  EXPECT(Near(PixelAt(rgba, 4, 1, 3), {0, 0, 255}));
  EXPECT(Near(PixelAt(rgba, 4, 2, 2), {255, 255, 255}));
  EXPECT(rgba[3] == 255);

  const uint8_t uv_plane[] = {90, 240, 54, 34, 240, 110, 128, 128};
  image.layout = PixelLayout::kNv12;
  image.planes[1] = uv_plane;
  image.planes[2] = nullptr;
  image.strides[1] = 4;
  std::vector<uint8_t> from_nv12(4 * 4 * 4);
  EXPECT(ConvertToRgba(image, from_nv12.data()));
  EXPECT(from_nv12 == rgba);
}

void TestPictureStore() {
  std::puts("picture store");
  PictureStore store;
  uint32_t width = 0;
  uint32_t height = 0;
  EXPECT(store.Acquire(&width, &height) == nullptr);

  const uint8_t pixels[] = {1, 2, 3, 4, 5, 6, 7, 8};
  DecodedImage image;
  image.layout = PixelLayout::kRgba;
  image.planes[0] = pixels;
  image.strides[0] = 8;
  image.width = 2;
  image.height = 1;
  EXPECT(store.Put(image));
  const uint8_t* first = store.Acquire(&width, &height);
  EXPECT(first != nullptr && width == 2 && height == 1 && first[4] == 5);

  // The buffer being read stays as it was while new pictures arrive.
  const uint8_t other[] = {9, 9, 9, 9, 9, 9, 9, 9};
  image.planes[0] = other;
  EXPECT(store.Put(image));
  EXPECT(store.Put(image));
  EXPECT(first[0] == 1);
  EXPECT(store.Acquire(&width, &height)[0] == 9);

  std::vector<uint8_t> copy;
  int copy_width = 0;
  int copy_height = 0;
  EXPECT(store.Snapshot(&copy, &copy_width, &copy_height));
  EXPECT(copy.size() == 8 && copy[0] == 9);
  store.Clear();
  EXPECT(store.Acquire(&width, &height) == nullptr);
  EXPECT(!store.Snapshot(&copy, &copy_width, &copy_height));
}

BackendFactory Fake(const std::string& id, bool present,
                    std::function<std::unique_ptr<DecoderBackend>()> make) {
  return {id,
          [present, id]() -> std::optional<std::string> {
            if (!present) {
              return std::nullopt;
            }
            return id;
          },
          [present, make]() -> std::unique_ptr<DecoderBackend> {
            if (!present) {
              return nullptr;
            }
            return make();
          }};
}

// Decodes every frame into a 2x2 grey picture, or breaks when told to.
class FakeBackend : public DecoderBackend {
 public:
  FakeBackend(bool opens, DecodeResult result, std::atomic<int>* decoded)
      : opens_(opens), result_(result), decoded_(decoded) {}

  bool Open(const Bytes&, const Bytes&, std::string* error) override {
    if (!opens_) {
      *error = "refused";
    }
    return opens_;
  }

  DecodeResult Decode(const Bytes& access_unit, int64_t pts_us,
                      PictureSink& sink) override {
    (*decoded_)++;
    if (result_ != DecodeResult::kOk) {
      return result_;
    }
    if (ContainsNal(access_unit.data(), access_unit.size(), kNalIdrSlice)) {
      saw_keyframe_ = true;
    }
    if (!saw_keyframe_) {
      return DecodeResult::kFailed;
    }

    const uint8_t pixels[16] = {};
    DecodedImage image;
    image.layout = PixelLayout::kRgba;
    image.planes[0] = pixels;
    image.strides[0] = 8;
    image.width = 2;
    image.height = 2;
    image.pts_us = pts_us;
    sink.OnImage(image);
    return DecodeResult::kOk;
  }

 private:
  bool opens_;
  DecodeResult result_;
  std::atomic<int>* decoded_;
  bool saw_keyframe_ = false;
};

void WaitFor(const std::function<bool()>& done) {
  for (int tries = 0; tries < 500 && !done(); tries++) {
    std::this_thread::sleep_for(std::chrono::milliseconds(10));
  }
}

void TestOrder() {
  std::puts("order");
  std::atomic<int> decoded{0};
  auto make = [&] {
    return std::make_unique<FakeBackend>(true, DecodeResult::kOk, &decoded);
  };
  const std::vector<BackendFactory> all = {
      Fake("gstreamer", true, make), Fake("gstreamer-software", true, make),
      Fake("libavcodec", true, make)};
  auto ids = [](const std::vector<BackendFactory>& factories) {
    std::string joined;
    for (const BackendFactory& factory : factories) {
      joined += factory.id + ";";
    }
    return joined;
  };
  EXPECT(ids(OrderBackends(all, "")) ==
         "gstreamer;gstreamer-software;libavcodec;");
  EXPECT(ids(OrderBackends(all, "auto")) ==
         "gstreamer;gstreamer-software;libavcodec;");
  EXPECT(ids(OrderBackends(all, "libavcodec,gstreamer")) ==
         "libavcodec;gstreamer;");
  EXPECT(ids(OrderBackends(all, "none")).empty());
  // A name this platform hasn't, such as a Linux decoder on Windows,
  // takes nothing away.
  EXPECT(ids(OrderBackends(all, "vdpau")) ==
         "gstreamer;gstreamer-software;libavcodec;");
  EXPECT(ids(OrderBackends(all, "vdpau,libavcodec")) == "libavcodec;");
}

const Bytes kSps = {0x67, 0x64, 0, 0x1e};
const Bytes kPps = {0x68, 0xee};
const Bytes kKeyframe = {0, 0, 0, 1, 0x65, 1};
const Bytes kInter = {0, 0, 0, 1, 0x41, 1};

void TestSession() {
  std::puts("session");
  std::atomic<int> decoded{0};
  std::atomic<int> pictures{0};
  std::atomic<int> errors{0};
  std::vector<std::string> used;
  std::mutex used_mutex;
  auto callbacks = [&] {
    DecoderSession::Callbacks callbacks;
    callbacks.on_picture = [&](int64_t, int, int) { pictures++; };
    callbacks.on_error = [&](int) { errors++; };
    callbacks.on_backend = [&](const std::string& id) {
      std::lock_guard<std::mutex> lock(used_mutex);
      used.push_back(id);
    };
    return callbacks;
  };
  auto backend = [&](bool opens, DecodeResult result) {
    return [&decoded, opens, result] {
      return std::make_unique<FakeBackend>(opens, result, &decoded);
    };
  };

  {
    PictureStore store;
    DecoderSession session({Fake("missing", false, backend(true, DecodeResult::kOk))},
                           &store, callbacks());
    std::string detail;
    EXPECT(session.Configure(kSps, kPps, &detail) ==
           ConfigureResult::kNoDecoder);
  }

  {
    PictureStore store;
    DecoderSession session({Fake("refuses", true, backend(false, DecodeResult::kOk))},
                           &store, callbacks());
    std::string detail;
    EXPECT(session.Configure(kSps, kPps, &detail) == ConfigureResult::kRefused);
    EXPECT(detail.find("refused") != std::string::npos);
  }

  {
    // The first backend breaks on its first frame: the second gets the
    // keyframe again, and shows it.
    PictureStore store;
    used.clear();
    pictures = 0;
    DecoderSession session(
        {Fake("missing", false, backend(true, DecodeResult::kOk)),
         Fake("breaks", true, backend(true, DecodeResult::kBroken)),
         Fake("refuses", true, backend(false, DecodeResult::kOk)),
         Fake("works", true, backend(true, DecodeResult::kOk))},
        &store, callbacks());
    std::string detail;
    EXPECT(session.Configure(kSps, kPps, &detail) == ConfigureResult::kReady);
    EXPECT(session.backend() == "breaks");
    session.Decode(kKeyframe.data(), kKeyframe.size(), 1, true);
    session.Decode(kInter.data(), kInter.size(), 2, false);
    WaitFor([&] { return pictures >= 2; });
    EXPECT(pictures == 2);
    EXPECT(session.backend() == "works");
    std::lock_guard<std::mutex> lock(used_mutex);
    EXPECT(used.size() == 2 && used[0] == "breaks" && used[1] == "works");
  }

  {
    // Frames before the first keyframe wait for it.
    PictureStore store;
    decoded = 0;
    pictures = 0;
    DecoderSession session({Fake("works", true, backend(true, DecodeResult::kOk))},
                           &store, callbacks());
    std::string detail;
    EXPECT(session.Configure(kSps, kPps, &detail) == ConfigureResult::kReady);
    session.Decode(kInter.data(), kInter.size(), 1, false);
    session.Decode(kKeyframe.data(), kKeyframe.size(), 2, true);
    WaitFor([&] { return pictures >= 1; });
    EXPECT(decoded == 1);
    EXPECT(pictures == 1);
  }

  {
    // With no backend left, the error says so.
    PictureStore store;
    errors = 0;
    DecoderSession session({Fake("breaks", true, backend(true, DecodeResult::kBroken))},
                           &store, callbacks());
    std::string detail;
    EXPECT(session.Configure(kSps, kPps, &detail) == ConfigureResult::kReady);
    session.Decode(kKeyframe.data(), kKeyframe.size(), 1, true);
    WaitFor([&] { return errors >= 1; });
    EXPECT(errors == 1);
    EXPECT(session.backend().empty());
  }
}


void TestSpsColor() {
  std::puts("sps colour");
  // x264, High, BT.709 full range: emulation prevention in the middle.
  const Bytes bt709_full = {0x67, 0x64, 0x00, 0x0a, 0xac, 0xd9, 0x44, 0x26,
                            0xc0, 0x5b, 0x81, 0x01, 0x00, 0xa0, 0x00, 0x00,
                            0x03, 0x00, 0x20, 0x00, 0x00, 0x07, 0x81, 0xe2,
                            0x44, 0xb2, 0xc0};
  const SpsColor high = ReadSpsColor(bt709_full);
  EXPECT(high.matrix == 1);
  EXPECT(high.has_range && high.full_range);

  // x264, Baseline, SMPTE 170M (BT.601) limited range.
  const Bytes bt601 = {0x67, 0x42, 0xc0, 0x0a, 0xd9, 0x04, 0x26, 0xc0, 0x5a,
                       0x81, 0x01, 0x03, 0x20, 0x00, 0x00, 0x03, 0x00, 0x20,
                       0x00, 0x00, 0x07, 0x81, 0xe2, 0x44, 0xc9};
  const SpsColor baseline = ReadSpsColor(bt601);
  EXPECT(baseline.matrix == 6);
  EXPECT(baseline.has_range && !baseline.full_range);

  // No VUI colour, a cut SPS, and not an SPS at all say nothing.
  EXPECT(ReadSpsColor({0x67, 0x64, 0, 0x1e}).matrix == 0);
  EXPECT(!ReadSpsColor(Bytes(bt709_full.begin(), bt709_full.begin() + 12))
              .has_range);
  EXPECT(!ReadSpsColor({0x68, 0xee, 0x3c, 0x80}).has_range);
}

void TestRetryingLoader() {
  std::puts("retrying loader");
  struct Library {
    int value = 0;
  };
  int attempts = 0;
  bool installed = false;
  RetryingLoader<Library> loader([&](Library& library) {
    attempts++;
    library.value = 7;
    return installed;
  });

  EXPECT(loader.Get() == nullptr);
  EXPECT(loader.Get() == nullptr);
  EXPECT(attempts == 2);

  // Installed while Ferret runs: the next call finds it, and keeps it.
  installed = true;
  const Library* library = loader.Get();
  EXPECT(library != nullptr && library->value == 7);
  installed = false;
  EXPECT(loader.Get() == library);
  EXPECT(attempts == 3);
}

// Decodes on a thread of its own, like GStreamer: each frame comes out
// as a picture [delay] after it went in, the first not before [start].
class AsyncFakeBackend : public DecoderBackend {
 public:
  AsyncFakeBackend(std::chrono::milliseconds start,
                   std::chrono::milliseconds delay, bool shows,
                   std::atomic<int>* taken)
      : start_(start), delay_(delay), shows_(shows), taken_(taken) {
    thread_ = std::thread([this] { Run(); });
  }

  ~AsyncFakeBackend() override {
    {
      std::lock_guard<std::mutex> lock(mutex_);
      stopping_ = true;
    }
    wake_.notify_all();
    thread_.join();
  }

  bool Open(const Bytes&, const Bytes&, std::string*) override {
    opened_ = std::chrono::steady_clock::now();
    return true;
  }

  DecodeResult Decode(const Bytes&, int64_t pts_us,
                      PictureSink& sink) override {
    (*taken_)++;
    std::lock_guard<std::mutex> lock(mutex_);
    sink_ = &sink;
    frames_.push_back(pts_us);
    wake_.notify_all();
    return DecodeResult::kOk;
  }

  size_t Pending() const override {
    std::lock_guard<std::mutex> lock(mutex_);
    return frames_.size();
  }

  void WaitForRoom(size_t limit, std::chrono::milliseconds timeout) override {
    std::unique_lock<std::mutex> lock(mutex_);
    room_.wait_for(lock, timeout, [&] { return frames_.size() < limit; });
  }

 private:
  void Run() {
    std::unique_lock<std::mutex> lock(mutex_);
    while (true) {
      // Lets go of the lock each time, so Pending and Decode get it.
      wake_.wait_for(lock, std::chrono::milliseconds(2));
      if (stopping_) {
        return;
      }
      if (frames_.empty() || !shows_ ||
          std::chrono::steady_clock::now() < opened_ + start_) {
        continue;
      }

      lock.unlock();
      std::this_thread::sleep_for(delay_);
      lock.lock();
      const int64_t pts = frames_.front();
      frames_.pop_front();
      room_.notify_all();
      const uint8_t pixels[16] = {};
      DecodedImage image;
      image.layout = PixelLayout::kRgba;
      image.planes[0] = pixels;
      image.strides[0] = 8;
      image.width = 2;
      image.height = 2;
      image.pts_us = pts;
      image.backlog = static_cast<int>(frames_.size());
      PictureSink* sink = sink_;
      lock.unlock();
      sink->OnImage(image);
      lock.lock();
    }
  }

  std::chrono::milliseconds start_;
  std::chrono::milliseconds delay_;
  bool shows_;
  std::atomic<int>* taken_;
  std::chrono::steady_clock::time_point opened_;
  mutable std::mutex mutex_;
  std::condition_variable wake_;
  std::condition_variable room_;
  std::deque<int64_t> frames_;
  PictureSink* sink_ = nullptr;
  bool stopping_ = false;
  std::thread thread_;
};

// Decodes inside Decode, taking [delay] for each frame, and says how big
// its pictures are.
class SlowFakeBackend : public DecoderBackend {
 public:
  SlowFakeBackend(std::chrono::milliseconds delay, int width, int height,
                  std::atomic<int>* taken)
      : delay_(delay), width_(width), height_(height), taken_(taken) {}

  bool Open(const Bytes&, const Bytes&, std::string*) override { return true; }

  DecodeResult Decode(const Bytes&, int64_t pts_us,
                      PictureSink& sink) override {
    (*taken_)++;
    std::this_thread::sleep_for(delay_);
    std::vector<uint8_t> pixels(4);
    DecodedImage image;
    image.layout = PixelLayout::kRgba;
    image.planes[0] = pixels.data();
    image.strides[0] = 0;
    image.width = width_;
    image.height = height_;
    image.pts_us = pts_us;
    if (width_ <= 2) {
      image.strides[0] = 4 * width_;
      pixels.resize(static_cast<size_t>(width_) * height_ * 4);
      image.planes[0] = pixels.data();
    }
    sink.OnImage(image);
    return DecodeResult::kOk;
  }

 private:
  std::chrono::milliseconds delay_;
  int width_;
  int height_;
  std::atomic<int>* taken_;
};

struct Counts {
  std::atomic<int> pictures{0};
  std::atomic<int64_t> last_pts{-1};
  std::atomic<int> fell_behind{0};
  std::atomic<int> failed{0};
  std::vector<std::string> backends;
  std::vector<std::chrono::steady_clock::time_point> backend_times;
  std::mutex mutex;

  DecoderSession::Callbacks callbacks() {
    DecoderSession::Callbacks callbacks;
    callbacks.on_picture = [this](int64_t pts, int, int) {
      pictures++;
      last_pts = pts;
    };
    callbacks.on_error = [this](int status) {
      if (status == kErrorFellBehind) {
        fell_behind++;
        return;
      }
      failed++;
    };
    callbacks.on_backend = [this](const std::string& id) {
      std::lock_guard<std::mutex> lock(mutex);
      backends.push_back(id);
      backend_times.push_back(std::chrono::steady_clock::now());
    };
    return callbacks;
  }
};

void TestRefusedAfterEveryBackendBroke() {
  std::puts("every backend broke");
  std::atomic<int> decoded{0};
  PictureStore store;
  Counts counts;
  DecoderSession session(
      {Fake("breaks", true,
            [&decoded] {
              return std::make_unique<FakeBackend>(true, DecodeResult::kBroken,
                                                   &decoded);
            })},
      &store, counts.callbacks());
  std::string detail;
  EXPECT(session.Configure(kSps, kPps, &detail) == ConfigureResult::kReady);
  session.Decode(kKeyframe.data(), kKeyframe.size(), 1, true);
  WaitFor([&] { return counts.failed >= 1; });

  // Turned: the decoder is there, it only broke, so nothing to install.
  EXPECT(session.Configure(kSps, kPps, &detail) == ConfigureResult::kRefused);
}

void TestStartTakesItsTime() {
  std::puts("a slow start isn't a broken backend");
  std::atomic<int> taken{0};
  PictureStore store;
  Counts counts;
  DecoderSession session(
      {Fake("slow-start", true,
            [&taken] {
              return std::make_unique<AsyncFakeBackend>(
                  std::chrono::milliseconds(300), std::chrono::milliseconds(0),
                  true, &taken);
            }),
       Fake("next", true,
            [&taken] {
              return std::make_unique<AsyncFakeBackend>(
                  std::chrono::milliseconds(0), std::chrono::milliseconds(0),
                  true, &taken);
            })},
      &store, counts.callbacks());
  std::string detail;
  EXPECT(session.Configure(kSps, kPps, &detail) == ConfigureResult::kReady);

  // A burst far faster than the backend starts, unpaced.
  for (int frame = 0; frame < 200; frame++) {
    const Bytes& data = frame == 0 ? kKeyframe : kInter;
    session.Decode(data.data(), data.size(), frame, frame == 0);
  }
  WaitFor([&] { return counts.last_pts == 199; });
  EXPECT(counts.last_pts == 199);
  EXPECT(session.backend() == "slow-start");
  EXPECT(counts.failed == 0 && counts.fell_behind == 0);
  std::lock_guard<std::mutex> lock(counts.mutex);
  EXPECT(counts.backends.size() == 1);
}

void TestSilentBackendIsLeft() {
  std::puts("a backend that never shows is left");
  std::atomic<int> taken{0};
  PictureStore store;
  Counts counts;
  DecoderSession session(
      {Fake("silent", true,
            [&taken] {
              return std::make_unique<AsyncFakeBackend>(
                  std::chrono::milliseconds(0), std::chrono::milliseconds(0),
                  false, &taken);
            }),
       Fake("works", true,
            [&taken] {
              return std::make_unique<AsyncFakeBackend>(
                  std::chrono::milliseconds(0), std::chrono::milliseconds(0),
                  true, &taken);
            })},
      &store, counts.callbacks());
  std::string detail;
  EXPECT(session.Configure(kSps, kPps, &detail) == ConfigureResult::kReady);
  const auto started = std::chrono::steady_clock::now();
  for (int frame = 0; frame < 300; frame++) {
    const Bytes& data = frame == 0 ? kKeyframe : kInter;
    session.Decode(data.data(), data.size(), frame, frame == 0);
    std::this_thread::sleep_for(std::chrono::milliseconds(10));
  }
  WaitFor([&] { return counts.last_pts == 299; });
  EXPECT(session.backend() == "works");
  EXPECT(counts.last_pts == 299);

  // Left once the stall timeout passed, not before, and not much after.
  std::lock_guard<std::mutex> lock(counts.mutex);
  EXPECT(counts.backend_times.size() == 2);
  if (counts.backend_times.size() == 2) {
    const auto waited = counts.backend_times[1] - started;
    EXPECT(waited >= DecoderSession::kStallTimeout);
    EXPECT(waited < DecoderSession::kStallTimeout + std::chrono::seconds(1));
  }
}

void TestBehindSkipsPictures() {
  std::puts("behind: every frame decoded, the newest shown");
  std::atomic<int> taken{0};
  PictureStore store;
  Counts counts;
  DecoderSession session(
      {Fake("slow", true,
            [&taken] {
              return std::make_unique<SlowFakeBackend>(
                  std::chrono::milliseconds(2), 2, 2, &taken);
            })},
      &store, counts.callbacks());
  std::string detail;
  EXPECT(session.Configure(kSps, kPps, &detail) == ConfigureResult::kReady);

  // One keyframe, then a burst much faster than the decoder: nothing is
  // dropped, so the pictures go on without another keyframe.
  for (int frame = 0; frame < 400; frame++) {
    const Bytes& data = frame == 0 ? kKeyframe : kInter;
    session.Decode(data.data(), data.size(), frame, frame == 0);
  }
  WaitFor([&] { return counts.last_pts == 399; });
  EXPECT(taken == 400);
  EXPECT(counts.last_pts == 399);
  EXPECT(counts.pictures < 400);
  EXPECT(counts.pictures > 2);
  EXPECT(counts.fell_behind == 0 && counts.failed == 0);

  // Paced again: every picture shows.
  const int before = counts.pictures;
  for (int frame = 400; frame < 410; frame++) {
    session.Decode(kInter.data(), kInter.size(), frame, false);
    std::this_thread::sleep_for(std::chrono::milliseconds(20));
  }
  WaitFor([&] { return counts.last_pts == 409; });
  EXPECT(counts.pictures - before == 10);
}

void TestMemoryCaps() {
  std::puts("memory caps");
  // Frames pile up behind a backend that takes a second each: past the
  // byte cap they are dropped, up to the next keyframe that fits.
  std::atomic<int> taken{0};
  PictureStore store;
  Counts counts;
  {
    DecoderSession session(
        {Fake("stuck", true,
              [&taken] {
                return std::make_unique<SlowFakeBackend>(
                    std::chrono::milliseconds(1000), 2, 2, &taken);
              })},
        &store, counts.callbacks());
    std::string detail;
    EXPECT(session.Configure(kSps, kPps, &detail) == ConfigureResult::kReady);
    Bytes big(1u << 20, 0);
    big[3] = 1;
    big[4] = 0x41;
    session.Decode(kKeyframe.data(), kKeyframe.size(), 0, true);
    for (int frame = 1; frame <= 100; frame++) {
      session.Decode(big.data(), big.size(), frame, false);
    }
    EXPECT(counts.fell_behind == 1);
  }
  // Closing doesn't wait for the 100 MB that never queued.
  EXPECT(taken <= 2);

  // A decoder claiming a picture over 8192 a side shows nothing, and
  // nothing that big is allocated.
  std::atomic<int> huge_taken{0};
  PictureStore huge_store;
  Counts huge;
  DecoderSession session(
      {Fake("huge", true,
            [&huge_taken] {
              return std::make_unique<SlowFakeBackend>(
                  std::chrono::milliseconds(0), 100000, 100000, &huge_taken);
            })},
      &huge_store, huge.callbacks());
  std::string detail;
  EXPECT(session.Configure(kSps, kPps, &detail) == ConfigureResult::kReady);
  session.Decode(kKeyframe.data(), kKeyframe.size(), 0, true);
  WaitFor([&] { return huge_taken >= 1; });
  std::this_thread::sleep_for(std::chrono::milliseconds(20));
  EXPECT(huge.pictures == 0);
  DecodedImage image;
  image.layout = PixelLayout::kRgba;
  const uint8_t pixel[4] = {};
  image.planes[0] = pixel;
  image.width = PictureStore::kMaxSide + 1;
  image.height = 1;
  EXPECT(!huge_store.Put(image));
}

// Holds every frame in Decode until the session it belongs to is closing.
class HeldBackend : public DecoderBackend {
 public:
  HeldBackend(std::atomic<DecoderSession*>* session, std::atomic<bool>* held)
      : session_(session), held_(held) {}

  bool Open(const Bytes&, const Bytes&, std::string*) override { return true; }

  DecodeResult Decode(const Bytes&, int64_t, PictureSink&) override {
    *held_ = true;
    while (true) {
      DecoderSession* session = *session_;
      if (session != nullptr && session->closing()) {
        return DecodeResult::kOk;
      }
      std::this_thread::sleep_for(std::chrono::milliseconds(1));
    }
  }

 private:
  std::atomic<DecoderSession*>* session_;
  std::atomic<bool>* held_;
};

void TestConfigureAnswersOnClose() {
  std::puts("configure answers when the session closes");
  std::atomic<DecoderSession*> current{nullptr};
  std::atomic<bool> held{false};
  PictureStore store;
  Counts counts;
  int answers = 0;
  ConfigureResult answer = ConfigureResult::kReady;
  std::string why;
  {
    DecoderSession session(
        {Fake("held", true,
              [&current, &held] {
                return std::make_unique<HeldBackend>(&current, &held);
              })},
        &store, counts.callbacks());
    current = &session;
    std::string detail;
    EXPECT(session.Configure(kSps, kPps, &detail) == ConfigureResult::kReady);

    // The decoding thread is held until the session closes, so this
    // configure is still waiting then, every time.
    session.Decode(kKeyframe.data(), kKeyframe.size(), 0, true);
    WaitFor([&] { return held.load(); });
    session.ConfigureAsync(
        Bytes{0x67, 0x42}, kPps,
        [&](ConfigureResult result, const std::string& detail) {
          answers++;
          answer = result;
          why = detail;
        });
  }
  EXPECT(answers == 1);
  EXPECT(answer == ConfigureResult::kRefused);
  EXPECT(why == "The decoder closed");
}

// Breaks on every stream until [fixed] is set, as a backend that can't
// take one stream's parameter sets but can take another's.
void TestNewStreamRetriesBrokenBackends() {
  std::puts("new parameter sets: broken backends get another go");
  std::atomic<int> decoded{0};
  std::atomic<bool> fixed{false};
  PictureStore store;
  Counts counts;
  DecoderSession session(
      {Fake("picky", true,
            [&decoded, &fixed] {
              return std::make_unique<FakeBackend>(
                  true,
                  fixed ? DecodeResult::kOk : DecodeResult::kBroken,
                  &decoded);
            })},
      &store, counts.callbacks());
  std::string detail;
  EXPECT(session.Configure(kSps, kPps, &detail) == ConfigureResult::kReady);
  session.Decode(kKeyframe.data(), kKeyframe.size(), 1, true);
  WaitFor([&] { return counts.failed >= 1; });

  // The same stream again: it stays broken.
  fixed = true;
  EXPECT(session.Configure(kSps, kPps, &detail) == ConfigureResult::kRefused);

  // Turned, with new parameter sets: it is tried again.
  const Bytes turned_sps = {0x67, 0x64, 0, 0x1f};
  EXPECT(session.Configure(turned_sps, kPps, &detail) ==
         ConfigureResult::kReady);
  session.Decode(kKeyframe.data(), kKeyframe.size(), 2, true);
  WaitFor([&] { return counts.last_pts == 2; });
  EXPECT(counts.last_pts == 2);
}

void TestQuietBackendIsLeftWithoutNewFrames() {
  std::puts("a backend that goes quiet is left, with no frame after it");
  std::atomic<int> taken{0};
  PictureStore store;
  Counts counts;
  DecoderSession session(
      {Fake("silent", true,
            [&taken] {
              return std::make_unique<AsyncFakeBackend>(
                  std::chrono::milliseconds(0), std::chrono::milliseconds(0),
                  false, &taken);
            }),
       Fake("works", true,
            [&taken] {
              return std::make_unique<AsyncFakeBackend>(
                  std::chrono::milliseconds(0), std::chrono::milliseconds(0),
                  true, &taken);
            })},
      &store, counts.callbacks());
  std::string detail;
  EXPECT(session.Configure(kSps, kPps, &detail) == ConfigureResult::kReady);
  const auto started = std::chrono::steady_clock::now();

  // One keyframe, then the phone sends nothing: its screen stands still.
  session.Decode(kKeyframe.data(), kKeyframe.size(), 5, true);
  WaitFor([&] { return counts.last_pts == 5; });
  EXPECT(counts.last_pts == 5);
  EXPECT(session.backend() == "works");
  std::lock_guard<std::mutex> lock(counts.mutex);
  EXPECT(counts.backend_times.size() == 2);
  if (counts.backend_times.size() == 2) {
    const auto waited = counts.backend_times[1] - started;
    EXPECT(waited >= DecoderSession::kStallTimeout);
    EXPECT(waited < DecoderSession::kStallTimeout + std::chrono::seconds(1));
  }
}

void TestIdleIsNotAStall() {
  std::puts("time with nothing to do isn't a stall");
  std::atomic<int> taken{0};
  PictureStore store;
  Counts counts;
  DecoderSession session(
      {Fake("steady", true,
            [&taken] {
              return std::make_unique<AsyncFakeBackend>(
                  std::chrono::milliseconds(0), std::chrono::milliseconds(20),
                  true, &taken);
            }),
       Fake("next", true,
            [&taken] {
              return std::make_unique<AsyncFakeBackend>(
                  std::chrono::milliseconds(0), std::chrono::milliseconds(0),
                  true, &taken);
            })},
      &store, counts.callbacks());
  std::string detail;
  EXPECT(session.Configure(kSps, kPps, &detail) == ConfigureResult::kReady);
  session.Decode(kKeyframe.data(), kKeyframe.size(), 0, true);
  WaitFor([&] { return counts.last_pts == 0; });

  // Nothing for longer than the stall timeout, then a burst that fills
  // the backend before its first picture out.
  std::this_thread::sleep_for(DecoderSession::kStallTimeout +
                              std::chrono::milliseconds(500));
  for (int frame = 1; frame <= 30; frame++) {
    session.Decode(kInter.data(), kInter.size(), frame, false);
  }
  WaitFor([&] { return counts.last_pts == 30; });
  EXPECT(counts.last_pts == 30);
  EXPECT(session.backend() == "steady");
  EXPECT(counts.failed == 0);
}

// Answers each Decode with the next of [results], showing a picture for
// every kOk.
class ScriptedBackend : public DecoderBackend {
 public:
  ScriptedBackend(std::vector<DecodeResult> results, std::atomic<int>* taken)
      : results_(std::move(results)), taken_(taken) {}

  bool Open(const Bytes&, const Bytes&, std::string*) override { return true; }

  DecodeResult Decode(const Bytes&, int64_t pts_us,
                      PictureSink& sink) override {
    const size_t index = static_cast<size_t>((*taken_)++);
    DecodeResult result = DecodeResult::kOk;
    if (index < results_.size()) {
      result = results_[index];
    }
    if (result == DecodeResult::kOk) {
      const uint8_t pixels[16] = {};
      DecodedImage image;
      image.layout = PixelLayout::kRgba;
      image.planes[0] = pixels;
      image.strides[0] = 8;
      image.width = 2;
      image.height = 2;
      image.pts_us = pts_us;
      sink.OnImage(image);
    }
    return result;
  }

 private:
  std::vector<DecodeResult> results_;
  std::atomic<int>* taken_;
};

void TestReplayLossWaitsForKeyframe() {
  std::puts("a frame lost in the replay waits for a keyframe");
  std::atomic<int> first_taken{0};
  std::atomic<int> second_taken{0};
  PictureStore store;
  Counts counts;
  DecoderSession session(
      {Fake("breaks", true,
            [&first_taken] {
              return std::make_unique<ScriptedBackend>(
                  std::vector<DecodeResult>{DecodeResult::kOk,
                                            DecodeResult::kOk,
                                            DecodeResult::kBroken},
                  &first_taken);
            }),
       Fake("loses-one", true,
            [&second_taken] {
              return std::make_unique<ScriptedBackend>(
                  std::vector<DecodeResult>{DecodeResult::kOk,
                                            DecodeResult::kFailed},
                  &second_taken);
            })},
      &store, counts.callbacks());
  std::string detail;
  EXPECT(session.Configure(kSps, kPps, &detail) == ConfigureResult::kReady);
  session.Decode(kKeyframe.data(), kKeyframe.size(), 0, true);
  session.Decode(kInter.data(), kInter.size(), 1, false);
  session.Decode(kInter.data(), kInter.size(), 2, false);
  WaitFor([&] { return counts.failed >= 1; });

  // The replay stopped at the frame it lost, and frames that build on it
  // wait for the next keyframe.
  EXPECT(second_taken == 2);
  EXPECT(counts.failed == 1);
  session.Decode(kInter.data(), kInter.size(), 3, false);
  session.Decode(kKeyframe.data(), kKeyframe.size(), 4, true);
  WaitFor([&] { return counts.last_pts == 4; });
  EXPECT(second_taken == 3);
  EXPECT(counts.last_pts == 4);
}

// Runs [action] when it goes out of scope, on every way out.
class AtExit {
 public:
  explicit AtExit(std::function<void()> action) : action_(std::move(action)) {}
  ~AtExit() { action_(); }

 private:
  std::function<void()> action_;
};

// A door a test opens: until then, whoever waits at it waits.
class Gate {
 public:
  void Wait() {
    std::unique_lock<std::mutex> lock(mutex_);
    open_.wait(lock, [this] { return opened_; });
  }

  void Open() {
    {
      std::lock_guard<std::mutex> lock(mutex_);
      opened_ = true;
    }
    open_.notify_all();
  }

 private:
  std::mutex mutex_;
  std::condition_variable open_;
  bool opened_ = false;
};

// Holds each frame in Decode until [gate] opens; says when one is held.
class GatedBackend : public DecoderBackend {
 public:
  GatedBackend(Gate* gate, std::atomic<bool>* held) : gate_(gate), held_(held) {}

  bool Open(const Bytes&, const Bytes&, std::string*) override { return true; }

  DecodeResult Decode(const Bytes&, int64_t, PictureSink&) override {
    *held_ = true;
    gate_->Wait();
    return DecodeResult::kOk;
  }

 private:
  Gate* gate_;
  std::atomic<bool>* held_;
};

void TestConfigurationsDontPileUp() {
  std::puts("configurations waiting are replaced, not piled up");
  // Declared before the session, so its answers have somewhere to go
  // until it is gone, even when a check fails.
  std::mutex mutex;
  std::vector<ConfigureResult> answers;
  Gate gate;
  std::atomic<bool> held{false};
  std::atomic<int> made{0};
  PictureStore store;
  Counts counts;
  DecoderSession session(
      {Fake("gated", true,
            [&gate, &held, &made] {
              made++;
              return std::make_unique<GatedBackend>(&gate, &held);
            })},
      &store, counts.callbacks());
  // Opens the gate before the session goes, on every way out.
  AtExit let_go([&gate] { gate.Open(); });
  std::string detail;
  EXPECT(session.Configure(kSps, kPps, &detail) == ConfigureResult::kReady);

  // The decoding thread is held inside a frame until every one of a
  // hundred configurations, each with other parameter sets, has come.
  session.Decode(kKeyframe.data(), kKeyframe.size(), 0, true);
  WaitFor([&] { return held.load(); });
  for (int index = 0; index < 100; index++) {
    session.ConfigureAsync(
        Bytes{0x67, 0x64, static_cast<uint8_t>(index)}, kPps,
        [&](ConfigureResult result, const std::string&) {
          std::lock_guard<std::mutex> lock(mutex);
          answers.push_back(result);
        });
  }
  gate.Open();

  WaitFor([&] {
    std::lock_guard<std::mutex> lock(mutex);
    return answers.size() == 100;
  });
  std::lock_guard<std::mutex> lock(mutex);
  EXPECT(answers.size() == 100);
  const auto superseded = std::count(answers.begin(), answers.end(),
                                     ConfigureResult::kSuperseded);
  EXPECT(superseded == 99);
  EXPECT(!answers.empty() && answers.back() == ConfigureResult::kReady);
  // Only the newest was set up: one decoder for it, after the first.
  EXPECT(made == 2);
}

#ifdef _WIN32
// Takes every message for this thread's windows until [done].
void PumpUntil(const std::function<bool()>& done) {
  for (int tries = 0; tries < 500 && !done(); tries++) {
    MSG message;
    while (PeekMessageW(&message, nullptr, 0, 0, PM_REMOVE)) {
      DispatchMessageW(&message);
    }
    std::this_thread::sleep_for(std::chrono::milliseconds(5));
  }
}

void TestMainThread() {
  std::puts("main thread: tasks from other threads, wake-ups from anyone");
  auto main_thread = std::make_unique<ferret_mirroring::MainThread>();
  const DWORD here = GetCurrentThreadId();
  std::atomic<int> ran{0};
  std::atomic<int> elsewhere{0};
  std::thread([poster = main_thread->poster(), &ran, &elsewhere, here] {
    for (int task = 0; task < 50; task++) {
      poster->Post([&ran, &elsewhere, here] {
        ran++;
        if (GetCurrentThreadId() != here) {
          elsewhere++;
        }
      });
    }
  }).join();
  PumpUntil([&] { return ran == 50; });
  EXPECT(ran == 50);
  EXPECT(elsewhere == 0);

  // Another program can find the window and wake it, with anything in
  // the message: it only makes it look at its own, empty queue.
  HWND window = FindWindowExW(HWND_MESSAGE, nullptr,
                              L"FerretMirroringMainThread", nullptr);
  EXPECT(window != nullptr);
  PostMessageW(window, WM_APP + 1, 0x4141, static_cast<LPARAM>(0x41414141));
  SendMessageW(window, WM_APP + 1, 0x4242, static_cast<LPARAM>(0x42424242));
  PumpUntil([] { return true; });
  EXPECT(ran == 50);

  // Gone: posting does nothing, and what was queued never runs.
  auto poster = main_thread->poster();
  poster->Post([&ran] { ran++; });
  main_thread.reset();
  poster->Post([&ran] { ran++; });
  PumpUntil([] { return true; });
  EXPECT(ran == 50);
}
#endif

// The process's resident memory in kB, where the system says; 0 where it
// doesn't.
long ResidentKb() {
#ifdef __linux__
  std::ifstream statm("/proc/self/statm");
  long pages = 0;
  long resident = 0;
  statm >> pages >> resident;
  return resident * 4;
#else
  return 0;
#endif
}

// Each frame of [stream] [times] over, as fast as it goes, from [pts_us]
// on. True once the last one is shown, which is the newest picture.
// [peak_kb] gets the most memory seen meanwhile.
bool Play(DecoderSession& session, const Stream& stream,
          std::atomic<int64_t>& last_pts, int64_t* pts_us, int times = 1,
          long* peak_kb = nullptr) {
  std::string detail;
  if (session.Configure(stream.sps, stream.pps, &detail) !=
      ConfigureResult::kReady) {
    std::fprintf(stderr, "  configure: %s\n", detail.c_str());
    return false;
  }

  for (int time = 0; time < times; time++) {
    for (const Stream::Frame& frame : stream.frames) {
      session.Decode(frame.data.data(), frame.data.size(), *pts_us,
                     frame.keyframe);
      *pts_us += 16667;
    }
  }
  const int64_t wanted = *pts_us - 16667;
  long peak = ResidentKb();
  WaitFor([&] {
    peak = std::max(peak, ResidentKb());
    return last_pts == wanted;
  });
  if (peak_kb != nullptr) {
    *peak_kb = peak;
  }
  return last_pts == wanted;
}

void ExpectQuadrants(PictureOutput& store, int width, int height) {
  std::vector<uint8_t> rgba;
  int shown_width = 0;
  int shown_height = 0;
  EXPECT(store.Snapshot(&rgba, &shown_width, &shown_height));
  EXPECT(shown_width == width && shown_height == height);
  if (shown_width != width || shown_height != height) {
    return;
  }

  EXPECT(Near(PixelAt(rgba, width, width / 4, height / 4), {255, 0, 0}));
  EXPECT(Near(PixelAt(rgba, width, width * 3 / 4, height / 4), {0, 255, 0}));
  EXPECT(Near(PixelAt(rgba, width, width / 4, height * 3 / 4), {0, 0, 255}));
  EXPECT(Near(PixelAt(rgba, width, width * 3 / 4, height * 3 / 4),
              {255, 255, 255}));
  // The decoder's padding rows below the picture never show.
  EXPECT(Near(PixelAt(rgba, width, width * 3 / 4, height - 1),
              {255, 255, 255}));
}

// Every picture a backend gives out, as it gives it out, with how many
// frames it still held then. It can hold the decoder's thread inside the
// picture numbered [hold_at] (counting from 0) until [Release].
class CountingSink : public PictureSink {
 public:
  explicit CountingSink(std::optional<size_t> hold_at) : hold_at_(hold_at) {}

  void OnImage(const DecodedImage& image) override {
    std::unique_lock<std::mutex> lock(mutex_);
    const size_t index = pts_.size();
    pts_.push_back(image.pts_us);
    backlogs_.push_back(image.backlog);
    if (hold_at_ == index) {
      released_.wait(lock, [this] { return open_; });
    }
  }

  void Release() {
    {
      std::lock_guard<std::mutex> lock(mutex_);
      open_ = true;
    }
    released_.notify_all();
  }

  size_t count() {
    std::lock_guard<std::mutex> lock(mutex_);
    return pts_.size();
  }

  std::vector<int64_t> pts() {
    std::lock_guard<std::mutex> lock(mutex_);
    return pts_;
  }

  std::vector<int> backlogs() {
    std::lock_guard<std::mutex> lock(mutex_);
    return backlogs_;
  }

 private:
  const std::optional<size_t> hold_at_;
  std::mutex mutex_;
  std::condition_variable released_;
  bool open_ = false;
  std::vector<int64_t> pts_;
  std::vector<int> backlogs_;
};


// At the backend itself, below the session's choice of what to show:
// every frame comes out as a picture of its own, two frames with the same
// timestamp included, and a backend with a thread of its own counts the
// second as still inside when the first comes out.
void ExpectEachFrameOut(const BackendFactory& factory, const Stream& stream) {
  const size_t frames = stream.frames.size();
  const bool own_thread = factory.id.rfind("gstreamer", 0) == 0;

  // A backend with a thread of its own is held inside the last picture
  // before the pair, so both frames of the pair are inside it before
  // either comes out. One that decodes inside Decode can't be held there.
  std::optional<size_t> hold_at;
  if (own_thread) {
    hold_at = frames - 3;
  }

  // Declared first, so it outlives the backend and its threads on every
  // way out of here.
  CountingSink sink(hold_at);
  std::unique_ptr<DecoderBackend> backend = factory.create();
  // Lets the held thread go before the backend stops it.
  AtExit let_go([&sink] { sink.Release(); });
  std::string why;
  EXPECT(backend && backend->Open(stream.sps, stream.pps, &why));
  if (!backend) {
    return;
  }

  auto feed = [&](size_t frame) {
    const Stream::Frame& each = stream.frames[frame];
    const Bytes unit = WithParameterSets(stream.sps, stream.pps,
                                         each.data.data(), each.data.size(),
                                         each.keyframe);
    EXPECT(backend->Decode(unit, static_cast<int64_t>(frame / 2) * 16667,
                           sink) == DecodeResult::kOk);
  };

  // All but the last two, and every one of them out (the last of them
  // held, if it can be).
  for (size_t frame = 0; frame + 2 < frames; frame++) {
    feed(frame);
  }
  WaitFor([&] { return sink.count() == frames - 2; });
  EXPECT(sink.count() == frames - 2);
  EXPECT(backend->Pending() == 0);

  // The last two share a timestamp. While the decoder's thread is held,
  // both are inside before either can come out.
  EXPECT((frames - 2) / 2 == (frames - 1) / 2);
  feed(frames - 2);
  feed(frames - 1);
  if (own_thread) {
    EXPECT(backend->Pending() == 2);
  }
  sink.Release();
  WaitFor([&] { return sink.count() == frames; });
  EXPECT(sink.count() == frames);
  EXPECT(backend->Pending() == 0);

  const std::vector<int64_t> pts = sink.pts();
  const std::vector<int> backlogs = sink.backlogs();
  if (pts.size() != frames) {
    return;
  }

  const int64_t shared = static_cast<int64_t>((frames - 1) / 2) * 16667;
  EXPECT(pts[frames - 2] == shared && pts[frames - 1] == shared);
  EXPECT(backlogs[frames - 1] == 0);
  if (own_thread) {
    EXPECT(backlogs[frames - 2] == 1);
  }
}

void TestRealDecoders(const std::string& fixtures) {
  const auto landscape = ReadStream(fixtures + "/quad_320x180.h264");
  const auto portrait = ReadStream(fixtures + "/quad_180x320.h264");
  EXPECT(landscape.has_value() && portrait.has_value());
  if (!landscape || !portrait) {
    return;
  }
  EXPECT(landscape->frames.size() == 30 && landscape->frames[0].keyframe);
  EXPECT(!landscape->sps.empty() && !landscape->pps.empty());

  int tested = 0;
  for (const BackendFactory& factory : PlatformBackends()) {
    const std::optional<std::string> found = factory.probe();
    if (!found) {
      std::printf("decoder %s: not on this computer, skipped\n",
                  factory.id.c_str());
      continue;
    }

    std::printf("decoder %s: %s\n", factory.id.c_str(), found->c_str());
    tested++;
    PictureStore store;
    std::atomic<int64_t> last_pts{-1};
    std::atomic<int> errors{0};
    DecoderSession::Callbacks callbacks;
    callbacks.on_picture = [&](int64_t pts, int, int) { last_pts = pts; };
    callbacks.on_error = [&](int) { errors++; };
    DecoderSession session({factory}, &store, callbacks);
    int64_t pts_us = 0;

    const auto started = std::chrono::steady_clock::now();
    EXPECT(Play(session, *landscape, last_pts, &pts_us));
    const auto took = std::chrono::duration_cast<std::chrono::milliseconds>(
        std::chrono::steady_clock::now() - started);
    std::printf("  30 frames of 320x180 in %lld ms\n",
                static_cast<long long>(took.count()));
    ExpectQuadrants(store, 320, 180);

    // The phone turned: new parameter sets, another size.
    EXPECT(Play(session, *portrait, last_pts, &pts_us));
    ExpectQuadrants(store, 180, 320);

    // A burst at whatever speed the computer feeds it: every frame is
    // decoded, nothing is dropped, and the newest picture shows soon.
    const auto burst = std::chrono::steady_clock::now();
    const long before_kb = ResidentKb();
    long peak_kb = 0;
    EXPECT(Play(session, *landscape, last_pts, &pts_us, 40, &peak_kb));
    // Where it can be measured: the queue is bytes, not frames.
    EXPECT(peak_kb - before_kb < 64 * 1024);
    const auto burst_took =
        std::chrono::duration_cast<std::chrono::milliseconds>(
            std::chrono::steady_clock::now() - burst);
    std::printf("  a burst of 1200 frames in %lld ms, %ld kB more memory\n",
                static_cast<long long>(burst_took.count()),
                peak_kb - before_kb);
    EXPECT(burst_took < std::chrono::seconds(5));
    ExpectQuadrants(store, 320, 180);

    // Two frames with the same timestamp, as AirPlay may send: each still
    // counts as one frame inside the decoder.
    std::string detail;
    EXPECT(session.Configure(landscape->sps, landscape->pps, &detail) ==
           ConfigureResult::kReady);
    for (size_t frame = 0; frame < landscape->frames.size(); frame++) {
      const Stream::Frame& each = landscape->frames[frame];
      session.Decode(each.data.data(), each.data.size(),
                     pts_us + static_cast<int64_t>(frame / 2) * 16667,
                     each.keyframe);
    }
    const int64_t shared_last =
        pts_us + static_cast<int64_t>((landscape->frames.size() - 1) / 2) *
                     16667;
    WaitFor([&] { return last_pts == shared_last; });
    if (last_pts != shared_last) {
      std::printf("  shared pts: last %lld, wanted %lld\n",
                  static_cast<long long>(last_pts.load()),
                  static_cast<long long>(shared_last));
    }
    EXPECT(last_pts == shared_last);
    EXPECT(session.backend() == factory.id);
    EXPECT(errors == 0);
    ExpectEachFrameOut(factory, *landscape);
  }

  std::printf("%d real decoder(s) tested\n", tested);
  if (const char* wanted = std::getenv("FERRET_TEST_EXPECT_DECODERS")) {
    EXPECT(tested >= std::atoi(wanted));
  }
}

#ifdef _WIN32
// Shows each texture the way Flutter does: the one before goes back once
// the next is on screen.
class FlutterLikePresenter : public D3dPresenter {
 public:
  D3dPictureOutput* output = nullptr;
  int sets = 0;
  int presented = 0;

  bool SetTextures(uint32_t generation, ID3D11Texture2D* const* textures,
                   size_t count) override {
    (void)textures;
    EXPECT(count == D3dPictureOutput::kBuffers);
    generation_ = generation;
    shown_ = -1;
    sets++;
    return true;
  }

  void Present(uint32_t generation, int32_t index) override {
    EXPECT(generation == generation_);
    EXPECT(index != shown_);
    if (shown_ >= 0) {
      output->Released(generation, shown_);
    }
    shown_ = index;
    presented++;
  }

 private:
  uint32_t generation_ = 0;
  int32_t shown_ = -1;
};

// The pictures stay on the GPU: decoded there by Media Foundation, or
// decoded on the CPU and converted there. Either way their colours and
// sizes are the CPU's.
void TestGpuPictures(const std::string& fixtures) {
  const auto landscape = ReadStream(fixtures + "/quad_320x180.h264");
  const auto portrait = ReadStream(fixtures + "/quad_180x320.h264");
  std::string error;
  std::shared_ptr<D3dDevice> device = D3dDevice::Create(nullptr, &error);
  if (!device || !landscape || !portrait) {
    std::printf("gpu pictures: no device here (%s), skipped\n",
                error.c_str());
    return;
  }

  for (const bool gpu_decodes : {true, false}) {
    std::printf("gpu pictures, decoded on the %s\n",
                gpu_decodes ? "GPU" : "CPU");
    FlutterLikePresenter presenter;
    D3dPictureOutput output(device, &presenter);
    presenter.output = &output;
    std::atomic<int64_t> last_pts{-1};
    std::atomic<int> errors{0};
    DecoderSession::Callbacks callbacks;
    callbacks.on_picture = [&](int64_t pts, int, int) { last_pts = pts; };
    callbacks.on_error = [&](int) { errors++; };
    DecoderSession session(WindowsBackends(gpu_decodes ? device : nullptr),
                           &output, callbacks);
    int64_t pts_us = 0;

    const auto started = std::chrono::steady_clock::now();
    EXPECT(Play(session, *landscape, last_pts, &pts_us));
    std::printf("  30 frames of 320x180 in %lld ms\n",
                static_cast<long long>(
                    std::chrono::duration_cast<std::chrono::milliseconds>(
                        std::chrono::steady_clock::now() - started)
                        .count()));
    ExpectQuadrants(output, 320, 180);

    EXPECT(Play(session, *portrait, last_pts, &pts_us));
    ExpectQuadrants(output, 180, 320);

    const auto burst = std::chrono::steady_clock::now();
    EXPECT(Play(session, *landscape, last_pts, &pts_us, 40));
    std::printf("  a burst of 1200 frames in %lld ms\n",
                static_cast<long long>(
                    std::chrono::duration_cast<std::chrono::milliseconds>(
                        std::chrono::steady_clock::now() - burst)
                        .count()));
    ExpectQuadrants(output, 320, 180);
    EXPECT(errors == 0);
    // A set for each size the stream had.
    EXPECT(presenter.sets == 3);
    EXPECT(presenter.presented > 0);
  }
}
#endif

#ifdef __linux__
// Shows each buffer the way sofluffy_texture does: the one before goes
// back once the next is on screen.
class FlutterLikeDmabufs : public DmabufPresenter {
 public:
  DmabufPictureOutput* output = nullptr;
  int sets = 0;
  int presented = 0;

  bool SetBuffers(uint32_t generation, uint32_t width, uint32_t height,
                  uint32_t fourcc, uint64_t modifier, const DmabufPlane* planes,
                  size_t count) override {
    (void)width;
    (void)height;
    (void)modifier;
    EXPECT(fourcc == kDrmAbgr8888 || fourcc == kDrmArgb8888);
    for (size_t index = 0; index < count; index++) {
      EXPECT(planes[index].fd >= 0 && planes[index].stride > 0);
    }
    generation_ = generation;
    sets++;
    return true;
  }

  void Present(uint32_t generation, int32_t index) override {
    EXPECT(generation == generation_);
    if (shown_index_ >= 0) {
      output->Released(shown_generation_, shown_index_);
    }
    shown_generation_ = generation;
    shown_index_ = index;
    presented++;
  }

 private:
  uint32_t generation_ = 0;
  uint32_t shown_generation_ = 0;
  int32_t shown_index_ = -1;
};

// Pictures decoded on the CPU go straight into GPU buffers that Flutter
// imports, with the CPU's colours and sizes.
void TestDmabufPictures(const std::string& fixtures) {
  const auto landscape = ReadStream(fixtures + "/quad_320x180.h264");
  const auto portrait = ReadStream(fixtures + "/quad_180x320.h264");
  std::unique_ptr<GbmBuffers> buffers = GbmBuffers::Open();
  if (!buffers || !landscape || !portrait) {
    std::printf("dmabuf pictures: no render node here, skipped\n");
    return;
  }

  std::printf("dmabuf pictures, va-api %s\n",
              GStreamerVaWorks() ? "works" : "doesn't start here");
  FlutterLikeDmabufs presenter;
  DmabufPictureOutput output(std::move(buffers), &presenter);
  presenter.output = &output;
  std::atomic<int64_t> last_pts{-1};
  std::atomic<int> errors{0};
  DecoderSession::Callbacks callbacks;
  callbacks.on_picture = [&](int64_t pts, int, int) { last_pts = pts; };
  callbacks.on_error = [&](int) { errors++; };
  DecoderSession session(LinuxBackends(true), &output, callbacks);
  int64_t pts_us = 0;

  EXPECT(Play(session, *landscape, last_pts, &pts_us));
  ExpectQuadrants(output, 320, 180);
  EXPECT(Play(session, *portrait, last_pts, &pts_us));
  ExpectQuadrants(output, 180, 320);
  const auto burst = std::chrono::steady_clock::now();
  EXPECT(Play(session, *landscape, last_pts, &pts_us, 40));
  std::printf("  a burst of 1200 frames in %lld ms, with %s\n",
              static_cast<long long>(
                  std::chrono::duration_cast<std::chrono::milliseconds>(
                      std::chrono::steady_clock::now() - burst)
                      .count()),
              session.backend().c_str());
  ExpectQuadrants(output, 320, 180);
  EXPECT(errors == 0);
  EXPECT(presenter.presented > 0);
}
#endif

}  // namespace

int main(int argc, char** argv) {
  TestAnnexB();
  TestConversion();
  TestPictureStore();
  TestOrder();
  TestSpsColor();
  TestRetryingLoader();
  TestSession();
  TestRefusedAfterEveryBackendBroke();
  TestStartTakesItsTime();
  TestSilentBackendIsLeft();
  TestBehindSkipsPictures();
  TestMemoryCaps();
  TestConfigureAnswersOnClose();
  TestConfigurationsDontPileUp();
#ifdef _WIN32
  TestMainThread();
#endif
  TestNewStreamRetriesBrokenBackends();
  TestQuietBackendIsLeftWithoutNewFrames();
  TestIdleIsNotAStall();
  TestReplayLossWaitsForKeyframe();
  if (argc > 1) {
    TestRealDecoders(argv[1]);
#ifdef _WIN32
    TestGpuPictures(argv[1]);
#endif
#ifdef __linux__
    TestDmabufPictures(argv[1]);
#endif
  }

  if (failures > 0) {
    std::fprintf(stderr, "%d check(s) failed\n", failures);
    return 1;
  }
  std::puts("all passed");
  return 0;
}
