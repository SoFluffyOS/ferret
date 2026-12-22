// Pictures for Flutter that stay on the GPU: the GPU's video processor
// turns each NV12 picture into BGRA in one of a few shared textures, which
// Flutter opens on its own device and draws without a copy.

#ifndef FERRET_MIRRORING_D3D_PICTURE_OUTPUT_H_
#define FERRET_MIRRORING_D3D_PICTURE_OUTPUT_H_

#include <d3d11.h>
#include <wrl/client.h>

#include <cstdint>
#include <memory>
#include <mutex>
#include <vector>

#include "../picture_store.h"
#include "d3d_device.h"

namespace ferret_mirroring {

// A picture a decoder left on the GPU, for DecodedImage::gpu: one slice of
// an NV12 texture (array), and the part of it that is the picture.
struct D3dFrame {
  ID3D11Texture2D* texture = nullptr;
  UINT subresource = 0;
  RECT visible = {0, 0, 0, 0};
};

// What shows the textures: in Ferret, a sofluffy_texture texture.
class D3dPresenter {
 public:
  virtual ~D3dPresenter() = default;

  // [count] textures of one size, as set [generation]. False when they
  // can't be shown.
  virtual bool SetTextures(uint32_t generation,
                           ID3D11Texture2D* const* textures, size_t count) = 0;

  // Shows texture [index] of set [generation], drawn and done.
  virtual void Present(uint32_t generation, int32_t index) = 0;
};

class D3dPictureOutput : public PictureOutput {
 public:
  // Textures in a set: one Flutter draws, one waiting, one being drawn.
  static constexpr size_t kBuffers = 3;

  D3dPictureOutput(std::shared_ptr<D3dDevice> device, D3dPresenter* presenter);
  ~D3dPictureOutput() override;

  D3dPictureOutput(const D3dPictureOutput&) = delete;
  D3dPictureOutput& operator=(const D3dPictureOutput&) = delete;

  // Takes a kGpu image of a D3dFrame on this output's device, or an NV12
  // one in memory, which goes up to the GPU first.
  bool Put(const DecodedImage& image) override;

  bool Snapshot(std::vector<uint8_t>* rgba, int* width, int* height) override;

  // Flutter is done with texture [index] of set [generation]. Any thread.
  void Released(uint32_t generation, int32_t index);

 private:
  struct Source {
    ID3D11Texture2D* texture;
    UINT subresource;
    RECT visible;
  };

  bool Upload(const DecodedImage& image, Source* source);
  bool MakeSet(int width, int height);
  bool MakeProcessor(const D3D11_TEXTURE2D_DESC& input, int width,
                     int height);
  bool Convert(const Source& source, int32_t index, const DecodedImage& image);
  void SetColours(const DecodedImage& image);
  // Waits for the GPU to finish what was asked of it, so Flutter's device
  // never reads a texture half drawn.
  void Finish();
  int32_t TakeFree();

  std::shared_ptr<D3dDevice> device_;
  D3dPresenter* presenter_;

  // Only Put and Snapshot touch these, under the device's lock.
  Microsoft::WRL::ComPtr<ID3D11Texture2D> buffers_[kBuffers];
  Microsoft::WRL::ComPtr<ID3D11VideoProcessorOutputView> views_[kBuffers];
  Microsoft::WRL::ComPtr<ID3D11VideoProcessorEnumerator> enumerator_;
  Microsoft::WRL::ComPtr<ID3D11VideoProcessor> processor_;
  Microsoft::WRL::ComPtr<ID3D11Texture2D> upload_staging_;
  Microsoft::WRL::ComPtr<ID3D11Texture2D> upload_;
  Microsoft::WRL::ComPtr<ID3D11Texture2D> snapshot_;
  Microsoft::WRL::ComPtr<ID3D11Query> done_;
  D3D11_TEXTURE2D_DESC processor_input_ = {};
  int width_ = 0;
  int height_ = 0;
  int processor_width_ = 0;
  int processor_height_ = 0;
  int32_t shown_ = -1;

  // Released runs on Flutter's raster thread: it only touches these.
  std::mutex free_mutex_;
  uint32_t generation_ = 0;
  bool free_[kBuffers] = {};
};

}  // namespace ferret_mirroring

#endif  // FERRET_MIRRORING_D3D_PICTURE_OUTPUT_H_
