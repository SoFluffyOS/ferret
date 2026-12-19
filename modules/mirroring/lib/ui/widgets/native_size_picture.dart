import 'package:ferret_mirroring/ferret_mirroring.dart';
import 'package:flutter/widgets.dart';
import 'package:mirroring/ui/widgets/pixel_snap.dart';

/// [child] as big as [picture] is, one of its pixels on one of the
/// screen's, centred on whole pixels: a display that follows its window
/// comes back a few pixels smaller than asked (the phone's encoder wants
/// sizes it can divide), and stretching it over those would blur every
/// pixel. Scaled down only while a bigger picture is still on its way
/// out.
class NativeSizePicture extends StatelessWidget {
  const NativeSizePicture({
    super.key,
    required this.picture,
    required this.child,
  });

  final MirrorPicture picture;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ratio = MediaQuery.devicePixelRatioOf(context);

    return Center(
      child: PixelSnap(
        child: FittedBox(
          fit: .scaleDown,
          child: SizedBox(
            width: picture.width / ratio,
            height: picture.height / ratio,
            child: child,
          ),
        ),
      ),
    );
  }
}
