#include "drop_data.h"

#include <shellapi.h>
#include <shlobj.h>
#include <shlwapi.h>
#include <wrl/client.h>

#include <algorithm>
#include <cwctype>
#include <filesystem>
#include <optional>

#include "pictures.h"

using Microsoft::WRL::ComPtr;

namespace ferret_drag {
namespace {

CLIPFORMAT Registered(const wchar_t* name) {
  return static_cast<CLIPFORMAT>(::RegisterClipboardFormatW(name));
}

CLIPFORMAT LinkFormat() { return Registered(CFSTR_INETURLW); }

CLIPFORMAT PngFormat() { return Registered(L"PNG"); }

FORMATETC Format(CLIPFORMAT format, DWORD medium = TYMED_HGLOBAL,
                 LONG index = -1) {
  return FORMATETC{format, nullptr, DVASPECT_CONTENT, index, medium};
}

bool Has(IDataObject* data, CLIPFORMAT format) {
  FORMATETC wanted = Format(format);
  return data->QueryGetData(&wanted) == S_OK;
}

// Something the other app handed over, given back when this goes.
class Medium {
 public:
  Medium(IDataObject* data, FORMATETC wanted) {
    held_ = data->GetData(&wanted, &medium_) == S_OK;
  }
  ~Medium() {
    if (held_) {
      ::ReleaseStgMedium(&medium_);
    }
  }
  Medium(const Medium&) = delete;
  Medium& operator=(const Medium&) = delete;

  bool held() const { return held_; }
  const STGMEDIUM& get() const { return medium_; }

