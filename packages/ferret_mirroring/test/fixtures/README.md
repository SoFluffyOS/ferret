# Fixtures

- `red_4x2.jpg`: a 4×2 red JPEG.
- `quad_320x180.h264`, `quad_180x320.h264`: 30 frames of H.264 (High profile, no B-frames, an IDR every 15 frames, an access unit delimiter before each picture), red, green, blue and white quarters. 180 isn't a multiple of 16, so decoders pad and must crop. Made with ffmpeg and x264:

```bash
quad() { # width height file
  local w=$(($1 / 2)) h=$(($2 / 2))
  ffmpeg -filter_complex "color=c=red:s=${w}x${h}:r=30[a];color=c=0x00FF00:s=${w}x${h}:r=30[b];color=c=blue:s=${w}x${h}:r=30[c];color=c=white:s=${w}x${h}:r=30[d];[a][b]hstack[t];[c][d]hstack[u];[t][u]vstack,format=yuv420p" \
    -frames:v 30 -c:v libx264 -profile:v high -preset veryfast -tune zerolatency -bf 0 \
    -x264-params aud=1:keyint=15:min-keyint=15:scenecut=0 -bsf:v filter_units=remove_types=6 -f h264 "$3"
}
quad 320 180 quad_320x180.h264
quad 180 320 quad_180x320.h264
```
