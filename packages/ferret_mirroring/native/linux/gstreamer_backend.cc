// H.264 through the system's GStreamer: appsrc ! decoder ! videoconvert !
// appsink, pictures as RGBA in memory; or with VA-API, appsrc ! vah264dec
// ! vapostproc ! appsink, pictures as BGRA dmabufs that never leave the
// GPU. GStreamer's C ABI hasn't changed within 1.x, so the few structs
// read here are declared here, and building needs no GStreamer headers.

#include <glib.h>

#include <atomic>
#include <condition_variable>
#include <cstdint>
#include <deque>
#include <cstring>
#include <memory>
#include <mutex>
#include <optional>
#include <string>
#include <utility>
#include <vector>

#include "../retrying_loader.h"
#include "dmabuf_picture_output.h"
#include "linux_backends.h"
#include "system_library.h"

namespace ferret_mirroring {

namespace {

struct GstMapInfo {
  void* memory;
  int flags;
  uint8_t* data;
  size_t size;
  size_t maxsize;
  void* user_data[4];
  void* reserved[4];
};

// GstAppSinkCallbacks with room for the fields later versions added.
struct GstAppSinkCallbacks {
  void (*eos)(void* sink, void* user_data);
  int (*new_preroll)(void* sink, void* user_data);
  int (*new_sample)(void* sink, void* user_data);
  void* reserved[16];
};

// A GstBuffer's pts follows its GstMiniObject and pool pointer.
constexpr size_t kBufferPtsOffset = 72;
// A GstMemory's offset follows its GstMiniObject, allocator, parent,
// maxsize and align.
constexpr size_t kMemoryOffsetOffset = 96;

// GstVideoMeta's first fields.
struct GstVideoMeta {
  int meta_flags;
  void* meta_info;
  void* buffer;
  int flags;
  int format;
  unsigned id;
  unsigned width;
  unsigned height;
  unsigned n_planes;
  size_t offset[4];
  int stride[4];
};
constexpr uint64_t kClockTimeNone = ~0ull;
// One frame's stamp from the next, in nanoseconds.
constexpr uint64_t kStampStep = 1000000;
constexpr int kStatePlaying = 4;
constexpr int kStateNull = 1;
constexpr int kStateChangeFailure = 0;
constexpr unsigned kMessageError = 1 << 1;
constexpr int kMapRead = 1;
constexpr int kFlowOk = 0;
constexpr int kPadSink = 2;
constexpr uint64_t kFactoryTypeDecoder = 1ull << 0;
constexpr uint64_t kFactoryTypeMediaVideo = 1ull << 49;
constexpr int kRankMarginal = 64;

constexpr const char* kH264Caps =
    "video/x-h264,stream-format=byte-stream,alignment=au";

// The functions Ferret calls, found once.
struct Gst {
  gboolean (*init_check)(int*, char***, GError**);
  void (*version)(unsigned*, unsigned*, unsigned*, unsigned*);
  void* (*parse_launch)(const char*, GError**);
  void* (*bin_get_by_name)(void*, const char*);
  int (*element_set_state)(void*, int);
  void* (*element_get_bus)(void*);
  void* (*bus_timed_pop_filtered)(void*, uint64_t, unsigned);
  void (*message_parse_error)(void*, GError**, char**);
  void (*mini_object_unref)(void*);
  void (*object_unref)(void*);
  void* (*buffer_new_allocate)(void*, size_t, void*);
  size_t (*buffer_fill)(void*, size_t, const void*, size_t);
  gboolean (*buffer_map)(void*, GstMapInfo*, int);
  void (*buffer_unmap)(void*, GstMapInfo*);
  void* (*sample_get_buffer)(void*);
  void* (*sample_get_caps)(void*);
  void* (*caps_get_structure)(const void*, unsigned);
  gboolean (*structure_get_int)(const void*, const char*, int*);
  void* (*caps_from_string)(const char*);
  GList* (*factory_list_get_elements)(uint64_t, int);
  GList* (*factory_list_filter)(GList*, const void*, int, gboolean);
  void (*feature_list_free)(GList*);
  char* (*object_get_name)(void*);
  void* (*element_factory_find)(const char*);
  gboolean (*update_registry)();
  int (*app_src_push_buffer)(void*, void*);
  void (*app_sink_set_callbacks)(void*, GstAppSinkCallbacks*, void*, void*);
  void* (*app_sink_pull_sample)(void*);
  // For pictures as dmabufs: all set, or none.
  void* (*mini_object_ref)(void*);
  void* (*buffer_peek_memory)(void*, unsigned);
  void* (*buffer_get_meta)(void*, size_t);
  gboolean (*is_dmabuf_memory)(void*);
  int (*dmabuf_memory_get_fd)(void*);
  size_t (*video_meta_api_get_type)();
  bool has_dmabufs = false;
  unsigned minor = 0;
  std::string version_text;
};

// Finds GStreamer's functions and starts it. Runs under the loader's
// lock.
bool LoadGstInto(Gst& gst) {
  static std::unique_ptr<SystemLibrary> core_library;
  static std::unique_ptr<SystemLibrary> app_library;
  static std::unique_ptr<SystemLibrary> allocators_library;
  static std::unique_ptr<SystemLibrary> video_library;

  if (!core_library || !core_library->loaded()) {
    core_library = std::make_unique<SystemLibrary>(
        std::initializer_list<const char*>{"libgstreamer-1.0.so.0"});
  }
  if (!app_library || !app_library->loaded()) {
    app_library = std::make_unique<SystemLibrary>(
        std::initializer_list<const char*>{"libgstapp-1.0.so.0"});
  }
  if (!allocators_library || !allocators_library->loaded()) {
    allocators_library = std::make_unique<SystemLibrary>(
        std::initializer_list<const char*>{"libgstallocators-1.0.so.0"});
  }
  if (!video_library || !video_library->loaded()) {
    video_library = std::make_unique<SystemLibrary>(
        std::initializer_list<const char*>{"libgstvideo-1.0.so.0"});
  }
  const SystemLibrary& core = *core_library;
  const SystemLibrary& app = *app_library;
  if (!core.loaded() || !app.loaded()) {
    return false;
  }

  const bool found =
      core.Find("gst_init_check", &gst.init_check) &&
      core.Find("gst_version", &gst.version) &&
      core.Find("gst_parse_launch", &gst.parse_launch) &&
      core.Find("gst_bin_get_by_name", &gst.bin_get_by_name) &&
      core.Find("gst_element_set_state", &gst.element_set_state) &&
      core.Find("gst_element_get_bus", &gst.element_get_bus) &&
      core.Find("gst_bus_timed_pop_filtered", &gst.bus_timed_pop_filtered) &&
      core.Find("gst_message_parse_error", &gst.message_parse_error) &&
      core.Find("gst_mini_object_unref", &gst.mini_object_unref) &&
      core.Find("gst_object_unref", &gst.object_unref) &&
      core.Find("gst_buffer_new_allocate", &gst.buffer_new_allocate) &&
      core.Find("gst_buffer_fill", &gst.buffer_fill) &&
      core.Find("gst_buffer_map", &gst.buffer_map) &&
      core.Find("gst_buffer_unmap", &gst.buffer_unmap) &&
      core.Find("gst_sample_get_buffer", &gst.sample_get_buffer) &&
      core.Find("gst_sample_get_caps", &gst.sample_get_caps) &&
      core.Find("gst_caps_get_structure", &gst.caps_get_structure) &&
      core.Find("gst_structure_get_int", &gst.structure_get_int) &&
      core.Find("gst_caps_from_string", &gst.caps_from_string) &&
      core.Find("gst_element_factory_list_get_elements",
                &gst.factory_list_get_elements) &&
      core.Find("gst_element_factory_list_filter",
                &gst.factory_list_filter) &&
      core.Find("gst_plugin_feature_list_free", &gst.feature_list_free) &&
      core.Find("gst_object_get_name", &gst.object_get_name) &&
      core.Find("gst_element_factory_find", &gst.element_factory_find) &&
      core.Find("gst_update_registry", &gst.update_registry) &&
      app.Find("gst_app_src_push_buffer", &gst.app_src_push_buffer) &&
      app.Find("gst_app_sink_set_callbacks", &gst.app_sink_set_callbacks) &&
      app.Find("gst_app_sink_pull_sample", &gst.app_sink_pull_sample);
  if (!found) {
    return false;
  }

  gst.has_dmabufs =
      core.Find("gst_mini_object_ref", &gst.mini_object_ref) &&
      core.Find("gst_buffer_peek_memory", &gst.buffer_peek_memory) &&
      core.Find("gst_buffer_get_meta", &gst.buffer_get_meta) &&
      allocators_library->Find("gst_is_dmabuf_memory",
                               &gst.is_dmabuf_memory) &&
      allocators_library->Find("gst_dmabuf_memory_get_fd",
                               &gst.dmabuf_memory_get_fd) &&
      video_library->Find("gst_video_meta_api_get_type",
                          &gst.video_meta_api_get_type);

  GError* error = nullptr;
  if (!gst.init_check(nullptr, nullptr, &error)) {
    g_warning("ferret_mirroring: GStreamer didn't start: %s",
              error != nullptr ? error->message : "?");
    g_clear_error(&error);
    return false;
  }

  unsigned major = 0;
  unsigned minor = 0;
  unsigned micro = 0;
  unsigned nano = 0;
  gst.version(&major, &minor, &micro, &nano);
  gst.minor = minor;
  gst.version_text = std::to_string(major) + "." + std::to_string(minor) +
                     "." + std::to_string(micro);
  return true;
}

// GStreamer, loaded and initialised, or null when this system hasn't it
// yet.
const Gst* LoadGst() {
  static RetryingLoader<Gst> loader(LoadGstInto);
  return loader.Get();
}

bool HasElement(const Gst& gst, const char* name) {
  void* factory = gst.element_factory_find(name);
  if (factory == nullptr) {
    return false;
  }

  gst.object_unref(factory);
  return true;
}

// The elements around the decoder, from gst-plugins-base.
bool HasPlumbing(const Gst& gst) {
  return HasElement(gst, "appsrc") && HasElement(gst, "appsink") &&
         HasElement(gst, "videoconvert");
}

// Every decoder GStreamer's registry lists for H.264, best rank first.
std::vector<std::string> ListH264Decoders(const Gst& gst) {
  std::vector<std::string> names;
  void* caps = gst.caps_from_string(kH264Caps);
  GList* all = gst.factory_list_get_elements(
      kFactoryTypeDecoder | kFactoryTypeMediaVideo, kRankMarginal);
  GList* fitting = gst.factory_list_filter(all, caps, kPadSink, FALSE);
  for (GList* item = fitting; item != nullptr; item = item->next) {
    char* name = gst.object_get_name(item->data);
    if (name != nullptr) {
      names.emplace_back(name);
    }
    g_free(name);
  }
  gst.feature_list_free(fitting);
  gst.feature_list_free(all);
  gst.mini_object_unref(caps);
  return names;
}

// Held while Ferret reads GStreamer's registry, refreshes it, or builds a
// pipeline from it, so a refresh never runs alongside another lookup.
std::mutex& RegistryMutex() {
  static std::mutex mutex;
  return mutex;
}

// [check] again after GStreamer looked at its plugin folders once more,
// when it found nothing the first time: a plugin installed since Ferret
// started counts with no restart.
template <typename Check>
auto WithFreshRegistry(const Gst& gst, Check check) -> decltype(check()) {
  std::lock_guard<std::mutex> lock(RegistryMutex());
  auto found = check();
  if (found.empty()) {
    gst.update_registry();
    found = check();
  }
  return found;
}

// Every decoder GStreamer has for H.264, best rank first, with the
// elements around it. Empty when any is missing.
std::vector<std::string> H264Decoders(const Gst& gst) {
  return WithFreshRegistry(gst, [&gst] {
    if (!HasPlumbing(gst) || !HasElement(gst, "decodebin")) {
      return std::vector<std::string>();
    }
    return ListH264Decoders(gst);
  });
}

// The software decoder to name outright, or empty when there is none.
std::string FindSoftwareDecoder(const Gst& gst) {
  for (const char* name : {"avdec_h264", "openh264dec"}) {
    if (HasElement(gst, name)) {
      return name;
    }
  }
  return "";
}

std::string SoftwareDecoder(const Gst& gst) {
  return WithFreshRegistry(gst, [&gst] {
    if (!HasPlumbing(gst)) {
      return std::string();
    }
    return FindSoftwareDecoder(gst);
  });
}

std::string Join(const std::vector<std::string>& names) {
  std::string joined;
  for (const std::string& name : names) {
    if (!joined.empty()) {
      joined += ", ";
    }
    joined += name;
  }
  return joined;
}

// What VA-API's post-processor hands over: BGRA, linear, as a dmabuf.
// GStreamer 1.24 names dmabuf formats the DRM way; before, the plain way.
std::string DmabufCaps(const Gst& gst) {
  if (gst.minor >= 24) {
    return "video/x-raw(memory:DMABuf),format=DMA_DRM,drm-format=AR24";
  }
  return "video/x-raw(memory:DMABuf),format=BGRA";
}

// The pipeline's part from the decoder to the appsink's caps.
std::string Decoding(const Gst& gst, const std::string& decoder,
                     bool dmabufs) {
  if (dmabufs) {
    return decoder + " ! vapostproc ! " + DmabufCaps(gst);
  }
  return decoder + " ! videoconvert ! video/x-raw,format=RGBA";
}

// Keeps and lets go of a GstBuffer a picture on the GPU belongs to.
void KeepBuffer(void* buffer) { LoadGst()->mini_object_ref(buffer); }
void LetGoOfBuffer(void* buffer) { LoadGst()->mini_object_unref(buffer); }

class GStreamerBackend : public DecoderBackend {
 public:
  // With [dmabufs], [decoder] is VA-API's and pictures stay on the GPU.
  GStreamerBackend(const Gst& gst, std::string decoder, bool dmabufs = false)
      : gst_(gst), decoder_(std::move(decoder)), dmabufs_(dmabufs) {}

