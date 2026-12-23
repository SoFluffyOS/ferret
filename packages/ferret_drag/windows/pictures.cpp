#include "pictures.h"

#include <shlwapi.h>
#include <wincodec.h>
#include <wrl/client.h>

#include <algorithm>

using Microsoft::WRL::ComPtr;

namespace ferret_drag {
namespace {

ComPtr<IWICImagingFactory> Factory() {
  ComPtr<IWICImagingFactory> factory;
  ::CoCreateInstance(CLSID_WICImagingFactory, nullptr, CLSCTX_INPROC_SERVER,
                     IID_PPV_ARGS(&factory));
  return factory;
}

ComPtr<IWICBitmapSource> Decode(IWICImagingFactory* factory,
                                const uint8_t* bytes, size_t length) {
  ComPtr<IStream> stream;
  stream.Attach(::SHCreateMemStream(bytes, static_cast<UINT>(length)));
  ComPtr<IWICBitmapDecoder> decoder;
  ComPtr<IWICBitmapFrameDecode> frame;
  if (stream == nullptr ||
      FAILED(factory->CreateDecoderFromStream(
          stream.Get(), nullptr, WICDecodeMetadataCacheOnDemand, &decoder)) ||
      FAILED(decoder->GetFrame(0, &frame))) {
    return nullptr;
  }
  return frame;
}

}  // namespace

HBITMAP DragBitmap(const std::vector<uint8_t>& bytes, int side, SIZE* size) {
  ComPtr<IWICImagingFactory> factory = Factory();
  if (factory == nullptr || bytes.empty()) {
    return nullptr;
  }
  ComPtr<IWICBitmapSource> picture =
      Decode(factory.Get(), bytes.data(), bytes.size());
  UINT width = 0;
  UINT height = 0;
  if (picture == nullptr || FAILED(picture->GetSize(&width, &height)) ||
      width == 0 || height == 0) {
    return nullptr;
  }

  UINT longest = std::max(width, height);
  UINT fitted_width = std::max(
      1, ::MulDiv(static_cast<int>(width), side, static_cast<int>(longest)));
  UINT fitted_height = std::max(
      1, ::MulDiv(static_cast<int>(height), side, static_cast<int>(longest)));
  ComPtr<IWICBitmapScaler> scaled;
  ComPtr<IWICFormatConverter> converted;
  if (FAILED(factory->CreateBitmapScaler(&scaled)) ||
      FAILED(scaled->Initialize(picture.Get(), fitted_width, fitted_height,
                                WICBitmapInterpolationModeFant)) ||
      FAILED(factory->CreateFormatConverter(&converted)) ||
      FAILED(converted->Initialize(
          scaled.Get(), GUID_WICPixelFormat32bppPBGRA, WICBitmapDitherTypeNone,
          nullptr, 0, WICBitmapPaletteTypeCustom))) {
    return nullptr;
  }

  BITMAPINFO info = {};
  info.bmiHeader.biSize = sizeof(info.bmiHeader);
  info.bmiHeader.biWidth = static_cast<LONG>(fitted_width);
  info.bmiHeader.biHeight = -static_cast<LONG>(fitted_height);
  info.bmiHeader.biPlanes = 1;
  info.bmiHeader.biBitCount = 32;
  void* pixels = nullptr;
  HBITMAP bitmap = ::CreateDIBSection(nullptr, &info, DIB_RGB_COLORS, &pixels,
                                      nullptr, 0);
  if (bitmap == nullptr) {
    return nullptr;
  }
  UINT stride = fitted_width * 4;
  if (FAILED(converted->CopyPixels(nullptr, stride, stride * fitted_height,
                                   static_cast<BYTE*>(pixels)))) {
    ::DeleteObject(bitmap);
    return nullptr;
  }
  *size = SIZE{static_cast<LONG>(fitted_width),
               static_cast<LONG>(fitted_height)};
  return bitmap;
}

bool WriteDibAsPng(const uint8_t* dib, size_t length,
                   const std::wstring& path) {
  if (length < sizeof(BITMAPINFOHEADER)) {
    return false;
  }
  const auto* header = reinterpret_cast<const BITMAPINFOHEADER*>(dib);
  size_t colors = header->biClrUsed;
  if (colors == 0 && header->biBitCount <= 8) {
    colors = size_t{1} << header->biBitCount;
  }
  size_t pixels = header->biSize + colors * sizeof(RGBQUAD);
  if (header->biSize == sizeof(BITMAPINFOHEADER) &&
      header->biCompression == BI_BITFIELDS) {
    pixels += 3 * sizeof(DWORD);
  }
  if (header->biSize < sizeof(BITMAPINFOHEADER) || header->biSize > length ||
      colors > 256 || pixels >= length) {
    return false;
  }

  // A .bmp file is the same thing behind a small header.
  BITMAPFILEHEADER file = {};
  file.bfType = 0x4D42;
  file.bfSize = static_cast<DWORD>(sizeof(file) + length);
  file.bfOffBits = static_cast<DWORD>(sizeof(file) + pixels);
  std::vector<uint8_t> bmp(sizeof(file) + length);
  memcpy(bmp.data(), &file, sizeof(file));
  memcpy(bmp.data() + sizeof(file), dib, length);

  ComPtr<IWICImagingFactory> factory = Factory();
  if (factory == nullptr) {
    return false;
  }
  ComPtr<IWICBitmapSource> picture =
      Decode(factory.Get(), bmp.data(), bmp.size());
  ComPtr<IWICStream> stream;
  ComPtr<IWICBitmapEncoder> encoder;
  ComPtr<IWICBitmapFrameEncode> frame;
  return picture != nullptr && SUCCEEDED(factory->CreateStream(&stream)) &&
         SUCCEEDED(
             stream->InitializeFromFilename(path.c_str(), GENERIC_WRITE)) &&
         SUCCEEDED(factory->CreateEncoder(GUID_ContainerFormatPng, nullptr,
                                          &encoder)) &&
         SUCCEEDED(
             encoder->Initialize(stream.Get(), WICBitmapEncoderNoCache)) &&
         SUCCEEDED(encoder->CreateNewFrame(&frame, nullptr)) &&
         SUCCEEDED(frame->Initialize(nullptr)) &&
         SUCCEEDED(frame->WriteSource(picture.Get(), nullptr)) &&
         SUCCEEDED(frame->Commit()) && SUCCEEDED(encoder->Commit());
}

}  // namespace ferret_drag
