#include "annex_b.h"

#include <utility>

namespace ferret_mirroring {

namespace {

const uint8_t kStartCode[] = {0, 0, 0, 1};

void Append(Bytes& out, const uint8_t* data, size_t size) {
  out.insert(out.end(), data, data + size);
}

// Reads an RBSP bit by bit. Past the end, every read fails and the reader
// stays failed.
class BitReader {
 public:
  explicit BitReader(Bytes rbsp) : rbsp_(std::move(rbsp)) {}

  bool ok() const { return ok_; }

  uint32_t Bits(int count) {
    uint32_t value = 0;
    for (int index = 0; index < count; index++) {
      value = (value << 1) | Bit();
    }
    return value;
  }

  uint32_t Bit() {
    if (position_ >= rbsp_.size() * 8) {
      ok_ = false;
      return 0;
    }

    const uint32_t bit = (rbsp_[position_ / 8] >> (7 - position_ % 8)) & 1;
    position_++;
    return bit;
  }

  // Exp-Golomb, unsigned.
  uint32_t Ue() {
    int zeros = 0;
    while (ok_ && Bit() == 0) {
      zeros++;
      if (zeros > 31) {
        ok_ = false;
        return 0;
      }
    }
    if (!ok_) {
      return 0;
    }
    return (1u << zeros) - 1 + Bits(zeros);
  }

  // Exp-Golomb, signed.
  int32_t Se() {
    const uint32_t code = Ue();
    if (code % 2 == 1) {
      return static_cast<int32_t>((code + 1) / 2);
    }
    return -static_cast<int32_t>(code / 2);
  }

 private:
  Bytes rbsp_;
  size_t position_ = 0;
  bool ok_ = true;
};

// The NAL unit's payload without its header byte and without the
// emulation prevention bytes (00 00 03).
Bytes Rbsp(const Bytes& nal) {
  Bytes rbsp;
  rbsp.reserve(nal.size());
  int zeros = 0;
  for (size_t index = 1; index < nal.size(); index++) {
    const uint8_t byte = nal[index];
    if (zeros >= 2 && byte == 3) {
      zeros = 0;
      continue;
    }

    zeros = byte == 0 ? zeros + 1 : 0;
    rbsp.push_back(byte);
  }
  return rbsp;
}

void SkipScalingList(BitReader& reader, int size) {
  int last = 8;
  int next = 8;
  for (int index = 0; index < size && reader.ok(); index++) {
    if (next != 0) {
      next = (last + reader.Se() + 256) % 256;
    }
    if (next != 0) {
      last = next;
    }
  }
}

}  // namespace

SpsColor ReadSpsColor(const Bytes& sps) {
  SpsColor color;
  if (sps.size() < 4 || (sps[0] & 0x1f) != kNalSps) {
    return color;
  }

  BitReader reader(Rbsp(sps));
  const uint32_t profile = reader.Bits(8);
  reader.Bits(16);  // constraint flags, level
  reader.Ue();      // seq_parameter_set_id
  switch (profile) {
    case 100:
    case 110:
    case 122:
    case 244:
    case 44:
    case 83:
    case 86:
    case 118:
    case 128:
    case 138:
    case 139:
    case 134:
    case 135: {
      const uint32_t chroma_format = reader.Ue();
      if (chroma_format == 3) {
        reader.Bit();  // separate_colour_plane_flag
      }
      reader.Ue();   // bit_depth_luma_minus8
      reader.Ue();   // bit_depth_chroma_minus8
      reader.Bit();  // qpprime_y_zero_transform_bypass_flag
      if (reader.Bit()) {
        const int lists = chroma_format == 3 ? 12 : 8;
        for (int list = 0; list < lists && reader.ok(); list++) {
          if (reader.Bit()) {
            SkipScalingList(reader, list < 6 ? 16 : 64);
          }
        }
      }
      break;
    }
    default:
      break;
  }

  reader.Ue();  // log2_max_frame_num_minus4
  const uint32_t order_type = reader.Ue();
  if (order_type == 0) {
    reader.Ue();  // log2_max_pic_order_cnt_lsb_minus4
  }
  if (order_type == 1) {
    reader.Bit();
    reader.Se();
    reader.Se();
    const uint32_t cycle = reader.Ue();
    for (uint32_t index = 0; index < cycle && reader.ok(); index++) {
      reader.Se();
    }
  }

  reader.Ue();   // max_num_ref_frames
  reader.Bit();  // gaps_in_frame_num_value_allowed_flag
  reader.Ue();   // pic_width_in_mbs_minus1
  reader.Ue();   // pic_height_in_map_units_minus1
  if (!reader.Bit()) {
    reader.Bit();  // mb_adaptive_frame_field_flag
  }
  reader.Bit();  // direct_8x8_inference_flag
  if (reader.Bit()) {
    reader.Ue();
    reader.Ue();
    reader.Ue();
    reader.Ue();
  }
  if (!reader.Bit() || !reader.ok()) {
    return color;
  }

  if (reader.Bit() && reader.Bits(8) == 255) {
    reader.Bits(32);  // sar_width, sar_height
  }
  if (reader.Bit()) {
    reader.Bit();  // overscan_appropriate_flag
  }
  if (!reader.Bit()) {
    return color;
  }

  reader.Bits(3);  // video_format
  const bool full_range = reader.Bit() == 1;
  uint32_t matrix = 0;
  if (reader.Bit()) {
    reader.Bits(8);  // colour_primaries
    reader.Bits(8);  // transfer_characteristics
    matrix = reader.Bits(8);
  }
  if (!reader.ok()) {
    return color;
  }

  color.has_range = true;
  color.full_range = full_range;
  color.matrix = static_cast<int>(matrix);
  return color;
}

bool ContainsNal(const uint8_t* data, size_t size, int type) {
  for (size_t index = 0; index + 3 < size; index++) {
    if (data[index] != 0 || data[index + 1] != 0 || data[index + 2] != 1) {
      continue;
    }

    if ((data[index + 3] & 0x1f) == type) {
      return true;
    }
  }

  return false;
}

Bytes ParameterSets(const Bytes& sps, const Bytes& pps) {
  Bytes out;
  out.reserve(sps.size() + pps.size() + 8);
  Append(out, kStartCode, sizeof(kStartCode));
  Append(out, sps.data(), sps.size());
  Append(out, kStartCode, sizeof(kStartCode));
  Append(out, pps.data(), pps.size());
  return out;
}

Bytes WithParameterSets(const Bytes& sps, const Bytes& pps,
                        const uint8_t* data, size_t size, bool keyframe) {
  // A keyframe that carries both is as it should be. One that carries
  // only one of them gets both in front: the ones it carries come later,
  // so they win.
  if (!keyframe || sps.empty() || pps.empty() ||
      (ContainsNal(data, size, kNalSps) && ContainsNal(data, size, kNalPps))) {
    return Bytes(data, data + size);
  }

  Bytes out = ParameterSets(sps, pps);
  out.reserve(out.size() + size);
  Append(out, data, size);
  return out;
}

}  // namespace ferret_mirroring