  ~GStreamerBackend() override {
    if (pipeline_ != nullptr) {
      // Joins the streaming threads: no picture arrives after this.
      gst_.element_set_state(pipeline_, kStateNull);
    }
    for (void* object : {source_, sink_, bus_, pipeline_}) {
      if (object != nullptr) {
        gst_.object_unref(object);
      }
    }
  }

  bool Open(const Bytes& sps, const Bytes& pps, std::string* error) override {
    // The caps say how the frames come; the parameter sets ride in front
    // of each keyframe, so they aren't needed here.
    (void)sps;
    (void)pps;
    const std::string description =
        std::string("appsrc name=source is-live=true format=time "
                    "do-timestamp=false caps=\"") +
        kH264Caps + "\" ! " + Decoding(gst_, decoder_, dmabufs_) +
        " ! appsink name=sink "
        "sync=false max-buffers=3 drop=true enable-last-sample=false";
    GError* parse_error = nullptr;
    {
      std::lock_guard<std::mutex> lock(RegistryMutex());
      pipeline_ = gst_.parse_launch(description.c_str(), &parse_error);
    }
    if (parse_error != nullptr) {
      *error = parse_error->message;
      g_clear_error(&parse_error);
      return false;
    }

    if (pipeline_ == nullptr) {
      *error = "no pipeline";
      return false;
    }

    source_ = gst_.bin_get_by_name(pipeline_, "source");
    sink_ = gst_.bin_get_by_name(pipeline_, "sink");
    bus_ = gst_.element_get_bus(pipeline_);
    if (source_ == nullptr || sink_ == nullptr || bus_ == nullptr) {
      *error = "pipeline without its ends";
      return false;
    }

    GstAppSinkCallbacks callbacks = {};
    callbacks.new_sample = &GStreamerBackend::OnSample;
    gst_.app_sink_set_callbacks(sink_, &callbacks, this, nullptr);
    if (gst_.element_set_state(pipeline_, kStatePlaying) ==
        kStateChangeFailure) {
      *error = TakeError();
      if (error->empty()) {
        *error = "the pipeline didn't start";
      }
      return false;
    }

    return true;
  }

