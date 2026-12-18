// A D3D11 device for decoding and converting pictures, on the GPU Flutter
// draws with, so Flutter can open the textures it makes.

#ifndef FERRET_MIRRORING_D3D_DEVICE_H_
#define FERRET_MIRRORING_D3D_DEVICE_H_

#include <d3d11.h>
#include <wrl/client.h>

#include <memory>
#include <mutex>
#include <string>

namespace ferret_mirroring {

class D3dDevice {
 public:
  // A device on the adapter [adapter] names, or on the default adapter
  // when it is null. Null, with why in [error], where the GPU can't
  // decode or convert video, or FERRET_H264_GPU is 0.
  static std::shared_ptr<D3dDevice> Create(const LUID* adapter,
                                           std::string* error);

  ID3D11Device* device() const { return device_.Get(); }
  ID3D11VideoDevice* video_device() const { return video_device_.Get(); }

  // The immediate context and its video side, for whoever holds lock().
  ID3D11DeviceContext* context() const { return context_.Get(); }
  ID3D11VideoContext* video_context() const { return video_context_.Get(); }

  // Held around every use of the immediate context. Media Foundation uses
  // the device too, through its own lock: the device is multithread
  // protected for it.
  std::mutex& lock() { return lock_; }

 private:
  Microsoft::WRL::ComPtr<ID3D11Device> device_;
  Microsoft::WRL::ComPtr<ID3D11DeviceContext> context_;
  Microsoft::WRL::ComPtr<ID3D11VideoDevice> video_device_;
  Microsoft::WRL::ComPtr<ID3D11VideoContext> video_context_;
  std::mutex lock_;
};

}  // namespace ferret_mirroring

#endif  // FERRET_MIRRORING_D3D_DEVICE_H_
