#include "linux_backends.h"

#include <cstdlib>

namespace ferret_mirroring {

std::vector<BackendFactory> PlatformBackends() { return LinuxBackends(false); }

std::vector<BackendFactory> LinuxBackends(bool gpu) {
  const char* choice = std::getenv("FERRET_H264_DECODER");
  std::vector<BackendFactory> factories;
  if (gpu) {
    factories.push_back(GStreamerVaFactory());
  }
  factories.push_back(GStreamerFactory());
  factories.push_back(GStreamerSoftwareFactory());
  factories.push_back(LibavcodecFactory());
  return OrderBackends(std::move(factories), choice != nullptr ? choice : "");
}

}  // namespace ferret_mirroring
