// Decodes mirrored screens with GStreamer or libavcodec, each into a
// Flutter texture of its own: dmabufs Flutter draws as they are, from
// VA-API or written by the CPU, or where the GPU can't take them, a pixel
// buffer Flutter copies up.

#include "include/ferret_mirroring/ferret_mirroring_plugin.h"

#include <flutter_linux/flutter_linux.h>
#include <gtk/gtk.h>

#include <unistd.h>

#include <cstdlib>
#include <cstring>
#include <functional>
#include <map>
#include <memory>
#include <string>
#include <thread>
#include <utility>
#include <vector>

#include <sofluffy_texture/sofluffy_texture.h>

#include "../native/decoder_session.h"
#include "../native/linux/dmabuf_picture_output.h"
#include "../native/linux/gbm_buffers.h"
#include "../native/linux/linux_backends.h"
#include "../native/picture_store.h"
#include "messages.g.h"

using ferret_mirroring::BackendFactory;
using ferret_mirroring::ConfigureResult;
using ferret_mirroring::DecoderSession;
using ferret_mirroring::DmabufPictureOutput;
using ferret_mirroring::DmabufPlane;
using ferret_mirroring::DmabufPresenter;
using ferret_mirroring::GbmBuffers;
using ferret_mirroring::LinuxBackends;
using ferret_mirroring::PictureOutput;
using ferret_mirroring::PictureStore;

// A texture Flutter copies the newest picture of a store from.
G_DECLARE_FINAL_TYPE(FerretMirroringTexture, ferret_mirroring_texture,
                     FERRET_MIRRORING, TEXTURE, FlPixelBufferTexture)

struct _FerretMirroringTexture {
  FlPixelBufferTexture parent_instance;
  std::shared_ptr<PictureStore>* store;
};

G_DEFINE_TYPE(FerretMirroringTexture, ferret_mirroring_texture,
              fl_pixel_buffer_texture_get_type())

// On Flutter's render thread.
static gboolean ferret_mirroring_texture_copy_pixels(
    FlPixelBufferTexture* texture, const uint8_t** buffer, uint32_t* width,
    uint32_t* height, GError** error) {
  FerretMirroringTexture* self = FERRET_MIRRORING_TEXTURE(texture);
  const uint8_t* pixels = (*self->store)->Acquire(width, height);
  if (pixels == nullptr) {
    g_set_error_literal(error, g_quark_from_static_string("ferret_mirroring"),
                        0, "No picture yet");
    return FALSE;
  }

  *buffer = pixels;
  return TRUE;
}

static void ferret_mirroring_texture_finalize(GObject* object) {
  FerretMirroringTexture* self = FERRET_MIRRORING_TEXTURE(object);
  delete self->store;
  G_OBJECT_CLASS(ferret_mirroring_texture_parent_class)->finalize(object);
}

static void ferret_mirroring_texture_class_init(
    FerretMirroringTextureClass* klass) {
  FL_PIXEL_BUFFER_TEXTURE_CLASS(klass)->copy_pixels =
      ferret_mirroring_texture_copy_pixels;
  G_OBJECT_CLASS(klass)->finalize = ferret_mirroring_texture_finalize;
}

static void ferret_mirroring_texture_init(FerretMirroringTexture* self) {}

static FerretMirroringTexture* ferret_mirroring_texture_new(
    std::shared_ptr<PictureStore> store) {
  auto* self = FERRET_MIRRORING_TEXTURE(
      g_object_new(ferret_mirroring_texture_get_type(), nullptr));
  self->store = new std::shared_ptr<PictureStore>(std::move(store));
  return self;
}

