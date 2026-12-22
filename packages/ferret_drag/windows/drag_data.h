#ifndef FERRET_DRAG_DRAG_DATA_H_
#define FERRET_DRAG_DRAG_DATA_H_

#include <objidl.h>
#include <shldisp.h>
#include <shlobj.h>
#include <windows.h>
#include <wrl/client.h>
#include <wrl/implements.h>

#include <functional>
#include <optional>
#include <string>
#include <vector>

namespace ferret_drag {

// Files on this computer, as Explorer drags them. Null when one is gone.
Microsoft::WRL::ComPtr<IDataObject> FilesToDrag(
    const std::vector<std::wstring>& paths);

struct PromisedFile {
  std::string id;
  std::wstring name;
};

// Calls back with a path once there is one, or nothing when there is none
// to be had. It may answer long after it was asked.
using FetchFile = std::function<void(
    const std::string& id,
    std::function<void(std::optional<std::wstring>)> done)>;

// Text, and files that aren't here yet, for another app. A file is fetched
// when that app first reads it; it waits, while this app goes on.
class DragData
    : public Microsoft::WRL::RuntimeClass<
          Microsoft::WRL::RuntimeClassFlags<Microsoft::WRL::ClassicCom>,
          IDataObject, IDataObjectAsyncCapability> {
 public:
  ~DragData() override;

  void AddText(const std::wstring& text);
  // Also a shortcut file, for a link dropped on the desktop.
  void AddLink(const std::wstring& link);
  void AddFiles(std::vector<PromisedFile> files, FetchFile fetch);

  IFACEMETHODIMP GetData(FORMATETC* wanted, STGMEDIUM* medium) override;
  IFACEMETHODIMP GetDataHere(FORMATETC* wanted, STGMEDIUM* medium) override;
  IFACEMETHODIMP QueryGetData(FORMATETC* wanted) override;
  IFACEMETHODIMP GetCanonicalFormatEtc(FORMATETC* wanted,
                                       FORMATETC* same) override;
  IFACEMETHODIMP SetData(FORMATETC* format, STGMEDIUM* medium,
                         BOOL release) override;
  IFACEMETHODIMP EnumFormatEtc(DWORD direction,
                               IEnumFORMATETC** formats) override;
  IFACEMETHODIMP DAdvise(FORMATETC* format, DWORD flags, IAdviseSink* sink,
                         DWORD* connection) override;
  IFACEMETHODIMP DUnadvise(DWORD connection) override;
  IFACEMETHODIMP EnumDAdvise(IEnumSTATDATA** connections) override;

  // Lets Explorer read on a thread of its own, so it doesn't freeze while a
  // photo comes from the phone.
  IFACEMETHODIMP SetAsyncMode(BOOL async) override;
  IFACEMETHODIMP GetAsyncMode(BOOL* async) override;
  IFACEMETHODIMP StartOperation(IBindCtx* context) override;
  IFACEMETHODIMP InOperation(BOOL* running) override;
  IFACEMETHODIMP EndOperation(HRESULT result, IBindCtx* context,
                              DWORD effects) override;

 private:
  struct Held {
    FORMATETC format;
    STGMEDIUM medium;
  };

  struct File {
    PromisedFile promised;
    // What it holds, for one that needs no fetching.
    std::string bytes;
    bool asked = false;
    bool answered = false;
    std::wstring path;
  };

  void Hold(CLIPFORMAT format, const void* bytes, size_t length);
  void DescribeFiles();
  HRESULT ReadFile(LONG index, STGMEDIUM* medium);

  std::vector<Held> held_;
  std::vector<File> files_;
  FetchFile fetch_;
  bool running_ = false;
};

}  // namespace ferret_drag

#endif  // FERRET_DRAG_DRAG_DATA_H_
