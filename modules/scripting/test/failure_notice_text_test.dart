import 'package:flutter_test/flutter_test.dart';
import 'package:scripting/scripting.dart';

void main() {
  final en = lookupScriptingLocalizations(const .new('en'));
  final vi = lookupScriptingLocalizations(const .new('vi'));

  ScriptRequestFailure failure(
    String error, {
    String command = 'ring',
    ScriptSource source = .widget,
  }) => ScriptRequestFailure(
    request: ScriptRequest(source: source, command: command),
    error: error,
    deviceName: 'MacBook',
  );

  test('each answer a widget or Tasker can get says what happened', () {
    expect(
      FailureNoticeText.body(en, failure('nothing_playing', command: 'media')),
      'Nothing is playing on MacBook.',
    );
    expect(
      FailureNoticeText.body(en, failure('denied', command: 'lock')),
      "MacBook doesn't let this phone lock it.",
    );
    expect(FailureNoticeText.body(en, failure('paused')), 'Ferret is paused.');
    expect(
      FailureNoticeText.body(en, failure('busy', command: 'lock')),
      'MacBook is busy. Try again in a moment.',
    );
    expect(
      FailureNoticeText.body(en, failure('not_supported')),
      "MacBook can't do that.",
    );
    expect(
      FailureNoticeText.body(en, failure('denied', command: 'action_run')),
      en.failureOther,
    );
  });

  test('Vietnamese has them too', () {
    expect(
      FailureNoticeText.body(vi, failure('nothing_playing', command: 'media')),
      'Không có gì đang phát trên MacBook.',
    );
    expect(
      FailureNoticeText.body(vi, failure('denied', command: 'lock')),
      'MacBook không cho điện thoại này khóa máy.',
    );
    expect(
      FailureNoticeText.body(vi, failure('paused')),
      'Ferret đang tạm dừng.',
    );
    expect(
      FailureNoticeText.body(vi, failure('busy')),
      'MacBook đang bận. Hãy thử lại sau giây lát.',
    );
  });

  test('a widget says it could not reach only a device not connected', () {
    expect(
      FailureNoticeText.title(en, failure('not_connected')),
      "Ferret couldn't reach MacBook",
    );
    expect(
      FailureNoticeText.title(en, failure('denied', command: 'lock')),
      "Ferret couldn't do that",
    );
    expect(
      FailureNoticeText.title(en, failure('busy', source: .tasker)),
      "Tasker couldn't do that",
    );
  });
}
