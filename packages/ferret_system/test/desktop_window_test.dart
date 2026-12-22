import 'package:ferret_system/ferret_system.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel(DesktopWindow.channelName);
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('calls reach the runner by name', () async {
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return switch (call.method) {
        'window.startedHidden' || 'tray.set' => true,
        _ => null,
      };
    });
    final window = DesktopWindow.withChannel(channel);

    await window.setHideOnClose(true);
    await window.toggle();
    final hidden = await window.startedHidden();
    final tray = await window.setTray('Ferret', const [
      TrayMenuItem(id: 'quit', title: 'Quit'),
    ]);

    expect(calls.map((call) => call.method), [
      'window.setHideOnClose',
      'window.toggle',
      'window.startedHidden',
      'tray.set',
    ]);
    expect(calls.first.arguments, {'value': true});
    expect(hidden, isTrue);
    expect(tray, isTrue);
  });

  test('a runner without these methods changes nothing', () async {
    final window = DesktopWindow.withChannel(channel);

    expect(await window.startedHidden(), isFalse);
    expect(await window.setTray('Ferret', const []), isFalse);
    await window.show();
  });

  test('what the runner reports arrives on the streams', () async {
    final window = DesktopWindow.withChannel(channel);
    final picked = window.traySelections.first;
    final closed = window.closedToTray.first;
    const codec = StandardMethodCodec();

    await messenger.handlePlatformMessage(
      DesktopWindow.channelName,
      codec.encodeMethodCall(const MethodCall('tray.select', {'id': 'pause'})),
      (_) {},
    );
    await messenger.handlePlatformMessage(
      DesktopWindow.channelName,
      codec.encodeMethodCall(const MethodCall('window.closedToTray')),
      (_) {},
    );

    expect(await picked, 'pause');
    await closed;
  });

  test('the tray popover is handed over by its handle and size', () async {
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return switch (call.method) {
        'popover.adopt' => true,
        _ => null,
      };
    });
    final window = DesktopWindow.withChannel(channel);

    await window.setPopoverEnabled(true);
    final isAdopted = await window.adoptPopover(42, const Size(380, 560));
    await window.setPopoverHeldOpen(true);
    await window.hidePopover();

    expect(isAdopted, isTrue);
    expect(calls.map((call) => call.method), [
      'popover.setEnabled',
      'popover.adopt',
      'popover.setHeldOpen',
      'popover.hide',
    ]);
    expect(calls[1].arguments, {'handle': 42, 'width': 380, 'height': 560});
  });

  test('the runner asks for the popover and says when it shows', () async {
    final window = DesktopWindow.withChannel(channel);
    final wanted = window.popoverWanted.first;
    final shown = window.popoverVisibility.first;
    const codec = StandardMethodCodec();

    for (final call in const [
      MethodCall('popover.wanted'),
      MethodCall('popover.visible', {'value': true}),
    ]) {
      await messenger.handlePlatformMessage(
        DesktopWindow.channelName,
        codec.encodeMethodCall(call),
        (_) {},
      );
    }

    await wanted;
    expect(await shown, isTrue);
  });

  test('whether the window shows comes from the runner', () async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      return switch (call.method) {
        'window.isVisible' => false,
        _ => null,
      };
    });
    final window = DesktopWindow.withChannel(channel);
    final shown = window.visibility.first;
    const codec = StandardMethodCodec();

    await messenger.handlePlatformMessage(
      DesktopWindow.channelName,
      codec.encodeMethodCall(
        const MethodCall('window.visible', {'value': true}),
      ),
      (_) {},
    );

    expect(await window.isVisible(), isFalse);
    expect(await shown, isTrue);
  });

  test(
    'a click on the Linux tray icon goes to the runner, with its place',
    () async {
      final calls = <MethodCall>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        return null;
      });

      await DesktopWindow.withChannel(channel)
          .trayClicked(const Offset(1200, 8));

      expect(calls.single.method, 'tray.click');
      expect(calls.single.arguments, {'x': 1200, 'y': 8});
    },
  );
}
