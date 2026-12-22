# H.264 decoding on Windows and Linux

Design note for [issue #36](https://github.com/SoFluffyOS/ferret/issues/36): "iPhone screen mirroring to Linux fails: cannot decode the mirrored screen: UnsupportedError", seen on Linux (Ubuntu 26.04, Wayland, Intel UHD 620) and on Windows. It lives here, not in `docs/`, because `docs/` is the public site.

## What broke

Nothing broke: it never worked. `MirrorDecoder.current()` gave Windows and Linux a `JpegMirrorDecoder`, the Dart-only fallback for Ferret's own Android route, which asks the phone for JPEG pictures there. Its `configure` throws `UnsupportedError('This decoder only shows JPEG pictures')` for anything else.

An iPhone over AirPlay only ever sends H.264, so the AirPlay receiver (added in `b94862aa`, "written, not tested yet" on Windows and Linux in the docs) failed 1 ms after the handshake, in `FeedPlayer.configure`. The cable route (scrcpy) has the same gap: it needs H.264, so it ended with `noCodec` on both. The `ferret_mirroring` plugin had no Windows or Linux code at all, and `sofluffy_texture` was in place for a decoder that hadn't been written.

## What others do, and what goes wrong for them

Ideas only; no code was taken.

- **UxPlay** (GStreamer): `appsrc ! h264parse ! decodebin ! videoconvert ! sink`, with `-avdec` to force `avdec_h264`. Most of its decode issues are VA-API ones: the deprecated `gstreamer1.0-vaapi` (green screen, "Internal data stream error"; fixed by `-avdec` or removing it), Fedora's missing RPM Fusion codecs ("missing a plug-in"), a stale `~/.cache/gstreamer-1.0` registry, `d3d12h264dec` crashing on NVIDIA when the size changes on rotation. A black window on AMD turned out to be UxPlay itself not keeping SPS/PPS: iOS sends them only in the codec packet, so they must go in front of every IDR. ([README](https://github.com/FDH2/UxPlay), issues [#87](https://github.com/FDH2/UxPlay/issues/87), [#99](https://github.com/FDH2/UxPlay/issues/99), [#235](https://github.com/FDH2/UxPlay/issues/235), [#414](https://github.com/FDH2/UxPlay/issues/414), [#433](https://github.com/FDH2/UxPlay/issues/433))
- **RPiPlay**: green screen with `decodebin` on some desktops, fixed by naming `avdec_h264`; rotation (a size change) broke its OMX decoder. ([#202](https://github.com/FD-/RPiPlay/issues/202), [#73](https://github.com/FD-/RPiPlay/issues/73))
- **Packages people are told to install**: Debian/Ubuntu `gstreamer1.0-libav`; Fedora `gstreamer1-plugin-openh264` (its `ffmpeg-free` and its libav plugin have no H.264 decoder, and Mesa's VA-API H.264 is off there for AMD); Arch `gst-libav`; openSUSE `gstreamer-plugins-libav`.
- **Windows**: the Media Foundation H.264 decoder (`CLSID_CMSH264DecoderMFT`, msmpeg2vdec.dll) ships with every client Windows except N/KN editions, which need the Media Feature Pack. It wants Annex-B with SPS/PPS in the stream, pads to 16 rows (crop with `MF_MT_MINIMUM_DISPLAY_APERTURE`), announces sizes with `MF_E_TRANSFORM_STREAM_CHANGE`, and holds pictures back unless `CODECAPI_AVLowLatencyMode` / `MF_LOW_LATENCY` is set.
- **Flatpak** (freedesktop 25.08): H.264 comes from the `org.freedesktop.Platform.codecs-extra` extension, installed with the runtime; OpenH264 is gone there.

## Design

One decoding core in C++ (`native/`), shared by both plugins and tested on its own. The platform plugins only register a texture, carry calls to Flutter's thread, and save PNGs.

### Fallback order

| Order | Id | What | Why |
|---|---|---|---|
| Linux 1 | `gstreamer` | `appsrc ! decodebin ! videoconvert ! RGBA appsink` | Picks the best-ranked decoder: VA-API, NVDEC, V4L2 or software, whatever the system has |
| Linux 2 | `gstreamer-software` | the same with `avdec_h264` or `openh264dec` named | When a hardware decoder fails or shows nothing, as UxPlay's `-avdec` |
| Linux 3 | `libavcodec` | FFmpeg's `h264` (or `libopenh264`) called directly | Systems with FFmpeg but without GStreamer's H.264 plugin |
| Windows 1 | `media-foundation` | Windows' own decoder, low latency, NV12 | On every Windows but N without the Media Feature Pack |

A backend that can't open (library or decoder missing, parameter sets refused) is skipped at configure. A backend that breaks, shows nothing 2 seconds after its keyframe while it holds frames, or holds 8 frames 2 seconds without decoding one, is dropped for this stream. Time with nothing to do doesn't count, and the check runs every 250 ms while a backend holds frames, even when no new frame comes. The next backend gets the frames since the last keyframe again, so the picture comes without waiting for the iPhone's next keyframe (it can't be asked for one); a frame lost in that replay means waiting for the next keyframe. New parameter sets (the phone turned) give backends that broke another go. A stream whose backends all broke answers "refused", never "install …": the decoder is there. `FERRET_H264_DECODER=libavcodec,gstreamer` (or `none`) picks and orders them, for troubleshooting and tests; names a platform hasn't are ignored, and only `none` leaves none.

### Keeping up

Every frame is decoded, so the next one has what it builds on; an iPhone can't be asked for another keyframe. When frames wait behind the one just decoded, its picture isn't converted or shown, except one every 100 ms so the screen moves; the newest always shows. GStreamer decodes on threads of its own, so the session counts the frames inside it and waits once 8 are. Each frame gets a rising stamp of its own for GStreamer, which rewrites timestamps that repeat; each picture out lets go of its own frame and the ones dropped before it, and gets the frame's real timestamp back. libavcodec is told the same 8192 limit (`max_pixels`), so it refuses a bigger picture before allocating it. Limits in bytes, not frames: 32 MB of frames waiting (past it, frames are dropped up to the next keyframe that fits, and the other side is told it fell behind), 32 MB kept for a replay, and no picture over 8192 a side. On the Dart side, these decoders say they keep up by themselves (`MirrorDecoder.keepsUp`), so `FeedPlayer` doesn't drop frames for them: its own limit would lose the keyframe an iPhone can't send again. macOS and Android keep that limit.

### Found when needed

Nothing is loaded at start. When a screen is about to show, `MirrorDecoder.h264Decoders()` asks the plugin, which stops at the first backend it finds, so a Linux computer showing nothing never loads GStreamer (about 50 MB) or FFmpeg. Until H.264 is found, it asks again at each screen; lookups that overlap share one answer, and GStreamer's registry is read, refreshed and used to build a pipeline one at a time. A library that wasn't there isn't remembered as missing, and GStreamer looks at its plugin folders again before saying it has no H.264 decoder, so "install it, then try again" works with no restart. Windows N needs a restart of the PC for the Media Feature Pack anyway, and says so. `configure` answers once the backend is open, without holding Flutter's thread.

### JPEG when H.264 fails

When H.264 from an Android phone's screen over Ferret fails before its first picture (the decoder refuses it, or shows nothing in time), the phone is asked once more, for JPEG pictures, and that phone's screen isn't offered H.264 again while Ferret runs. Its camera, other phones, and another computer's display (which only come as H.264) are still offered it.

### No build-time link

GStreamer, libavcodec and mfplat.dll are loaded with `dlopen`/`LoadLibrary` while Ferret runs. The AppImage, .deb and Flatpak keep working on systems without them, Ferret ships no patented codec itself (GPL-3.0 app, system codecs), and building needs no media headers. GStreamer's C ABI is stable across 1.x; from FFmpeg only the start of `AVPacket` and `AVFrame` is read, the same in libavcodec 58 to 62 (checked against the 62 headers). Windows N without the Media Feature Pack still starts.

### Pictures

A session hands its pictures to a `PictureOutput`, chosen when the plugin makes the texture:

- **On the GPU** (`D3dPictureOutput` on Windows, `DmabufPictureOutput` on Linux), shown with `sofluffy_texture`: Flutter opens the buffers on its own device and draws them without a copy. Three buffers take turns (Flutter draws one, one waits, one is drawn), and a buffer is written again only once `sofluffy_texture` says Flutter is done with it.
  - Windows: Media Foundation decodes on a D3D11 device made on Flutter's own adapter (`FlutterDesktopPluginRegistrarGetGraphicsAdapter`), each decoder its own device. Its NV12 texture goes through the GPU's video processor into a BGRA texture with a legacy shared handle; an event query makes sure the GPU finished before Flutter's device reads it. Where the GPU can't decode, Media Foundation decodes on the CPU and the NV12 picture is uploaded and converted the same way.
  - Linux: VA-API (`vah264dec ! vapostproc`) gives linear BGRA dmabufs (`drm-format=AR24` from GStreamer 1.24, `format=BGRA` before). The output keeps each GstBuffer until Flutter is done with it, so the decoder's pool can't write into a picture on screen, and tells its buffers apart by inode. Pictures from the other decoders are written by the CPU into linear GBM buffers of the output's own. VA-API is tried only where its elements start (they open the GPU at READY), and GBM only on a render node that allocates a buffer: WSL's `vgem` opens but makes none.
- **In memory**, where the GPU can't take them (no D3D11 video, no render node that allocates, or `FERRET_H264_GPU=0`): RGBA in a three-buffer `PictureStore` (the decoder writes one, one waits, Flutter's render thread reads the third, nobody blocks), shown as a pixel buffer texture (`FlPixelBufferTexture`, `FlutterDesktopPixelBuffer`). That works on every GPU and driver, including software rendering and WSL.

Colours are the SPS's VUI's, else the decoder's, else BT.709 for a picture 1280 or more on its long side and BT.601 below, both for the GPU's conversion and the C++ one. GStreamer's in-memory path converts with `videoconvert`.

### The channel

Windows and Linux speak the same `MirrorDecoderHostApi` as macOS and Android, so the Dart side (`NativeH264Decoder`, with `MediaFoundationDecoder` and `LinuxH264Decoder`) is shared. The C++ and GObject code comes from `pigeon/desktop_messages.dart`, which repeats that API and adds `DecoderSupportHostApi`: Pigeon's GObject output of the whole `messages.dart` doesn't compile (a `codec` parameter clashes with its own variable), and the Kotlin and Swift code stays as it was.

### When nothing decodes

`configure` answers `decoder_missing`, which the Dart side turns into `DecoderMissing` with the package to install, read from `/etc/os-release` (`ID`, then `ID_LIKE`; the codecs extension in a Flatpak). The page then says "This computer can't play the video yet: To show iPhone here, install gstreamer1.0-libav, then try again", or on Windows names the Media Feature Pack. With H.264 there, Windows and Linux offer it to Android phones too (60 fps instead of JPEG at about 10), and the cable route works.

## Tested

- `native/test`: the selection order and fallback with fake backends (a slow start, a silent backend, a burst behind a slow one, the byte caps, a loader that finds a library installed later), Annex-B and SPS colour parsing, the colour conversion and the picture store, then every backend this computer has on H.264 from `test/fixtures` (made with ffmpeg, see its README), fed as the feeds deliver it: landscape, then a rotation to portrait, checking size, cropping and colours, and an unpaced burst of 1200 frames. Clean under AddressSanitizer and UBSan on Linux.
- The same core under the review harnesses: malformed and truncated input with teardown mid-decode (ASan, UBSan), hundreds of start/stop rounds (memory stays flat), and a 1080p burst at up to 500 frames a second (memory and latency stay bounded).
- `apps/ferret/integration_test/h264_decode_test.dart`: the same pictures wrapped as an iPhone sends them (avcC codec packet, encrypted length-prefixed pictures) through `MirrorStreamDecoder` and the real plugin into a texture, saved as PNG and checked; with `FERRET_H264_DECODER=none`, the `DecoderMissing` path.
- Dart unit tests for the codec choice, the package per distribution and the error mapping; module tests for the page.

## Left for later

- Running the Linux GPU path on real hardware: WSL's VA-API and render node don't work, so only the in-memory path and the build were run there.
- Saying "install …" before an iPhone even connects, on the AirPlay guide.

## Known limit: a decoder call that never returns

Stopping or replacing a screen on Windows or Linux destroys its `DecoderSession` on Flutter's platform thread, which joins the decoding thread. If a backend call never returns (a hung GPU driver under VA-API, say), the stop flag and the stall checks can't interrupt it, and Ferret's window stops responding.

This is left as it is for now, on purpose:

- Every call Ferret makes returns in practice: libavcodec and Media Foundation decode in software, and GStreamer's `set_state(NULL)` joins its own threads. A hang needs a driver bug, and the decoding thread is then stuck for good either way.
- Retiring the session without waiting means letting a thread outlive the screen, the texture and possibly the plugin, with its callbacks still able to fire. Doing that safely needs every callback to stop going through the plugin (`textures_`, the Flutter API) and the texture's pixels to stay alive until the thread ends, including at app shutdown, where a detached thread still running can't be joined. That is a change of its own, with its own tests, not a review fix.

The way to do it later: move the session's teardown to a retiring thread that owns the session and the `PictureStore`, unregister the texture at once, and have the callbacks hold only weak references that the plugin clears before it lets go.
