// The H.264 decoders Ferret looks for on Linux, best first.

#ifndef FERRET_MIRRORING_LINUX_BACKENDS_H_
#define FERRET_MIRRORING_LINUX_BACKENDS_H_

#include "../decoder_backend.h"

namespace ferret_mirroring {

// GStreamer's decodebin: the decoder with the highest rank, a hardware one
// (VA-API, NVDEC, V4L2) where the system has it. Id `gstreamer`.
BackendFactory GStreamerFactory();

// GStreamer with VA-API's decoder and post-processor, whose pictures stay
// on the GPU as dmabufs, for a DmabufPictureOutput. Id `gstreamer-va`.
BackendFactory GStreamerVaFactory();

// Whether VA-API decodes on this system: checked once, by starting it.
bool GStreamerVaWorks();

// The factories for pictures on the GPU (VA-API first, then the others,
// whose pictures are written into GPU buffers) or in memory, ordered by
// FERRET_H264_DECODER.
std::vector<BackendFactory> LinuxBackends(bool gpu);

// GStreamer with a software decoder named outright, avdec_h264 or
// openh264dec, for when a hardware one fails. Id `gstreamer-software`.
BackendFactory GStreamerSoftwareFactory();

// FFmpeg's libavcodec, called directly, for systems that have FFmpeg but
// not GStreamer's H.264 plugins. Id `libavcodec`.
BackendFactory LibavcodecFactory();

}  // namespace ferret_mirroring

#endif  // FERRET_MIRRORING_LINUX_BACKENDS_H_