  DecodeResult Decode(const Bytes& access_unit, int64_t pts_us,
                      PictureSink& sink) override {
    picture_sink_ = &sink;
    const std::string error = TakeError();
    if (!error.empty()) {
      g_warning("ferret_mirroring: GStreamer (%s) failed: %s",
                decoder_.c_str(), error.c_str());
      return DecodeResult::kBroken;
    }

    void* buffer =
        gst_.buffer_new_allocate(nullptr, access_unit.size(), nullptr);
    if (buffer == nullptr) {
      return DecodeResult::kFailed;
    }

    gst_.buffer_fill(buffer, 0, access_unit.data(), access_unit.size());
    // GStreamer gets a stamp of its own for each frame, always rising:
    // it rewrites timestamps that repeat, which a feed's may.
    uint64_t stamp = 0;
    {
      std::lock_guard<std::mutex> lock(pending_mutex_);
      stamp = ++next_stamp_ * kStampStep;
      pending_.push_back({stamp, pts_us});
    }
    std::memcpy(static_cast<uint8_t*>(buffer) + kBufferPtsOffset, &stamp,
                sizeof(stamp));
    if (gst_.app_src_push_buffer(source_, buffer) != kFlowOk) {
      return DecodeResult::kBroken;
    }

    return DecodeResult::kOk;
  }