namespace {

// The generated Flutter API calls hold their task, channel and API until
// someone finishes them, so every call gets one of these even though
// nobody needs Dart's answer.
void OnDecodedSent(GObject* api, GAsyncResult* result, gpointer user_data) {
  g_autoptr(GError) error = nullptr;
  g_autoptr(FerretMirroringMirrorDecoderFlutterApiOnDecodedResponse) response =
      ferret_mirroring_mirror_decoder_flutter_api_on_decoded_finish(
          FERRET_MIRRORING_MIRROR_DECODER_FLUTTER_API(api), result, &error);
}

void OnDecodeErrorSent(GObject* api, GAsyncResult* result,
                       gpointer user_data) {
  g_autoptr(GError) error = nullptr;
  g_autoptr(FerretMirroringMirrorDecoderFlutterApiOnDecodeErrorResponse)
      response = ferret_mirroring_mirror_decoder_flutter_api_on_decode_error_finish(
          FERRET_MIRRORING_MIRROR_DECODER_FLUTTER_API(api), result, &error);
}

// Runs [task] on the main loop, where Flutter's channels live.
void RunOnMainThread(std::function<void()> task) {
  g_main_context_invoke_full(
      nullptr, G_PRIORITY_DEFAULT,
      [](gpointer data) -> gboolean {
        (*static_cast<std::function<void()>*>(data))();
        return G_SOURCE_REMOVE;
      },
      new std::function<void()>(std::move(task)),
      [](gpointer data) { delete static_cast<std::function<void()>*>(data); });
}

// FERRET_H264_GPU=0 keeps pictures off the GPU, to compare or to get round
// a driver that gets them wrong.
bool GpuWanted() {
  const char* wanted = std::getenv("FERRET_H264_GPU");
  return wanted == nullptr || std::strcmp(wanted, "0") != 0;
}

// Shows a DmabufPictureOutput's buffers with sofluffy_texture.
class SharedBuffers : public DmabufPresenter {
 public:
  SftTexture* texture = nullptr;

  bool SetBuffers(uint32_t generation, uint32_t width, uint32_t height,
                  uint32_t fourcc, uint64_t modifier, const DmabufPlane* planes,
                  size_t count) override {
    std::vector<SftDmabuf> buffers;
    for (size_t index = 0; index < count; index++) {
      buffers.push_back({planes[index].fd, planes[index].stride,
                         planes[index].offset});
    }
    return sft_texture_set_dmabufs(texture, generation, width, height, fourcc,
                                   modifier, buffers.data(), buffers.size());
  }

  void Present(uint32_t generation, int32_t index) override {
    sft_texture_present(texture, generation, index, -1);
  }
};

// Everything the plugin holds, touched on the main thread only. Work from
// other threads reaches it through a weak pointer, so nothing runs once
// the plugin is gone.
struct State {
  // One texture and the decoder drawing on it.
  struct Decoding {
    // On the GPU.
    std::unique_ptr<DmabufPictureOutput> gpu;
    std::unique_ptr<SharedBuffers> shared;
    // In memory, where the GPU can't take the pictures.
    std::shared_ptr<PictureStore> store;
    FlTexture* texture = nullptr;
    std::unique_ptr<DecoderSession> session;
    // Tells this decoder from an earlier one, so a picture from one that
    // is gone is never told.
    int generation = 0;
  };

  FlTextureRegistrar* textures = nullptr;
  FerretMirroringMirrorDecoderFlutterApi* flutter_api = nullptr;
  std::map<int64_t, Decoding> decoders;
  int generation = 0;

  ~State() {
    while (!decoders.empty()) {
      Close(decoders.begin()->first);
    }
    g_clear_object(&flutter_api);
    g_clear_object(&textures);
  }

  Decoding* Find(int64_t texture_id) {
    const auto found = decoders.find(texture_id);
    if (found == decoders.end()) {
      return nullptr;
    }
    return &found->second;
  }

  // [texture_id]'s decoder when it is still the one [generation] made.
  Decoding* Holding(int64_t texture_id, int generation) {
    Decoding* decoding = Find(texture_id);
    if (decoding == nullptr || decoding->generation != generation) {
      return nullptr;
    }
    return decoding;
  }

  void Close(int64_t texture_id) {
    const auto found = decoders.find(texture_id);
    if (found == decoders.end()) {
      return;
    }

    // Joins the decoding thread: nothing touches the store after this.
    found->second.session.reset();
    if (found->second.gpu) {
      // Every buffer is the output's again once this returns.
      sft_texture_dispose(found->second.shared->texture);
      decoders.erase(found);
      return;
    }

    FlTexture* texture = found->second.texture;
    decoders.erase(found);

    fl_texture_registrar_unregister_texture(textures, texture);
    // The render thread may be copying its last picture right now: the
    // texture, and the pixels it holds, stay a moment longer.
    g_timeout_add_seconds(
        1,
        [](gpointer data) -> gboolean {
          g_object_unref(data);
          return G_SOURCE_REMOVE;
        },
        texture);
  }
};

}  // namespace

