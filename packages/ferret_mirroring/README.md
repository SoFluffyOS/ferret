# ferret_mirroring

Captures an Android screen as H.264 (or JPEG pictures) and shows it on a computer.

| Platform | What | How |
|---|---|---|
| Android | Capture | MediaProjection (the system prompt every time) → VirtualDisplay → MediaCodec H.264, inside a `mediaProjection` foreground service with an ongoing notice. JPEG through an ImageReader as the fallback |
| macOS | Decode | VideoToolbox `VTDecompressionSession` → `CVPixelBuffer` → Flutter texture, through `sofluffy_texture`. Full screen for a normal window |
| Windows | Decode | Windows' own H.264 decoder through Media Foundation (`mfplat.dll` loaded at run time, for Windows N), on the GPU (DXVA, D3D11 on Flutter's adapter) → the GPU's video processor turns NV12 into BGRA in shared D3D11 textures → Flutter texture, through `sofluffy_texture`. Where the GPU can't decode, the CPU does and the GPU still converts; where there is no D3D11 video at all (or `FERRET_H264_GPU=0`), RGBA → Flutter pixel buffer texture |
| Linux | Decode | VA-API through GStreamer (`vah264dec ! vapostproc`) → linear BGRA dmabufs → Flutter texture, through `sofluffy_texture`; then GStreamer's `decodebin`, a named software decoder and FFmpeg's libavcodec, all loaded at run time, whose pictures are written into GBM buffers Flutter imports the same way. Without a render node that allocates (or with `FERRET_H264_GPU=0`): RGBA → Flutter pixel buffer texture. `FERRET_H264_DECODER=libavcodec,gstreamer` (or `gstreamer-va`, `none`) picks and orders them |
| Windows, Linux, iOS | Decode | JPEG, with Flutter's own image codecs (`JpegMirrorDecoder`), where there is no H.264 decoder |
| macOS | Extra display | `DisplayCapture`: a `CGVirtualDisplay` sized to the other device's screen → ScreenCaptureKit (that display only) → VideoToolbox real-time H.264, and the other device's pointer posted onto it. Needs Screen Recording, and Accessibility for the pointer |

```dart
final capture = ScreenCapture.current();
if (await capture.requestConsent(texts, const Duration(seconds: 60)) == .granted) {
  capture.events.listen((event) { /* CaptureConfigured, CaptureFrame, CaptureEnded */ });
  await capture.start(const CaptureOptions(codec: .h264, maxLongSide: 1920, maxShortSide: 1080, fps: 60, bitrate: 4000000));
}

final decoder = MirrorDecoder.current();
await decoder.configure(config);
decoder.decode(frame); // draw decoder.picture
```

The consent is never kept: every capture starts with Android's own prompt.

## Credits

The extra display on macOS borrows from [OpenDisplay](https://github.com/peetzweg/opendisplay) (GPL-3.0): the private `CGVirtualDisplay` interface and its setup (first published by Khaos Tian in VirtualDisplayExp), the capture and the encoder settings. Each file that does says so at its top.

Regenerate the platform channel with `dart run pigeon --input pigeon/messages.dart`, and the Windows and Linux one with `--input pigeon/desktop_messages.dart`.

The Windows and Linux decoding lives in `native/`, shared by both plugins, with its design in [doc/desktop-h264-decoding.md](doc/desktop-h264-decoding.md). Its tests build without Flutter and decode `test/fixtures` with every decoder the computer has:

```bash
# From this folder, on Linux (or with Ninja anywhere):
cmake -S native/test -B build/native_test && cmake --build build/native_test
build/native_test/decoder_test test/fixtures

# On Windows with Visual Studio's generator, which builds into a folder
# per configuration (from a Developer PowerShell):
cmake -S native/test -B build/native_test
cmake --build build/native_test --config Debug
build/native_test/Debug/decoder_test.exe test/fixtures
```