  size_t Pending() const override {
    std::lock_guard<std::mutex> lock(pending_mutex_);
    return pending_.size();
  }

  void WaitForRoom(size_t limit, std::chrono::milliseconds timeout) override {
    std::unique_lock<std::mutex> lock(pending_mutex_);
    room_.wait_for(lock, timeout, [this, limit] {
      return pending_.size() < limit;
    });
  }

 private:
  // The first error the pipeline posted, or empty.
  std::string TakeError() {
    void* message = gst_.bus_timed_pop_filtered(bus_, 0, kMessageError);
    if (message == nullptr) {
      return "";
    }

    GError* error = nullptr;
    char* debug = nullptr;
    gst_.message_parse_error(message, &error, &debug);
    std::string text = error != nullptr ? error->message : "error";
    g_clear_error(&error);
    g_free(debug);
    gst_.mini_object_unref(message);
    return text;
  }

  // On a GStreamer streaming thread.
  static int OnSample(void* appsink, void* user_data) {
    auto* self = static_cast<GStreamerBackend*>(user_data);
    void* sample = self->gst_.app_sink_pull_sample(appsink);
    if (sample == nullptr) {
      return kFlowOk;
    }

    self->Show(sample);
    self->gst_.mini_object_unref(sample);
    return kFlowOk;
  }

