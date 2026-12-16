// H.264 access units in Annex-B form, as the mirroring feeds deliver them.

#ifndef FERRET_MIRRORING_ANNEX_B_H_
#define FERRET_MIRRORING_ANNEX_B_H_

#include <cstddef>
#include <cstdint>
#include <vector>

namespace ferret_mirroring {

using Bytes = std::vector<uint8_t>;

// NAL unit types this code looks for.
constexpr int kNalIdrSlice = 5;
constexpr int kNalSps = 7;
constexpr int kNalPps = 8;

// Whether [data] holds a NAL unit of [type], after any start code.
bool ContainsNal(const uint8_t* data, size_t size, int type);

// The access unit as a decoder needs it: AirPlay and Ferret's own feeds
// send the parameter sets once, outside the pictures, so a keyframe that
// doesn't carry both gets [sps] and [pps] (without start codes) in front.
Bytes WithParameterSets(const Bytes& sps, const Bytes& pps,
                        const uint8_t* data, size_t size, bool keyframe);

// The parameter sets alone, each behind a 4-byte start code.
Bytes ParameterSets(const Bytes& sps, const Bytes& pps);

// What an SPS's VUI says about its colours, when the encoder said it.
struct SpsColor {
  // H.264's matrix_coefficients: 1 is BT.709, 5 and 6 are BT.601, 0 when
  // the SPS doesn't say.
  int matrix = 0;

  // video_full_range_flag, when the SPS says.
  bool has_range = false;
  bool full_range = false;
};

// Reads [sps] (one NAL unit, without a start code) up to its colour
// description. All defaults when it has none or doesn't parse.
SpsColor ReadSpsColor(const Bytes& sps);

}  // namespace ferret_mirroring

#endif  // FERRET_MIRRORING_ANNEX_B_H_
