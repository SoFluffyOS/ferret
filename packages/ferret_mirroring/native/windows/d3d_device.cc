#include "d3d_device.h"

#include <d3d10.h>
#include <dxgi.h>

#include <cstdio>
#include <cstdlib>

namespace ferret_mirroring {

namespace {

using Microsoft::WRL::ComPtr;

std::string Describe(const char* what, HRESULT result) {
  char text[96];
  std::snprintf(text, sizeof(text), "%s failed (0x%08lx)", what,
                static_cast<unsigned long>(result));
  return text;
}

// FERRET_H264_GPU=0 keeps pictures off the GPU, to compare or to get round
// a driver that gets them wrong.
bool GpuWanted() {
  char* value = nullptr;
  size_t length = 0;
  bool wanted = true;
  if (_dupenv_s(&value, &length, "FERRET_H264_GPU") == 0 && value != nullptr) {
    wanted = std::string(value) != "0";
  }
  std::free(value);
  return wanted;
}

ComPtr<IDXGIAdapter> FindAdapter(const LUID& luid) {
  ComPtr<IDXGIFactory1> factory;
  if (FAILED(CreateDXGIFactory1(IID_PPV_ARGS(&factory)))) {
    return nullptr;
  }

  ComPtr<IDXGIAdapter1> adapter;
  for (UINT index = 0;
       factory->EnumAdapters1(index, &adapter) != DXGI_ERROR_NOT_FOUND;
       index++) {
    DXGI_ADAPTER_DESC1 description = {};
    if (SUCCEEDED(adapter->GetDesc1(&description)) &&
        description.AdapterLuid.LowPart == luid.LowPart &&
        description.AdapterLuid.HighPart == luid.HighPart) {
      return adapter;
    }
    adapter.Reset();
  }
  return nullptr;
}

}  // namespace

std::shared_ptr<D3dDevice> D3dDevice::Create(const LUID* adapter,
                                             std::string* error) {
  if (!GpuWanted()) {
    *error = "FERRET_H264_GPU is 0";
    return nullptr;
  }

  ComPtr<IDXGIAdapter> chosen;
  if (adapter != nullptr) {
    chosen = FindAdapter(*adapter);
  }

  auto created = std::make_shared<D3dDevice>();
  const D3D_FEATURE_LEVEL levels[] = {D3D_FEATURE_LEVEL_11_1,
                                      D3D_FEATURE_LEVEL_11_0};
  const UINT flags =
      D3D11_CREATE_DEVICE_VIDEO_SUPPORT | D3D11_CREATE_DEVICE_BGRA_SUPPORT;
  HRESULT result = D3D11CreateDevice(
      chosen.Get(),
      chosen ? D3D_DRIVER_TYPE_UNKNOWN : D3D_DRIVER_TYPE_HARDWARE, nullptr,
      flags, levels, ARRAYSIZE(levels), D3D11_SDK_VERSION, &created->device_,
      nullptr, &created->context_);
  if (FAILED(result)) {
    *error = Describe("D3D11CreateDevice", result);
    return nullptr;
  }

  if (FAILED(created->device_.As(&created->video_device_)) ||
      FAILED(created->context_.As(&created->video_context_))) {
    *error = "the GPU has no video processing";
    return nullptr;
  }

  // Media Foundation's decoder calls in from threads of its own.
  ComPtr<ID3D10Multithread> multithread;
  if (SUCCEEDED(created->device_.As(&multithread))) {
    multithread->SetMultithreadProtected(TRUE);
  }
  return created;
}

}  // namespace ferret_mirroring