  // The frame of the picture stamped [stamp] is done, and so are frames
  // before it that the decoder dropped. Each picture lets go of exactly
  // one frame. Answers the frame's own pts, and how many are still
  // inside.
  std::pair<int64_t, int> Release(uint64_t stamp) {
    std::lock_guard<std::mutex> lock(pending_mutex_);
    while (stamp != kClockTimeNone && !pending_.empty() &&
           pending_.front().stamp < stamp) {
      pending_.pop_front();
    }
    int64_t pts_us = 0;
    if (!pending_.empty()) {
      pts_us = pending_.front().pts_us;
      pending_.pop_front();
    }
    room_.notify_all();
    return {pts_us, static_cast<int>(pending_.size())};
  }

  void Show(void* sample) {
    PictureSink* picture_sink = picture_sink_;
    void* buffer = gst_.sample_get_buffer(sample);
    if (buffer == nullptr) {
      return;
    }

    uint64_t stamp = 0;
    std::memcpy(&stamp, static_cast<uint8_t*>(buffer) + kBufferPtsOffset,
                sizeof(stamp));
    const auto [pts_us, backlog] = Release(stamp);
    void* caps = gst_.sample_get_caps(sample);
    if (picture_sink == nullptr || caps == nullptr) {
      return;
    }

    void* structure = gst_.caps_get_structure(caps, 0);
    int width = 0;
    int height = 0;
    if (structure == nullptr ||
        !gst_.structure_get_int(structure, "width", &width) ||
        !gst_.structure_get_int(structure, "height", &height) || width <= 0 ||
        height <= 0) {
      return;
    }

    if (dmabufs_) {
      ShowDmabuf(buffer, width, height, pts_us, backlog, *picture_sink);
      return;
    }

    GstMapInfo map = {};
    if (!gst_.buffer_map(buffer, &map, kMapRead)) {
      return;
    }

    const size_t stride = map.size / static_cast<size_t>(height);
    if (stride >= static_cast<size_t>(width) * 4) {
      DecodedImage image;
      image.layout = PixelLayout::kRgba;
      image.planes[0] = map.data;
      image.strides[0] = static_cast<int>(stride);
      image.width = width;
      image.height = height;
      image.pts_us = pts_us;
      image.backlog = backlog;
      picture_sink->OnImage(image);
    }
    gst_.buffer_unmap(buffer, &map);
  }

