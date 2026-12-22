#ifndef FERRET_DRAG_DROP_DATA_H_
#define FERRET_DRAG_DROP_DATA_H_

#include <objidl.h>
#include <windows.h>

#include <string>
#include <vector>

namespace ferret_drag {

enum class DragContent { kNone, kFiles, kText, kLink };

struct DropPreview {
  DragContent content = DragContent::kNone;
  int count = 0;
};

struct DropData {
  DragContent content = DragContent::kNone;
  std::vector<std::wstring> paths;
  std::wstring text;
  // The temporary folder the files were written to, if they were.
  std::wstring folder;
};

// What [data] holds. Files win, since a file drag also carries its name as
// text; then a web link, then plain text, then a picture.
DropPreview PreviewDrop(IDataObject* data);

// Takes what was dropped. Files that only exist in the other app, and
// pictures, are written to a fresh temporary folder. All of them or none:
// when one can't be read, nothing is taken.
DropData ReadDrop(IDataObject* data);

// Deletes the files written for [drop], which nobody will use.
void DiscardDrop(const DropData& drop);

// The parts of a file's name as another app gives it, made safe to create
// under a folder of ours: no drive, no "..", no reserved name. Empty when
// nothing is left.
std::vector<std::wstring> SafeParts(const std::wstring& name);

}  // namespace ferret_drag

#endif  // FERRET_DRAG_DROP_DATA_H_