#define FERRET_MIRRORING_PLUGIN(obj)                                     \
  (G_TYPE_CHECK_INSTANCE_CAST((obj), ferret_mirroring_plugin_get_type(), \
                              FerretMirroringPlugin))

struct _FerretMirroringPlugin {
  GObject parent_instance;
  std::shared_ptr<State>* state;
};

G_DEFINE_TYPE(FerretMirroringPlugin, ferret_mirroring_plugin,
              g_object_get_type())

static std::shared_ptr<State>& state_of(gpointer user_data) {
  return *static_cast<FerretMirroringPlugin*>(user_data)->state;
}

// Sets [decoding] up on the GPU: GPU buffers of its own, which pictures
// from the CPU need, and a sofluffy_texture texture. -1 where there are
// none.
static int64_t on_gpu(State& state, State::Decoding& decoding) {
  if (!GpuWanted()) {
    return -1;
  }

  std::unique_ptr<GbmBuffers> own = GbmBuffers::Open();
  if (!own) {
    return -1;
  }

  auto shared = std::make_unique<SharedBuffers>();
  auto output =
      std::make_unique<DmabufPictureOutput>(std::move(own), shared.get());
  shared->texture = sft_texture_create(
      state.textures,
      [](gpointer output, uint32_t generation, int32_t index, int fence_fd) {
        // The drawing that sampled it last is long done by the time the
        // buffer is written again: three of them take turns.
        if (fence_fd >= 0) {
          close(fence_fd);
        }
        static_cast<DmabufPictureOutput*>(output)->Released(generation, index);
      },
      output.get());
  if (shared->texture == nullptr) {
    return -1;
  }

  decoding.gpu = std::move(output);
  decoding.shared = std::move(shared);
  return sft_texture_id(decoding.shared->texture);
}

// Sets [decoding] up with a pixel buffer texture. -1 when Flutter refused
// it.
static int64_t on_cpu(State& state, State::Decoding& decoding) {
  auto store = std::make_shared<PictureStore>();
  FerretMirroringTexture* texture = ferret_mirroring_texture_new(store);
  if (!fl_texture_registrar_register_texture(state.textures,
                                             FL_TEXTURE(texture))) {
    g_object_unref(texture);
    return -1;
  }

  decoding.store = store;
  decoding.texture = FL_TEXTURE(texture);
  return fl_texture_get_id(FL_TEXTURE(texture));
}

static FerretMirroringMirrorDecoderHostApiCreateResponse* handle_create(
    gpointer user_data) {
  std::shared_ptr<State>& state = state_of(user_data);
  State::Decoding made;
  int64_t texture_id = on_gpu(*state, made);
  const bool gpu = texture_id >= 0;
  if (!gpu) {
    texture_id = on_cpu(*state, made);
  }
  if (texture_id < 0) {
    return ferret_mirroring_mirror_decoder_host_api_create_response_new_error(
        "no_texture", "Flutter didn't take the texture", nullptr);
  }
  const int generation = ++state->generation;
  std::weak_ptr<State> weak = state;
  DecoderSession::Callbacks callbacks;
  callbacks.on_picture = [weak, generation, texture_id, gpu](
                             int64_t pts_us, int width, int height) {
    RunOnMainThread([weak, generation, texture_id, gpu, pts_us, width,
                     height] {
      std::shared_ptr<State> state = weak.lock();
      if (!state) {
        return;
      }
      State::Decoding* decoding = state->Holding(texture_id, generation);
      if (decoding == nullptr) {
        return;
      }

      // sofluffy_texture tells Flutter itself.
      if (!gpu) {
        fl_texture_registrar_mark_texture_frame_available(state->textures,
                                                          decoding->texture);
      }
      ferret_mirroring_mirror_decoder_flutter_api_on_decoded(
          state->flutter_api, texture_id, pts_us, width, height, nullptr,
          OnDecodedSent, nullptr);
    });
  };
  callbacks.on_error = [weak, generation, texture_id](int status) {
    RunOnMainThread([weak, generation, texture_id, status] {
      std::shared_ptr<State> state = weak.lock();
      if (!state || state->Holding(texture_id, generation) == nullptr) {
        return;
      }

      ferret_mirroring_mirror_decoder_flutter_api_on_decode_error(
          state->flutter_api, texture_id, status, nullptr, OnDecodeErrorSent,
          nullptr);
    });
  };
  callbacks.on_backend = [](const std::string& id) {
    g_message("ferret_mirroring: decoding with %s", id.c_str());
  };
  State::Decoding& decoding = state->decoders[texture_id];
  decoding = std::move(made);
  decoding.generation = generation;
  PictureOutput* output = decoding.store.get();
  if (decoding.gpu) {
    output = decoding.gpu.get();
  }
  decoding.session = std::make_unique<DecoderSession>(LinuxBackends(gpu),
                                                      output, callbacks);
  return ferret_mirroring_mirror_decoder_host_api_create_response_new(
      texture_id);
}

