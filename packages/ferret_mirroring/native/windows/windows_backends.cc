#include "windows_backends.h"

#include <cstdlib>

namespace ferret_mirroring {

std::vector<BackendFactory> PlatformBackends() {
  char* choice = nullptr;
  size_t length = 0;
  std::string wanted;
  if (_dupenv_s(&choice, &length, "FERRET_H264_DECODER") == 0 &&
      choice != nullptr) {
    wanted = choice;
  }
  std::free(choice);
  return OrderBackends({MediaFoundationFactory()}, wanted);
}

}  // namespace ferret_mirroring
