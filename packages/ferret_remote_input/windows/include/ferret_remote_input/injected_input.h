#ifndef FLUTTER_PLUGIN_FERRET_REMOTE_INPUT_INJECTED_INPUT_H_
#define FLUTTER_PLUGIN_FERRET_REMOTE_INPUT_INJECTED_INPUT_H_

#include <windows.h>

namespace ferret_remote_input {

// The dwExtraInfo of every input this plugin sends, which
// GetMessageExtraInfo() returns while the window it reached handles the
// message. An app can tell its own remote-controlled clicks and keys apart
// from the person's: Ferret's runner keeps them out of Windows' modal
// caption-button, move and size loops, which would wait for a button-up
// that only the blocked thread could send.
constexpr ULONG_PTR kInjectedInputSignature = 0x46455252;  // "FERR"

// The dwExtraInfo of the button and key releases sent when held input is
// let go because control ended, not because the person let go. A window
// treats such a button-up as a cancel: a caption button it held must not
// close, minimize or maximize the window.
constexpr ULONG_PTR kInjectedReleaseSignature = 0x46455253;  // "FERS"

inline bool IsInjectedRelease(LPARAM extra_info) {
  return static_cast<ULONG_PTR>(extra_info) == kInjectedReleaseSignature;
}

inline bool IsInjectedInput(LPARAM extra_info) {
  return static_cast<ULONG_PTR>(extra_info) == kInjectedInputSignature ||
         IsInjectedRelease(extra_info);
}

}  // namespace ferret_remote_input

#endif  // FLUTTER_PLUGIN_FERRET_REMOTE_INPUT_INJECTED_INPUT_H_