  // A picture VA-API left on the GPU: its dmabuf, where in it the picture
  // lies, and the buffer, which the output keeps until Flutter is done.
  void ShowDmabuf(void* buffer, int width, int height, int64_t pts_us,
                  int backlog, PictureSink& sink) {
    void* memory = gst_.buffer_peek_memory(buffer, 0);
    if (memory == nullptr || !gst_.is_dmabuf_memory(memory)) {
      return;
    }

    DmabufFrame frame;
    frame.fd = gst_.dmabuf_memory_get_fd(memory);
    size_t memory_offset = 0;
    std::memcpy(&memory_offset,
                static_cast<uint8_t*>(memory) + kMemoryOffsetOffset,
                sizeof(memory_offset));
    frame.offset = static_cast<uint32_t>(memory_offset);
    frame.stride = static_cast<uint32_t>(width) * 4;
    const auto* meta = static_cast<const GstVideoMeta*>(
        gst_.buffer_get_meta(buffer, gst_.video_meta_api_get_type()));
    if (meta != nullptr && meta->stride[0] > 0) {
      frame.offset += static_cast<uint32_t>(meta->offset[0]);
      frame.stride = static_cast<uint32_t>(meta->stride[0]);
    }
    frame.fourcc = kDrmArgb8888;
    frame.modifier = kDrmModLinear;
    frame.owner = buffer;
    frame.keep = &KeepBuffer;
    frame.let_go = &LetGoOfBuffer;

    DecodedImage image;
    image.layout = PixelLayout::kGpu;
    image.gpu = &frame;
    image.width = width;
    image.height = height;
    image.pts_us = pts_us;
    image.backlog = backlog;
    sink.OnImage(image);
  }

  const Gst& gst_;
  const std::string decoder_;
  const bool dmabufs_;
  void* pipeline_ = nullptr;
  void* source_ = nullptr;
  void* sink_ = nullptr;
  void* bus_ = nullptr;
  std::atomic<PictureSink*> picture_sink_{nullptr};

