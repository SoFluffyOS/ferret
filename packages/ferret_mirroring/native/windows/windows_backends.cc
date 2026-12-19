#include "windows_backends.h"

#include <cstdlib>

namespace ferret_mirroring {

std::vector<BackendFactory> PlatformBackends() {
  return WindowsBackends(nullptr);
}

std::vector<BackendFactory> WindowsBackends(std::shared_ptr<D3dDevice> device) {
  char* choice = nullptr;
  size_t length = 0;
  std::string wanted;
  if (_dupenv_s(&choice, &length, "FERRET_H264_DECODER") == 0 &&
      choice != nullptr) {
    wanted = choice;
  }
  std::free(choice);
  return OrderBackends({MediaFoundationFactory(std::move(device))}, wanted);
}

}  // namespace ferret_mirroring
