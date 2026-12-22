import 'package:protocol/notifications.dart';
import 'package:test/test.dart';

void main() {
  test('an ongoing notification keeps its bar and kind on the wire', () {
    final item = NotificationItem(
      key: 'download',
      title: 'video.mp4',
      ongoing: true,
      progress: NotificationProgress(current: 45, max: 100),
      kind: .NOTIFICATION_KIND_PROGRESS,
    );

    final read = NotificationItem.fromBuffer(item.writeToBuffer());

    expect(read.ongoing, isTrue);
    expect(read.hasProgress(), isTrue);
    expect(read.progress.current, 45);
    expect(read.progress.max, 100);
    expect(read.progress.indeterminate, isFalse);
    expect(read.kind, NotificationKind.NOTIFICATION_KIND_PROGRESS);
  });

  test('a notification from an older phone reads as news without a bar', () {
    final read = NotificationItem.fromBuffer(
      NotificationItem(key: 'chat', title: 'Alex').writeToBuffer(),
    );

    expect(read.ongoing, isFalse);
    expect(read.hasProgress(), isFalse);
    expect(read.kind, NotificationKind.NOTIFICATION_KIND_UNSPECIFIED);
  });
}
