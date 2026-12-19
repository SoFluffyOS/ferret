// The H.264 decoders Ferret looks for on Windows.

#ifndef FERRET_MIRRORING_WINDOWS_BACKENDS_H_
#define FERRET_MIRRORING_WINDOWS_BACKENDS_H_

#include <memory>

#include "../decoder_backend.h"
#include "d3d_device.h"

namespace ferret_mirroring {

// Windows' own H.264 decoder (msmpeg2vdec.dll), through Media Foundation,
// which Windows N editions only have with the Media Feature Pack. Id
// `media-foundation`. With [device], it decodes on that GPU and leaves its
// pictures there, for a D3dPictureOutput on the same device.
BackendFactory MediaFoundationFactory(std::shared_ptr<D3dDevice> device);

// The factories for decoding on [device], or on the CPU when it is null,
// ordered by FERRET_H264_DECODER.
std::vector<BackendFactory> WindowsBackends(std::shared_ptr<D3dDevice> device);

}  // namespace ferret_mirroring

#endif  // FERRET_MIRRORING_WINDOWS_BACKENDS_H_
