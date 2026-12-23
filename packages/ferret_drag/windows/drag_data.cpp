#include "drag_data.h"

#include <shlwapi.h>
#include <strsafe.h>

#include <algorithm>
#include <utility>

#include "drop_data.h"

using Microsoft::WRL::ComPtr;

namespace ferret_drag {
namespace {

CLIPFORMAT Registered(const wchar_t* name) {
  return static_cast<CLIPFORMAT>(::RegisterClipboardFormatW(name));
}

HGLOBAL Memory(const void* bytes, size_t length) {
  HGLOBAL memory = ::GlobalAlloc(GMEM_MOVEABLE, std::max<size_t>(length, 1));
  if (memory == nullptr) {
    return nullptr;
  }
  void* target = ::GlobalLock(memory);
  if (target == nullptr) {
    ::GlobalFree(memory);
    return nullptr;
  }
  memcpy(target, bytes, length);
  ::GlobalUnlock(memory);
  return memory;
}

bool CopyMedium(const FORMATETC& format, const STGMEDIUM& from,
                STGMEDIUM* to) {
  *to = {};
  to->tymed = from.tymed;
  switch (from.tymed) {
    case TYMED_HGLOBAL: {
      const void* bytes = ::GlobalLock(from.hGlobal);
      if (bytes == nullptr) {
        return false;
      }
      to->hGlobal = Memory(bytes, ::GlobalSize(from.hGlobal));
      ::GlobalUnlock(from.hGlobal);
      return to->hGlobal != nullptr;
    }
    case TYMED_ISTREAM:
      to->pstm = from.pstm;
      to->pstm->AddRef();
      return true;
    case TYMED_ISTORAGE:
      to->pstg = from.pstg;
      to->pstg->AddRef();
      return true;
    case TYMED_GDI:
      to->hBitmap = static_cast<HBITMAP>(
          ::OleDuplicateData(from.hBitmap, format.cfFormat, 0));
      return to->hBitmap != nullptr;
  }
  return false;
}

// Runs this thread's messages until [is_done], among them the ones that
// bring the answer. False when the app is quitting.
bool PumpUntil(const std::function<bool()>& is_done) {
  while (!is_done()) {
    MSG message;
    while (!is_done() && ::PeekMessageW(&message, nullptr, 0, 0, PM_REMOVE)) {
      if (message.message == WM_QUIT) {
        ::PostQuitMessage(static_cast<int>(message.wParam));
        return false;
      }
      ::TranslateMessage(&message);
      ::DispatchMessageW(&message);
    }
    if (!is_done()) {
      ::MsgWaitForMultipleObjectsEx(0, nullptr, INFINITE, QS_ALLINPUT,
                                    MWMO_INPUTAVAILABLE);
    }
  }
  return true;
}

std::string Utf8(const std::wstring& text) {
  int length = ::WideCharToMultiByte(CP_UTF8, 0, text.data(),
                                     static_cast<int>(text.size()), nullptr, 0,
                                     nullptr, nullptr);
  std::string bytes(static_cast<size_t>(length), '\0');
  ::WideCharToMultiByte(CP_UTF8, 0, text.data(), static_cast<int>(text.size()),
                        bytes.data(), length, nullptr, nullptr);
  return bytes;
}

std::wstring HostOf(const std::wstring& link) {
  size_t start = link.find(L"://");
  if (start == std::wstring::npos) {
    return L"Link";
  }
  start += 3;
  std::wstring host =
      link.substr(start, link.find_first_of(L"/?#", start) - start);
  return host.substr(host.rfind(L'@') + 1);
}

}  // namespace

ComPtr<IDataObject> FilesToDrag(const std::vector<std::wstring>& paths) {
  std::vector<PIDLIST_ABSOLUTE> items;
  for (const std::wstring& path : paths) {
    PIDLIST_ABSOLUTE item = nullptr;
    if (SUCCEEDED(
            ::SHParseDisplayName(path.c_str(), nullptr, &item, 0, nullptr))) {
      items.push_back(item);
    }
  }

  ComPtr<IDataObject> data;
  ComPtr<IShellItemArray> array;
  if (items.size() == paths.size() && !items.empty() &&
      SUCCEEDED(::SHCreateShellItemArrayFromIDLists(
          static_cast<UINT>(items.size()),
          const_cast<PCIDLIST_ABSOLUTE*>(items.data()), &array))) {
    array->BindToHandler(nullptr, BHID_DataObject, IID_PPV_ARGS(&data));
  }
  for (PIDLIST_ABSOLUTE item : items) {
    ::CoTaskMemFree(item);
  }
  return data;
}

DragData::~DragData() {
  for (Held& held : held_) {
    ::ReleaseStgMedium(&held.medium);
  }
}

void DragData::Hold(CLIPFORMAT format, const void* bytes, size_t length) {
  Held held = {};
  held.format = FORMATETC{format, nullptr, DVASPECT_CONTENT, -1, TYMED_HGLOBAL};
  held.medium.tymed = TYMED_HGLOBAL;
  held.medium.hGlobal = Memory(bytes, length);
  if (held.medium.hGlobal != nullptr) {
    held_.push_back(held);
  }
}

void DragData::AddText(const std::wstring& text) {
  Hold(CF_UNICODETEXT, text.c_str(), (text.size() + 1) * sizeof(wchar_t));
}

void DragData::AddLink(const std::wstring& link) {
  // The shortcut is a list of settings: never a second line in it.
  if (link.find_first_of(L"\r\n") != std::wstring::npos) {
    return;
  }

  std::string bytes = Utf8(link);
  Hold(Registered(CFSTR_INETURLW), link.c_str(),
       (link.size() + 1) * sizeof(wchar_t));
  Hold(Registered(CFSTR_INETURLA), bytes.c_str(), bytes.size() + 1);

  File file;
  file.promised.name = SafeParts(HostOf(link) + L".url").back();
  file.bytes = "[InternetShortcut]\r\nURL=" + bytes + "\r\n";
  files_.push_back(std::move(file));
  DescribeFiles();
}

void DragData::AddFiles(std::vector<PromisedFile> files, FetchFile fetch) {
  fetch_ = std::move(fetch);
  for (PromisedFile& promised : files) {
    File file;
    file.promised = std::move(promised);
    files_.push_back(std::move(file));
  }
  DescribeFiles();
}

void DragData::DescribeFiles() {
  std::vector<uint8_t> bytes(offsetof(FILEGROUPDESCRIPTORW, fgd) +
                             files_.size() * sizeof(FILEDESCRIPTORW));
  auto* group = reinterpret_cast<FILEGROUPDESCRIPTORW*>(bytes.data());
  group->cItems = static_cast<UINT>(files_.size());
  for (size_t index = 0; index < files_.size(); index++) {
    group->fgd[index].dwFlags =
        static_cast<DWORD>(FD_UNICODE) | FD_PROGRESSUI;
    ::StringCchCopyW(group->fgd[index].cFileName,
                     ARRAYSIZE(group->fgd[index].cFileName),
                     files_[index].promised.name.c_str());
  }
  Hold(Registered(CFSTR_FILEDESCRIPTORW), bytes.data(), bytes.size());
}

HRESULT DragData::ReadFile(LONG index, STGMEDIUM* medium) {
  if (index < 0 && files_.size() == 1) {
    index = 0;
  }
  if (index < 0 || static_cast<size_t>(index) >= files_.size()) {
    return DV_E_LINDEX;
  }

  *medium = {};
  File& file = files_[static_cast<size_t>(index)];
  if (!file.bytes.empty()) {
    medium->pstm =
        ::SHCreateMemStream(reinterpret_cast<const BYTE*>(file.bytes.data()),
                            static_cast<UINT>(file.bytes.size()));
    if (medium->pstm == nullptr) {
      return E_OUTOFMEMORY;
    }
    medium->tymed = TYMED_ISTREAM;
    return S_OK;
  }

  // It outlives the wait, whatever the messages meanwhile bring.
  ComPtr<DragData> self(this);
  if (!file.asked) {
    file.asked = true;
    fetch_(file.promised.id, [self, index](std::optional<std::wstring> path) {
      File& fetched = self->files_[static_cast<size_t>(index)];
      fetched.answered = true;
      fetched.path = path.value_or(std::wstring());
    });
  }
  if (!PumpUntil([&file]() { return file.answered; }) || file.path.empty()) {
    return E_FAIL;
  }
  HRESULT opened = ::SHCreateStreamOnFileEx(
      file.path.c_str(), STGM_READ | STGM_SHARE_DENY_WRITE, 0, FALSE, nullptr,
      &medium->pstm);
  if (SUCCEEDED(opened)) {
    medium->tymed = TYMED_ISTREAM;
  }
  return opened;
}

IFACEMETHODIMP DragData::GetData(FORMATETC* wanted, STGMEDIUM* medium) {
  if (wanted == nullptr || medium == nullptr) {
    return E_INVALIDARG;
  }
  if (!files_.empty() && wanted->cfFormat == Registered(CFSTR_FILECONTENTS)) {
    return (wanted->tymed & TYMED_ISTREAM) != 0
               ? ReadFile(wanted->lindex, medium)
               : DV_E_TYMED;
  }
  for (const Held& held : held_) {
    if (held.format.cfFormat == wanted->cfFormat &&
        held.format.dwAspect == wanted->dwAspect &&
        (held.format.tymed & wanted->tymed) != 0) {
      return CopyMedium(held.format, held.medium, medium) ? S_OK
                                                          : E_OUTOFMEMORY;
    }
  }
  return DV_E_FORMATETC;
}

IFACEMETHODIMP DragData::GetDataHere(FORMATETC* wanted, STGMEDIUM* medium) {
  return E_NOTIMPL;
}

IFACEMETHODIMP DragData::QueryGetData(FORMATETC* wanted) {
  if (wanted == nullptr) {
    return E_INVALIDARG;
  }
  if (!files_.empty() && wanted->cfFormat == Registered(CFSTR_FILECONTENTS)) {
    return (wanted->tymed & TYMED_ISTREAM) != 0 ? S_OK : DV_E_TYMED;
  }
  for (const Held& held : held_) {
    if (held.format.cfFormat == wanted->cfFormat &&
        (held.format.tymed & wanted->tymed) != 0) {
      return S_OK;
    }
  }
  return DV_E_FORMATETC;
}

IFACEMETHODIMP DragData::GetCanonicalFormatEtc(FORMATETC* wanted,
                                               FORMATETC* same) {
  if (same != nullptr) {
    same->ptd = nullptr;
  }
  return E_NOTIMPL;
}

// Windows keeps the drag's picture and what became of the drop here.
IFACEMETHODIMP DragData::SetData(FORMATETC* format, STGMEDIUM* medium,
                                 BOOL release) {
  if (format == nullptr || medium == nullptr) {
    return E_INVALIDARG;
  }
  Held held = {};
  held.format = *format;
  held.format.ptd = nullptr;
  if (release) {
    held.medium = *medium;
  } else if (!CopyMedium(*format, *medium, &held.medium)) {
    return E_OUTOFMEMORY;
  }
  auto same = std::find_if(held_.begin(), held_.end(), [&](const Held& other) {
    return other.format.cfFormat == format->cfFormat &&
           other.format.tymed == format->tymed;
  });
  if (same != held_.end()) {
    ::ReleaseStgMedium(&same->medium);
    held_.erase(same);
  }
  held_.push_back(held);
  return S_OK;
}

IFACEMETHODIMP DragData::EnumFormatEtc(DWORD direction,
                                       IEnumFORMATETC** formats) {
  if (direction != DATADIR_GET) {
    return E_NOTIMPL;
  }
  std::vector<FORMATETC> all;
  for (const Held& held : held_) {
    all.push_back(held.format);
  }
  if (!files_.empty()) {
    all.push_back(FORMATETC{Registered(CFSTR_FILECONTENTS), nullptr,
                            DVASPECT_CONTENT, -1, TYMED_ISTREAM});
  }
  return ::SHCreateStdEnumFmtEtc(static_cast<UINT>(all.size()), all.data(),
                                 formats);
}

IFACEMETHODIMP DragData::DAdvise(FORMATETC* format, DWORD flags,
                                 IAdviseSink* sink, DWORD* connection) {
  return OLE_E_ADVISENOTSUPPORTED;
}

IFACEMETHODIMP DragData::DUnadvise(DWORD connection) {
  return OLE_E_ADVISENOTSUPPORTED;
}

IFACEMETHODIMP DragData::EnumDAdvise(IEnumSTATDATA** connections) {
  return OLE_E_ADVISENOTSUPPORTED;
}

IFACEMETHODIMP DragData::SetAsyncMode(BOOL async) { return S_OK; }

IFACEMETHODIMP DragData::GetAsyncMode(BOOL* async) {
  *async = fetch_ == nullptr ? FALSE : TRUE;
  return S_OK;
}

IFACEMETHODIMP DragData::StartOperation(IBindCtx* context) {
  running_ = true;
  return S_OK;
}

IFACEMETHODIMP DragData::InOperation(BOOL* running) {
  *running = running_ ? TRUE : FALSE;
  return S_OK;
}

IFACEMETHODIMP DragData::EndOperation(HRESULT result, IBindCtx* context,
                                      DWORD effects) {
  running_ = false;
  return S_OK;
}

}  // namespace ferret_drag