// Opening a decoder can take a while: the answer comes once it is open,
// and the main loop goes on meanwhile.
static void handle_configure(
    int64_t texture_id, const uint8_t* sps, size_t sps_length,
    const uint8_t* pps, size_t pps_length,
    FerretMirroringMirrorDecoderHostApiResponseHandle* response_handle,
    gpointer user_data) {
  State::Decoding* decoding = state_of(user_data)->Find(texture_id);
  if (decoding == nullptr) {
    ferret_mirroring_mirror_decoder_host_api_respond_error_configure(
        response_handle, "no_decoder", "Call create first", nullptr);
    return;
  }

  g_object_ref(response_handle);
  decoding->session->ConfigureAsync(
      ferret_mirroring::Bytes(sps, sps + sps_length),
      ferret_mirroring::Bytes(pps, pps + pps_length),
      [response_handle](ConfigureResult result, const std::string& detail) {
        RunOnMainThread([response_handle, result, detail] {
          if (result == ConfigureResult::kReady) {
            ferret_mirroring_mirror_decoder_host_api_respond_configure(
                response_handle);
            g_object_unref(response_handle);
            return;
          }

          if (result == ConfigureResult::kSuperseded) {
            ferret_mirroring_mirror_decoder_host_api_respond_error_configure(
                response_handle, "decoder_superseded", detail.c_str(),
                nullptr);
            g_object_unref(response_handle);
            return;
          }

          const char* code = "decoder_refused";
          if (result == ConfigureResult::kNoDecoder) {
            code = "decoder_missing";
          }
          g_warning("ferret_mirroring: no decoder for the mirrored screen: %s",
                    detail.c_str());
          ferret_mirroring_mirror_decoder_host_api_respond_error_configure(
              response_handle, code, detail.c_str(), nullptr);
          g_object_unref(response_handle);
        });
      });
}

static FerretMirroringMirrorDecoderHostApiDecodeResponse* handle_decode(
    int64_t texture_id, const uint8_t* data, size_t data_length,
    int64_t pts_us, gboolean keyframe, gpointer user_data) {
  State::Decoding* decoding = state_of(user_data)->Find(texture_id);
  if (decoding != nullptr) {
    decoding->session->Decode(data, data_length, pts_us, keyframe);
  }
  return ferret_mirroring_mirror_decoder_host_api_decode_response_new();
}

static FerretMirroringMirrorDecoderHostApiDisposeResponse* handle_dispose(
    int64_t texture_id, gpointer user_data) {
  state_of(user_data)->Close(texture_id);
  return ferret_mirroring_mirror_decoder_host_api_dispose_response_new();
}

static void handle_save_picture(
    int64_t texture_id, const gchar* path,
    FerretMirroringMirrorDecoderHostApiResponseHandle* response_handle,
    gpointer user_data) {
  State::Decoding* decoding = state_of(user_data)->Find(texture_id);
  std::vector<uint8_t> rgba;
  int width = 0;
  int height = 0;
  if (decoding == nullptr ||
      !(decoding->gpu ? static_cast<PictureOutput*>(decoding->gpu.get())
                      : decoding->store.get())
           ->Snapshot(&rgba, &width, &height)) {
    ferret_mirroring_mirror_decoder_host_api_respond_save_picture(
        response_handle, FALSE);
    return;
  }

  g_autofree gchar* folder = g_path_get_dirname(path);
  g_mkdir_with_parents(folder, 0755);
  g_autoptr(GdkPixbuf) pixbuf = gdk_pixbuf_new_from_data(
      rgba.data(), GDK_COLORSPACE_RGB, TRUE, 8, width, height, width * 4,
      nullptr, nullptr);
  g_autoptr(GError) error = nullptr;
  const gboolean saved =
      gdk_pixbuf_save(pixbuf, path, "png", &error, nullptr);
  ferret_mirroring_mirror_decoder_host_api_respond_save_picture(
      response_handle, saved);
}