 private:
  STGMEDIUM medium_ = {};
  bool held_ = false;
};

std::vector<uint8_t> Bytes(IDataObject* data, CLIPFORMAT format) {
  Medium medium(data, Format(format));
  if (!medium.held() || medium.get().tymed != TYMED_HGLOBAL) {
    return {};
  }
  HGLOBAL memory = medium.get().hGlobal;
  const auto* bytes = static_cast<const uint8_t*>(::GlobalLock(memory));
  if (bytes == nullptr) {
    return {};
  }
  std::vector<uint8_t> copy(bytes, bytes + ::GlobalSize(memory));
  ::GlobalUnlock(memory);
  return copy;
}

std::wstring Text(IDataObject* data, CLIPFORMAT format) {
  std::vector<uint8_t> bytes = Bytes(data, format);
  std::wstring text(reinterpret_cast<const wchar_t*>(bytes.data()),
                    bytes.size() / sizeof(wchar_t));
  return text.substr(0, text.find(L'\0'));
}

std::vector<std::wstring> Paths(IDataObject* data) {
  Medium medium(data, Format(CF_HDROP));
  if (!medium.held()) {
    return {};
  }
  auto drop = static_cast<HDROP>(medium.get().hGlobal);
  UINT count = ::DragQueryFileW(drop, 0xFFFFFFFF, nullptr, 0);
  std::vector<std::wstring> paths;
  for (UINT index = 0; index < count; index++) {
    UINT length = ::DragQueryFileW(drop, index, nullptr, 0);
    std::wstring path(length, L'\0');
    ::DragQueryFileW(drop, index, path.data(), length + 1);
    paths.push_back(path);
  }
  return paths;
}

std::vector<FILEDESCRIPTORW> Descriptors(IDataObject* data) {
  std::vector<uint8_t> bytes = Bytes(data, Registered(CFSTR_FILEDESCRIPTORW));
  size_t start = offsetof(FILEGROUPDESCRIPTORW, fgd);
  if (bytes.size() < start) {
    return {};
  }
  const auto* group =
      reinterpret_cast<const FILEGROUPDESCRIPTORW*>(bytes.data());
  size_t room = (bytes.size() - start) / sizeof(FILEDESCRIPTORW);
  size_t count = std::min<size_t>(group->cItems, room);
  return std::vector<FILEDESCRIPTORW>(group->fgd, group->fgd + count);
}

std::wstring NameOf(const FILEDESCRIPTORW& file) {
  return std::wstring(file.cFileName,
                      ::wcsnlen(file.cFileName, ARRAYSIZE(file.cFileName)));
}

bool IsWebLink(const std::wstring& link) {
  return ::StrCmpNIW(link.c_str(), L"http://", 7) == 0 ||
         ::StrCmpNIW(link.c_str(), L"https://", 8) == 0;
}

// Browsers promise a dragged link as a shortcut file too.
bool IsShortcutOnly(const std::vector<FILEDESCRIPTORW>& files) {
  if (files.size() != 1) {
    return false;
  }
  std::wstring name = NameOf(files[0]);
  return ::_wcsicmp(::PathFindExtensionW(name.c_str()), L".url") == 0;
}

DragContent ContentOf(IDataObject* data, int* count) {
  *count = 1;
  if (Has(data, CF_HDROP)) {
    *count = static_cast<int>(Paths(data).size());
    return *count > 0 ? DragContent::kFiles : DragContent::kNone;
  }

  bool has_link =
      Has(data, LinkFormat()) && IsWebLink(Text(data, LinkFormat()));
  std::vector<FILEDESCRIPTORW> files = Descriptors(data);
  if (!files.empty() && !(has_link && IsShortcutOnly(files))) {
    *count = static_cast<int>(files.size());
    return DragContent::kFiles;
  }
  if (has_link) {
    return DragContent::kLink;
  }
  if (Has(data, CF_UNICODETEXT)) {
    return DragContent::kText;
  }
  if (Has(data, PngFormat()) || Has(data, CF_DIB)) {
    return DragContent::kFiles;
  }
  return DragContent::kNone;
}

std::optional<std::filesystem::path> FreshFolder() {
  std::error_code error;
  std::filesystem::path root = std::filesystem::temp_directory_path(error);
  GUID id = {};
  wchar_t name[40] = {};
  if (error || FAILED(::CoCreateGuid(&id)) ||
      ::StringFromGUID2(id, name, ARRAYSIZE(name)) == 0) {
    return std::nullopt;
  }
  std::filesystem::path folder = root / L"ferret-drops" / name;
  std::filesystem::create_directories(folder, error);
  if (error) {
    return std::nullopt;
  }
  return folder;
}

ComPtr<IStream> CreateFileStream(const std::filesystem::path& path) {
  ComPtr<IStream> file;
  ::SHCreateStreamOnFileEx(
      path.c_str(), STGM_CREATE | STGM_WRITE | STGM_SHARE_EXCLUSIVE,
      FILE_ATTRIBUTE_NORMAL, TRUE, nullptr, &file);
  return file;
}

bool WriteBytes(const std::filesystem::path& path, const void* bytes,
                size_t length) {
  ComPtr<IStream> file = CreateFileStream(path);
  return file != nullptr && SUCCEEDED(file->Write(
                                bytes, static_cast<ULONG>(length), nullptr));
}

bool WriteStream(const std::filesystem::path& path, IStream* source) {
  ComPtr<IStream> file = CreateFileStream(path);
  if (file == nullptr) {
    return false;
  }
  // Not CopyTo: some apps don't implement it.
  std::vector<uint8_t> buffer(256 * 1024);
  while (true) {
    ULONG read = 0;
    if (FAILED(source->Read(buffer.data(), static_cast<ULONG>(buffer.size()),
                            &read))) {
      return false;
    }
    if (read == 0) {
      return true;
    }
    if (FAILED(file->Write(buffer.data(), read, nullptr))) {
      return false;
    }
  }
}

bool WriteStorage(const std::filesystem::path& path, IStorage* source) {
  ComPtr<IStorage> file;
  return SUCCEEDED(::StgCreateDocfile(
             path.c_str(), STGM_CREATE | STGM_READWRITE | STGM_SHARE_EXCLUSIVE,
             0, &file)) &&
         SUCCEEDED(source->CopyTo(0, nullptr, nullptr, file.Get())) &&
         SUCCEEDED(file->Commit(STGC_DEFAULT));
}

bool WriteContents(IDataObject* data, LONG index,
                   const FILEDESCRIPTORW& descriptor,
                   const std::filesystem::path& path) {
  Medium medium(data, Format(Registered(CFSTR_FILECONTENTS),
                             TYMED_ISTREAM | TYMED_HGLOBAL | TYMED_ISTORAGE,
                             index));
  if (!medium.held()) {
    return false;
  }
  switch (medium.get().tymed) {
    case TYMED_ISTREAM:
      return medium.get().pstm != nullptr &&
             WriteStream(path, medium.get().pstm);
    case TYMED_ISTORAGE:
      return medium.get().pstg != nullptr &&
             WriteStorage(path, medium.get().pstg);
    case TYMED_HGLOBAL: {
      HGLOBAL memory = medium.get().hGlobal;
      size_t length = ::GlobalSize(memory);
      if ((descriptor.dwFlags & FD_FILESIZE) != 0 &&
          descriptor.nFileSizeHigh == 0) {
        length = std::min<size_t>(length, descriptor.nFileSizeLow);
      }
      const void* bytes = ::GlobalLock(memory);
      bool written = bytes != nullptr && WriteBytes(path, bytes, length);
      ::GlobalUnlock(memory);
      return written;
    }
  }
  return false;
}

// A name in the same folder that is still free, [path]'s own if it can be.
std::filesystem::path FreePath(const std::filesystem::path& path) {
  std::error_code error;
  std::filesystem::path free = path;
  for (int number = 2; std::filesystem::exists(free, error); number++) {
    free.replace_filename(std::to_wstring(number) + L" " +
                          path.filename().wstring());
  }
  return free;
}

// Empty as soon as one can't be written, since the person would take the
// rest for everything they dropped.
std::vector<std::wstring> WritePromised(
    IDataObject* data, const std::vector<FILEDESCRIPTORW>& files,
    const std::filesystem::path& folder) {
  std::vector<std::wstring> dropped;
  for (size_t index = 0; index < files.size(); index++) {
    std::vector<std::wstring> parts = SafeParts(NameOf(files[index]));
    if (parts.empty()) {
      return {};
    }
    std::filesystem::path path = folder;
    for (const std::wstring& part : parts) {
      path /= part;
    }

    std::error_code error;
    bool is_folder =
        (files[index].dwFlags & FD_ATTRIBUTES) != 0 &&
        (files[index].dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) != 0;
    if (is_folder) {
      std::filesystem::create_directories(path, error);
      if (error) {
        return {};
      }
    } else {
      std::filesystem::create_directories(path.parent_path(), error);
      path = FreePath(path);
      if (!WriteContents(data, static_cast<LONG>(index), files[index], path)) {
        return {};
      }
    }

    // A folder's files go with it.
    std::wstring top =
        parts.size() > 1 ? (folder / parts[0]).wstring() : path.wstring();
    if (std::find(dropped.begin(), dropped.end(), top) == dropped.end()) {
      dropped.push_back(top);
    }
  }
  return dropped;
}

std::vector<std::wstring> WritePicture(IDataObject* data,
                                       const std::filesystem::path& folder) {
  std::filesystem::path path = folder / L"Image.png";
  std::vector<uint8_t> png = Bytes(data, PngFormat());
  if (!png.empty() && WriteBytes(path, png.data(), png.size())) {
    return {path.wstring()};
  }
  std::vector<uint8_t> dib = Bytes(data, CF_DIB);
  if (WriteDibAsPng(dib.data(), dib.size(), path.wstring())) {
    return {path.wstring()};
  }
  return {};
}

bool IsReserved(const std::wstring& name) {
  std::wstring stem = name.substr(0, name.find(L'.'));
  std::transform(stem.begin(), stem.end(), stem.begin(), ::towupper);
  if (stem == L"CON" || stem == L"PRN" || stem == L"AUX" || stem == L"NUL") {
    return true;
  }
  return stem.size() == 4 &&
         (stem.compare(0, 3, L"COM") == 0 ||
          stem.compare(0, 3, L"LPT") == 0) &&
         ::iswdigit(stem[3]) != 0;
}

}  // namespace

std::vector<std::wstring> SafeParts(const std::wstring& name) {
  std::vector<std::wstring> parts;
  std::wstring part;
  auto finish = [&parts, &part]() {
    while (!part.empty() && (part.back() == L'.' || part.back() == L' ')) {
      part.pop_back();
    }
    if (!part.empty()) {
      parts.push_back(IsReserved(part) ? L"_" + part : part);
    }
    part.clear();
  };
  for (wchar_t letter : name) {
    if (letter == L'\\' || letter == L'/') {
      finish();
      continue;
    }
    bool is_allowed =
        letter >= 0x20 && ::wcschr(L"<>:\"|?*", letter) == nullptr;
    part.push_back(is_allowed ? letter : L'_');
  }
  finish();
  return parts;
}

DropPreview PreviewDrop(IDataObject* data) {
  DropPreview preview;
  preview.content = ContentOf(data, &preview.count);
  return preview;
}

DropData ReadDrop(IDataObject* data) {
  DropData drop;
  int count = 0;
  drop.content = ContentOf(data, &count);
  switch (drop.content) {
    case DragContent::kNone:
      break;
    case DragContent::kText:
      drop.text = Text(data, CF_UNICODETEXT);
      break;
    case DragContent::kLink:
      drop.text = Text(data, LinkFormat());
      break;
    case DragContent::kFiles: {
      if (Has(data, CF_HDROP)) {
        drop.paths = Paths(data);
        break;
      }
      std::optional<std::filesystem::path> folder = FreshFolder();
      if (!folder) {
        break;
      }
      drop.folder = folder->wstring();
      std::vector<FILEDESCRIPTORW> files = Descriptors(data);
      drop.paths = files.empty() ? WritePicture(data, *folder)
                                 : WritePromised(data, files, *folder);
      if (drop.paths.empty()) {
        DiscardDrop(drop);
        drop.folder.clear();
      }
      break;
    }
  }
  return drop;
}

void DiscardDrop(const DropData& drop) {
  if (drop.folder.empty()) {
    return;
  }
  std::error_code error;
  std::filesystem::remove_all(drop.folder, error);
}

}  // namespace ferret_drag
