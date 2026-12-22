import 'package:ferret_system/ferret_system.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shell/shell.dart';

void main() {
  const channel = MethodChannel(DesktopWindow.channelName);
  const codec = StandardMethodCodec();

  testWidgets('keys go to the window the runner says has the keyboard, and '
      'nowhere once it lost it', (tester) async {
    final focus = ViewFocus(
      desktop: DesktopWindow.withChannel(channel),
      dispatcher: tester.binding.platformDispatcher,
    )..start();
    addTearDown(focus.dispose);
    final node = FocusNode();
    addTearDown(node.dispose);
    await tester.pumpWidget(
      Focus(
        focusNode: node,
        autofocus: true,
        child: const SizedBox.shrink(),
      ),
    );
    await tester.pump();
    expect(node.hasPrimaryFocus, isTrue);

    Future<void> report({required bool isFocused}) async {
      await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
        DesktopWindow.channelName,
        codec.encodeMethodCall(
          MethodCall('view.focus', {
            'view': tester.view.viewId,
            'value': isFocused,
          }),
        ),
        (_) {},
      );
      await tester.pump();
    }

    await report(isFocused: false);
    expect(node.hasPrimaryFocus, isFalse);

    await report(isFocused: true);
    expect(node.hasPrimaryFocus, isTrue);
  });
}
