// The H.264 decoders Ferret looks for on Windows.

#ifndef FERRET_MIRRORING_WINDOWS_BACKENDS_H_
#define FERRET_MIRRORING_WINDOWS_BACKENDS_H_

#include "../decoder_backend.h"

namespace ferret_mirroring {

// Windows' own H.264 decoder (msmpeg2vdec.dll), through Media Foundation,
// which Windows N editions only have with the Media Feature Pack. Id
// `media-foundation`.
BackendFactory MediaFoundationFactory();

}  // namespace ferret_mirroring

#endif  // FERRET_MIRRORING_WINDOWS_BACKENDS_H_
