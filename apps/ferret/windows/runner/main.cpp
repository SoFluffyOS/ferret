#include <flutter/dart_project.h>
#include <flutter/flutter_view_controller.h>
#include <windows.h>

#include "flutter_window.h"
#include "utils.h"

namespace {

constexpr wchar_t kWindowTitle[] = L"Ferret";

// Asks the running Ferret, even one hidden in the tray, to show its window.
// True only once it answered, so this launch never ends with nothing on
// screen; otherwise it asks through Dart instead. Only Ferret's runner
// gives kShowRunningAnswer, which also tells it from another window with
// the same class and title. A sent message is delivered inside any
// GetMessage or PeekMessage call on the receiving thread, whatever its
// filter, so the answer comes even while that thread sits in a modal loop.
bool WakeRunning() {
  // Win32Window's class name (win32_window.cpp).
  HWND window = ::FindWindowW(L"FLUTTER_RUNNER_WIN32_WINDOW", kWindowTitle);
  if (window == nullptr) {
    return false;
  }
  UINT message = ::RegisterWindowMessageW(kShowRunningMessage);
  if (message == 0) {
    return false;
  }
  DWORD_PTR answer = 0;
  LRESULT sent = ::SendMessageTimeoutW(window, message, 1, 0,
                                       SMTO_BLOCK | SMTO_ABORTIFHUNG, 2000,
                                       &answer);
  return sent != 0 && static_cast<LRESULT>(answer) == kShowRunningAnswer;
}

}  // namespace

int APIENTRY wWinMain(_In_ HINSTANCE instance, _In_opt_ HINSTANCE prev,
                      _In_ wchar_t *command_line, _In_ int show_command) {
  // Attach to console when present (e.g., 'flutter run') or create a
  // new console when running with a debugger.
  if (!::AttachConsole(ATTACH_PARENT_PROCESS) && ::IsDebuggerPresent()) {
    CreateAndAttachConsole();
  }

  // Initialize COM, so that it is available for use in the library and/or
  // plugins.
  ::CoInitializeEx(nullptr, COINIT_APARTMENTTHREADED);

  // A second launch hands over to the running Ferret, which then brings
  // its window up. Windows lets a background app take the foreground only
  // when the app the person just started allows it, so this one does.
  HANDLE running =
      ::CreateMutexW(nullptr, FALSE, L"Local\\io.sofluffy.ferret.running");
  bool already_running =
      running != nullptr && ::GetLastError() == ERROR_ALREADY_EXISTS;
  if (already_running) {
    ::AllowSetForegroundWindow(ASFW_ANY);
  }

  std::vector<std::string> command_line_arguments =
      GetCommandLineArguments();
  bool started_hidden = false;
  for (const std::string& argument : command_line_arguments) {
    if (argument == "--hidden") {
      started_hidden = true;
    }
  }

  // `ferret send <file>…` still starts Dart, which hands the files over
  // (send_command.dart). Anything else has nothing to hand over, so it
  // ends here rather than start a second engine with the same identity.
  bool sends_files =
      !command_line_arguments.empty() && command_line_arguments[0] == "send";
  // A --hidden launch (autostart) while Ferret already runs has nothing to
  // show and nothing to start.
  if (already_running && !sends_files && (started_hidden || WakeRunning())) {
    ::CloseHandle(running);
    ::CoUninitialize();
    return EXIT_SUCCESS;
  }

  flutter::DartProject project(L"data");

  project.set_dart_entrypoint_arguments(std::move(command_line_arguments));
  // Flutter GPU stays off here, and with it the desktop's real liquid
  // glass: with it on (Flutter 3.50.3, Impeller on OpenGL ES over ANGLE,
  // Impeller being Windows' default), Ferret quits as soon as a phone's
  // video starts on its shared D3D texture. The glass falls back to a
  // frosted panel.

  FlutterWindow window(project, started_hidden);
  Win32Window::Point origin(10, 10);
  Win32Window::Size size(1100, 720);
  if (!window.Create(kWindowTitle, origin, size)) {
    return EXIT_FAILURE;
  }
  window.SetQuitOnClose(true);

  ::MSG msg;
  while (::GetMessage(&msg, nullptr, 0, 0)) {
    ::TranslateMessage(&msg);
    ::DispatchMessage(&msg);
  }

  ::CoUninitialize();
  if (running != nullptr) {
    ::CloseHandle(running);
  }
  return EXIT_SUCCESS;
}
