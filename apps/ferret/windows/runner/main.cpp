#include <flutter/dart_project.h>
#include <flutter/flutter_view_controller.h>
#include <windows.h>

#include "flutter_window.h"
#include "utils.h"

namespace {

constexpr wchar_t kWindowTitle[] = L"Ferret";

// Asks the running Ferret, even one hidden in the tray, to show its window
// (or only checks it is there when |show| is false). Natively, so it works
// while that Ferret's Dart is busy. False when its window isn't up yet or
// won't take the message: this launch then asks through Dart instead.
bool WakeRunning(bool show) {
  // Win32Window's class name (win32_window.cpp).
  HWND window = ::FindWindowW(L"FLUTTER_RUNNER_WIN32_WINDOW", kWindowTitle);
  if (window == nullptr) {
    return false;
  }
  if (!show) {
    return true;
  }
  UINT message = ::RegisterWindowMessageW(kShowRunningMessage);
  return message != 0 && ::PostMessageW(window, message, 0, 0) != FALSE;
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
  if (already_running && !sends_files && WakeRunning(!started_hidden)) {
    ::CloseHandle(running);
    ::CoUninitialize();
    return EXIT_SUCCESS;
  }

  flutter::DartProject project(L"data");

  project.set_dart_entrypoint_arguments(std::move(command_line_arguments));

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
