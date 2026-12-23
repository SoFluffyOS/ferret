#ifndef FERRET_DRAG_PICTURES_H_
#define FERRET_DRAG_PICTURES_H_

#include <windows.h>

#include <cstdint>
#include <string>
#include <vector>

namespace ferret_drag {

// The picture in [bytes] (PNG, JPEG…) scaled to fit a square of [side]
// pixels, as a bitmap with premultiplied alpha for a drag. Null when it
// can't be read; the caller deletes it.
HBITMAP DragBitmap(const std::vector<uint8_t>& bytes, int side, SIZE* size);

// Writes a device-independent bitmap, as CF_DIB holds it, to [path] as PNG.
bool WriteDibAsPng(const uint8_t* dib, size_t length, const std::wstring& path);

}  // namespace ferret_drag

#endif  // FERRET_DRAG_PICTURES_H_