static FerretMirroringMirrorDecoderHostApiCanFullScreenResponse*
handle_can_full_screen(gpointer user_data) {
  return ferret_mirroring_mirror_decoder_host_api_can_full_screen_response_new(
      FALSE);
}

static FerretMirroringMirrorDecoderHostApiIsFullScreenResponse*
handle_is_full_screen(gpointer user_data) {
  return ferret_mirroring_mirror_decoder_host_api_is_full_screen_response_new(
      FALSE);
}

static FerretMirroringMirrorDecoderHostApiSetFullScreenResponse*
handle_set_full_screen(gboolean full_screen, gpointer user_data) {
  return ferret_mirroring_mirror_decoder_host_api_set_full_screen_response_new();
}

// Only the best decoder is looked for, so the others' libraries stay
// unloaded. Loading GStreamer the first time builds its plugin registry,
// which can take seconds: the probe runs on a thread of its own.
static void handle_support(
    FerretMirroringDecoderSupportHostApiResponseHandle* response_handle,
    gpointer user_data) {
  g_object_ref(response_handle);
  std::thread([response_handle] {
    std::vector<std::string> found;
    for (const BackendFactory& factory : LinuxBackends(GpuWanted())) {
      if (auto description = factory.probe()) {
        found.push_back(*description);
        break;
      }
    }

    RunOnMainThread([response_handle, found] {
      g_autoptr(FlValue) decoders = fl_value_new_list();
      for (const std::string& description : found) {
        fl_value_append_take(decoders,
                             fl_value_new_string(description.c_str()));
      }
      g_autoptr(FerretMirroringNativeDecoderSupport) support =
          ferret_mirroring_native_decoder_support_new(decoders);
      ferret_mirroring_decoder_support_host_api_respond_support(
          response_handle, support);
      g_object_unref(response_handle);
    });
  }).detach();
}

static void ferret_mirroring_plugin_dispose(GObject* object) {
  FerretMirroringPlugin* self = FERRET_MIRRORING_PLUGIN(object);
  delete self->state;
  self->state = nullptr;
  G_OBJECT_CLASS(ferret_mirroring_plugin_parent_class)->dispose(object);
}

static void ferret_mirroring_plugin_class_init(FerretMirroringPluginClass* klass) {
  G_OBJECT_CLASS(klass)->dispose = ferret_mirroring_plugin_dispose;
}

static void ferret_mirroring_plugin_init(FerretMirroringPlugin* self) {
  self->state = new std::shared_ptr<State>(std::make_shared<State>());
}

void ferret_mirroring_plugin_register_with_registrar(
    FlPluginRegistrar* registrar) {
  FerretMirroringPlugin* plugin = FERRET_MIRRORING_PLUGIN(
      g_object_new(ferret_mirroring_plugin_get_type(), nullptr));
  FlBinaryMessenger* messenger = fl_plugin_registrar_get_messenger(registrar);
  std::shared_ptr<State>& state = *plugin->state;
  state->textures = FL_TEXTURE_REGISTRAR(
      g_object_ref(fl_plugin_registrar_get_texture_registrar(registrar)));
  state->flutter_api =
      ferret_mirroring_mirror_decoder_flutter_api_new(messenger, nullptr);

  static FerretMirroringMirrorDecoderHostApiVTable decoder_vtable = {
      .create = handle_create,
      .configure = handle_configure,
      .decode = handle_decode,
      .dispose = handle_dispose,
      .save_picture = handle_save_picture,
      .can_full_screen = handle_can_full_screen,
      .is_full_screen = handle_is_full_screen,
      .set_full_screen = handle_set_full_screen,
  };
  ferret_mirroring_mirror_decoder_host_api_set_method_handlers(
      messenger, nullptr, &decoder_vtable, g_object_ref(plugin),
      g_object_unref);

  static FerretMirroringDecoderSupportHostApiVTable support_vtable = {
      .support = handle_support,
  };
  ferret_mirroring_decoder_support_host_api_set_method_handlers(
      messenger, nullptr, &support_vtable, g_object_ref(plugin),
      g_object_unref);

  g_object_unref(plugin);
}
