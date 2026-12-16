#include "linux_backends.h"

#include <cstdlib>

namespace ferret_mirroring {

std::vector<BackendFactory> PlatformBackends() {
  const char* choice = std::getenv("FERRET_H264_DECODER");
  return OrderBackends(
      {GStreamerFactory(), GStreamerSoftwareFactory(), LibavcodecFactory()},
      choice != nullptr ? choice : "");
}

}  // namespace ferret_mirroring