  // The pts of each frame pushed and not out of the pipeline yet.
  mutable std::mutex pending_mutex_;
  std::condition_variable room_;
  struct PendingFrame {
    uint64_t stamp;
    int64_t pts_us;
  };
  std::deque<PendingFrame> pending_;
  uint64_t next_stamp_ = 0;
};

}  // namespace

BackendFactory GStreamerFactory() {
  return {
      "gstreamer",
      []() -> std::optional<std::string> {
        const Gst* gst = LoadGst();
        if (gst == nullptr) {
          return std::nullopt;
        }

        const std::vector<std::string> decoders = H264Decoders(*gst);
        if (decoders.empty()) {
          return std::nullopt;
        }
        return "gstreamer " + gst->version_text + " (" + Join(decoders) + ")";
      },
      []() -> std::unique_ptr<DecoderBackend> {
        const Gst* gst = LoadGst();
        if (gst == nullptr || H264Decoders(*gst).empty()) {
          return nullptr;
        }
        return std::make_unique<GStreamerBackend>(*gst, "decodebin");
      },
  };
}

namespace {

// Whether VA-API decodes here: its elements are there, and they start.
// They open the GPU at READY, so a system with the plugin and no working
// driver says so here, not halfway into a stream.
bool VaStarts(const Gst& gst) {
  if (!gst.has_dmabufs) {
    return false;
  }

  std::lock_guard<std::mutex> lock(RegistryMutex());
  if (!HasElement(gst, "vah264dec") || !HasElement(gst, "vapostproc")) {
    return false;
  }

  const std::string description =
      std::string("appsrc caps=\"") + kH264Caps + "\" ! " +
      Decoding(gst, "vah264dec", true) + " ! fakesink";
  GError* error = nullptr;
  void* pipeline = gst.parse_launch(description.c_str(), &error);
  if (error != nullptr) {
    g_clear_error(&error);
  }
  if (pipeline == nullptr) {
    return false;
  }

  constexpr int kStateReady = 2;
  const bool started =
      gst.element_set_state(pipeline, kStateReady) != kStateChangeFailure;
  gst.element_set_state(pipeline, kStateNull);
  gst.object_unref(pipeline);
  return started;
}

}  // namespace

bool GStreamerVaWorks() {
  static std::mutex mutex;
  static std::optional<bool> works;
  std::lock_guard<std::mutex> lock(mutex);
  if (!works) {
    const Gst* gst = LoadGst();
    if (gst == nullptr) {
      return false;
    }
    works = VaStarts(*gst);
  }
  return *works;
}

BackendFactory GStreamerVaFactory() {
  return {
      "gstreamer-va",
      []() -> std::optional<std::string> {
        const Gst* gst = LoadGst();
        if (gst == nullptr || !GStreamerVaWorks()) {
          return std::nullopt;
        }
        return "gstreamer " + gst->version_text + " (vah264dec, vapostproc)";
      },
      []() -> std::unique_ptr<DecoderBackend> {
        const Gst* gst = LoadGst();
        if (gst == nullptr || !GStreamerVaWorks()) {
          return nullptr;
        }
        return std::make_unique<GStreamerBackend>(*gst, "vah264dec", true);
      },
  };
}

BackendFactory GStreamerSoftwareFactory() {
  return {
      "gstreamer-software",
      []() -> std::optional<std::string> {
        const Gst* gst = LoadGst();
        if (gst == nullptr) {
          return std::nullopt;
        }

        const std::string decoder = SoftwareDecoder(*gst);
        if (decoder.empty()) {
          return std::nullopt;
        }
        return "gstreamer " + gst->version_text + " (" + decoder + ")";
      },
      []() -> std::unique_ptr<DecoderBackend> {
        const Gst* gst = LoadGst();
        if (gst == nullptr) {
          return nullptr;
        }

        const std::string decoder = SoftwareDecoder(*gst);
        if (decoder.empty()) {
          return nullptr;
        }
        return std::make_unique<GStreamerBackend>(*gst, decoder);
      },
  };
}

}  // namespace ferret_mirroring
