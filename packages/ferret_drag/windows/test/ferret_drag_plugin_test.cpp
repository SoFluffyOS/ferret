#include <gtest/gtest.h>
#include <ole2.h>
#include <shlobj.h>
#include <windows.h>
#include <wrl/client.h>

#include <filesystem>
#include <fstream>
#include <iterator>
#include <optional>
#include <string>
#include <thread>
#include <utility>
#include <vector>

#include "drag_data.h"
#include "drop_data.h"
#include "drop_target.h"

using Microsoft::WRL::ComPtr;
using Microsoft::WRL::Make;

namespace ferret_drag {
namespace test {
namespace {

constexpr UINT kAnswer = WM_APP + 1;

CLIPFORMAT Registered(const wchar_t* name) {
  return static_cast<CLIPFORMAT>(::RegisterClipboardFormatW(name));
}

void Put(IDataObject* data, CLIPFORMAT format, const void* bytes,
         size_t length) {
  HGLOBAL memory = ::GlobalAlloc(GMEM_MOVEABLE, length);
  memcpy(::GlobalLock(memory), bytes, length);
  ::GlobalUnlock(memory);
  FORMATETC wanted = {format, nullptr, DVASPECT_CONTENT, -1, TYMED_HGLOBAL};
  STGMEDIUM medium = {};
  medium.tymed = TYMED_HGLOBAL;
  medium.hGlobal = memory;
  ASSERT_EQ(data->SetData(&wanted, &medium, TRUE), S_OK);
}

std::string Contents(const std::filesystem::path& path) {
  std::ifstream file(path, std::ios::binary);
  return std::string(std::istreambuf_iterator<char>(file), {});
}

// How many folders of files written for a drop there are.
ptrdiff_t WrittenFolders() {
  std::error_code error;
  std::filesystem::directory_iterator folders(
      std::filesystem::temp_directory_path() / L"ferret-drops", error);
  return error ? 0 : std::distance(begin(folders), end(folders));
}

class FerretDrag : public testing::Test {
 protected:
  void SetUp() override {
    ASSERT_TRUE(SUCCEEDED(::OleInitialize(nullptr)));
    folder_ = std::filesystem::temp_directory_path() /
              (L"ferret-drag-test-" + std::to_wstring(::GetTickCount64()));
    std::filesystem::create_directories(folder_);
  }

  void TearDown() override {
    std::error_code error;
    for (const std::filesystem::path& path : written_) {
      std::filesystem::remove_all(path.parent_path(), error);
    }
    std::filesystem::remove_all(folder_, error);
    ::OleUninitialize();
  }

  std::wstring Create(const std::wstring& name, const std::string& contents) {
    std::filesystem::path path = folder_ / name;
    std::ofstream(path, std::ios::binary) << contents;
    return path.wstring();
  }

  DropData Read(IDataObject* data) {
    DropData drop = ReadDrop(data);
    for (const std::wstring& path : drop.paths) {
      if (path.find(L"ferret-drops") != std::wstring::npos) {
        written_.push_back(path);
      }
    }
    return drop;
  }

  std::filesystem::path folder_;
  std::vector<std::filesystem::path> written_;
};

TEST(SafeParts, KeepsNamesInsideTheFolder) {
  using Parts = std::vector<std::wstring>;
  EXPECT_EQ(SafeParts(L"photo.jpg"), Parts({L"photo.jpg"}));
  EXPECT_EQ(SafeParts(L"Trip\\a.jpg"), Parts({L"Trip", L"a.jpg"}));
  EXPECT_EQ(SafeParts(L"..\\..\\a.txt"), Parts({L"a.txt"}));
  EXPECT_EQ(SafeParts(L"C:\\a.txt"), Parts({L"C_", L"a.txt"}));
  EXPECT_EQ(SafeParts(L"\\\\server\\a.txt"), Parts({L"server", L"a.txt"}));
  EXPECT_EQ(SafeParts(L"a.txt:hidden"), Parts({L"a.txt_hidden"}));
  EXPECT_EQ(SafeParts(L"nul.txt"), Parts({L"_nul.txt"}));
  EXPECT_EQ(SafeParts(L"com1"), Parts({L"_com1"}));
  EXPECT_TRUE(SafeParts(L"..").empty());
  EXPECT_TRUE(SafeParts(L"").empty());
}

TEST_F(FerretDrag, FilesKeepTheirPaths) {
  std::vector<std::wstring> paths = {Create(L"caf\u00e9 1.txt", "one"),
                                     Create(L"two.txt", "two")};
  ComPtr<IDataObject> data = FilesToDrag(paths);
  ASSERT_NE(data, nullptr);

  DropPreview preview = PreviewDrop(data.Get());
  EXPECT_EQ(preview.content, DragContent::kFiles);
  EXPECT_EQ(preview.count, 2);
  EXPECT_EQ(Read(data.Get()).paths, paths);
}

TEST_F(FerretDrag, AMissingFileStartsNoDrag) {
  EXPECT_EQ(FilesToDrag({(folder_ / L"gone.txt").wstring()}), nullptr);
  EXPECT_EQ(FilesToDrag({}), nullptr);
}

TEST_F(FerretDrag, TextArrivesAsText) {
  auto data = Make<DragData>();
  data->AddText(L"Gr\u00fc\u00dfe\r\nzwei");

  DropData drop = Read(data.Get());
  EXPECT_EQ(drop.content, DragContent::kText);
  EXPECT_EQ(drop.text, L"Gr\u00fc\u00dfe\r\nzwei");
}

TEST_F(FerretDrag, ALinkArrivesAsALinkAndNotItsShortcut) {
  auto data = Make<DragData>();
  data->AddText(L"https://example.com/a?b=1");
  data->AddLink(L"https://example.com/a?b=1");

  EXPECT_EQ(PreviewDrop(data.Get()).content, DragContent::kLink);
  DropData drop = Read(data.Get());
  EXPECT_EQ(drop.text, L"https://example.com/a?b=1");
  EXPECT_TRUE(drop.paths.empty());
}

TEST_F(FerretDrag, ALinkWithALineBreakGetsNoShortcut) {
  auto data = Make<DragData>();
  data->AddLink(L"https://example.com/\r\nIconFile=x");

  EXPECT_EQ(PreviewDrop(data.Get()).content, DragContent::kNone);
}

TEST_F(FerretDrag, FilesThatOnlyExistInTheOtherAppAreWritten) {
  auto data = Make<DragData>();
  FILEGROUPDESCRIPTORW group = {};
  group.cItems = 1;
  group.fgd[0].dwFlags = FD_FILESIZE;
  group.fgd[0].nFileSizeLow = 4;
  wcscpy_s(group.fgd[0].cFileName, L"..\\Rechnung \u00fc.txt");
  Put(data.Get(), Registered(CFSTR_FILEDESCRIPTORW), &group, sizeof(group));
  Put(data.Get(), Registered(CFSTR_FILECONTENTS), "Mailxx", 6);

  FORMATETC any = {Registered(CFSTR_FILECONTENTS), nullptr, DVASPECT_CONTENT, 0,
                   TYMED_HGLOBAL};
  ASSERT_EQ(data->QueryGetData(&any), S_OK);
  DropData drop = Read(data.Get());
  ASSERT_EQ(drop.paths.size(), 1u);
  std::filesystem::path path = drop.paths[0];
  EXPECT_EQ(path.filename(), L"Rechnung \u00fc.txt");
  EXPECT_EQ(path.parent_path().parent_path().filename(), L"ferret-drops");
  EXPECT_EQ(Contents(path), "Mail");
}

TEST_F(FerretDrag, APictureBecomesAPng) {
  auto data = Make<DragData>();
  struct {
    BITMAPINFOHEADER header;
    uint32_t pixels[4];
  } dib = {};
  dib.header.biSize = sizeof(dib.header);
  dib.header.biWidth = 2;
  dib.header.biHeight = 2;
  dib.header.biPlanes = 1;
  dib.header.biBitCount = 32;
  Put(data.Get(), CF_DIB, &dib, sizeof(dib));

  DropData drop = Read(data.Get());
  ASSERT_EQ(drop.paths.size(), 1u);
  EXPECT_EQ(std::filesystem::path(drop.paths[0]).filename(), L"Image.png");
  EXPECT_EQ(Contents(drop.paths[0]).substr(1, 3), "PNG");
}

TEST_F(FerretDrag, ABrokenPictureGivesNothing) {
  auto data = Make<DragData>();
  BITMAPINFOHEADER header = {};
  header.biSize = sizeof(header);
  header.biWidth = 40000;
  header.biHeight = 40000;
  header.biPlanes = 1;
  header.biBitCount = 32;
  Put(data.Get(), CF_DIB, &header, sizeof(header));

  EXPECT_TRUE(Read(data.Get()).paths.empty());
}

TEST_F(FerretDrag, SomethingElseIsNothingToDrop) {
  auto data = Make<DragData>();
  Put(data.Get(), Registered(L"Ferret Test Private"), "x", 1);

  EXPECT_EQ(PreviewDrop(data.Get()).content, DragContent::kNone);
}

// The answer comes as a message, the way Dart's does, while the reader waits.
TEST_F(FerretDrag, PromisedFilesAreFetchedOnceWhenRead) {
  std::wstring photo = Create(L"photo", std::string(300000, 'a'));
  std::vector<std::string> asked;
  DWORD thread = ::GetCurrentThreadId();
  std::vector<std::thread> answers;

  static std::vector<std::pair<std::function<void(std::optional<std::wstring>)>,
                               std::optional<std::wstring>>>
      waiting;
  waiting.clear();
  HWND window = ::CreateWindowExW(0, L"STATIC", L"", 0, 0, 0, 0, 0,
                                  HWND_MESSAGE, nullptr, nullptr, nullptr);
  ::SetWindowLongPtrW(
      window, GWLP_WNDPROC,
      reinterpret_cast<LONG_PTR>(+[](HWND self, UINT message, WPARAM wparam,
                                     LPARAM lparam) -> LRESULT {
        if (message == kAnswer) {
          auto& answer = waiting[static_cast<size_t>(wparam)];
          answer.first(answer.second);
          return 0;
        }
        return ::DefWindowProcW(self, message, wparam, lparam);
      }));

  auto data = Make<DragData>();
  data->AddFiles(
      {{"1", L"IMG \u00e4.jpg"}, {"2", L"b.jpg"}},
      [&](const std::string& id,
          std::function<void(std::optional<std::wstring>)> done) {
        EXPECT_EQ(::GetCurrentThreadId(), thread);
        asked.push_back(id);
        size_t index = waiting.size();
        waiting.emplace_back(std::move(done), photo);
        answers.emplace_back([window, index]() {
          ::Sleep(100);
          ::PostMessageW(window, kAnswer, index, 0);
        });
      });

  EXPECT_EQ(PreviewDrop(data.Get()).count, 2);
  EXPECT_TRUE(asked.empty());

  DropData drop = Read(data.Get());
  Read(data.Get());
  for (std::thread& answer : answers) {
    answer.join();
  }
  ::DestroyWindow(window);

  EXPECT_EQ(asked, std::vector<std::string>({"1", "2"}));
  ASSERT_EQ(drop.paths.size(), 2u);
  EXPECT_EQ(std::filesystem::path(drop.paths[0]).filename(), L"IMG \u00e4.jpg");
  EXPECT_EQ(Contents(drop.paths[0]).size(), 300000u);
}

TEST_F(FerretDrag, OneFileThatCantBeReadRefusesThemAll) {
  std::wstring photo = Create(L"photo", "here");
  auto data = Make<DragData>();
  data->AddFiles({{"1", L"here.jpg"}, {"2", L"gone.jpg"}},
                 [&](const std::string& id,
                     std::function<void(std::optional<std::wstring>)> done) {
                   done(id == "1" ? std::make_optional(photo) : std::nullopt);
                 });

  ptrdiff_t before = WrittenFolders();
  EXPECT_TRUE(Read(data.Get()).paths.empty());
  EXPECT_EQ(WrittenFolders(), before);
}

TEST_F(FerretDrag, FilesWithTheSameNameAllArrive) {
  std::vector<std::wstring> sources = {Create(L"1", "one"), Create(L"2", "two"),
                                       Create(L"3", "three")};
  auto data = Make<DragData>();
  data->AddFiles({{"0", L"a.txt"}, {"1", L"3 a.txt"}, {"2", L"a.txt"}},
                 [&](const std::string& id,
                     std::function<void(std::optional<std::wstring>)> done) {
                   done(sources[std::stoul(id)]);
                 });

  DropData drop = Read(data.Get());
  ASSERT_EQ(drop.paths.size(), 3u);
  EXPECT_EQ(Contents(drop.paths[0]), "one");
  EXPECT_EQ(Contents(drop.paths[1]), "two");
  EXPECT_EQ(Contents(drop.paths[2]), "three");
}

class FerretDropTarget : public FerretDrag {
 protected:
  void SetUp() override {
    FerretDrag::SetUp();
    window_ = ::CreateWindowExW(0, L"STATIC", L"", WS_POPUP, 100, 50, 300, 300,
                                nullptr, nullptr, nullptr, nullptr);
    target_ = Make<DropTarget>(
        window_,
        DropEvents{
            [this](POINT point, const DropPreview&) {
              said_.push_back("entered " + std::to_string(point.x) + "," +
                              std::to_string(point.y));
            },
            [this](POINT) { said_.push_back("moved"); },
            [this]() { said_.push_back("exited"); },
            [this](POINT, DropData) { said_.push_back("dropped"); },
            [this]() { return is_own_; },
        });
    ASSERT_TRUE(target_->Register());
    text_ = Make<DragData>();
    text_->AddText(L"hi");
  }

  void TearDown() override {
    ::DestroyWindow(window_);
    target_.Reset();
    text_.Reset();
    FerretDrag::TearDown();
  }

  HWND window_ = nullptr;
  bool is_own_ = false;
  ComPtr<DropTarget> target_;
  ComPtr<DragData> text_;
  std::vector<std::string> said_;
};

TEST_F(FerretDropTarget, TakesADropWhereDartAllowsIt) {
  DWORD effect = DROPEFFECT_COPY | DROPEFFECT_MOVE;
  target_->DragEnter(text_.Get(), 0, {110, 70}, &effect);
  EXPECT_EQ(effect, static_cast<DWORD>(DROPEFFECT_COPY));

  target_->set_allowed(false);
  effect = DROPEFFECT_COPY;
  target_->DragOver(0, {111, 70}, &effect);
  EXPECT_EQ(effect, static_cast<DWORD>(DROPEFFECT_NONE));

  target_->set_allowed(true);
  effect = DROPEFFECT_COPY;
  target_->Drop(text_.Get(), 0, {111, 70}, &effect);
  EXPECT_EQ(effect, static_cast<DWORD>(DROPEFFECT_COPY));
  EXPECT_EQ(said_, std::vector<std::string>(
                       {"entered 10,20", "moved", "dropped"}));
}

TEST_F(FerretDropTarget, NeverMovesTheOtherAppsFiles) {
  DWORD effect = DROPEFFECT_MOVE;
  target_->DragEnter(text_.Get(), 0, {110, 70}, &effect);
  EXPECT_EQ(effect, static_cast<DWORD>(DROPEFFECT_NONE));
}

TEST_F(FerretDropTarget, RefusesItsOwnDragUntilDartAllowsIt) {
  is_own_ = true;
  DWORD effect = DROPEFFECT_COPY;
  target_->DragEnter(text_.Get(), 0, {110, 70}, &effect);
  EXPECT_EQ(effect, static_cast<DWORD>(DROPEFFECT_NONE));

  effect = DROPEFFECT_COPY;
  target_->Drop(text_.Get(), 0, {110, 70}, &effect);
  EXPECT_EQ(said_, std::vector<std::string>({"entered 10,20", "exited"}));
}

TEST_F(FerretDropTarget, AWindowThatClosesWhileReadingTakesNothing) {
  std::wstring photo = Create(L"photo", "here");
  auto data = Make<DragData>();
  data->AddFiles({{"1", L"a.jpg"}},
                 [&](const std::string&,
                     std::function<void(std::optional<std::wstring>)> done) {
                   ::DestroyWindow(window_);
                   done(photo);
                 });

  ptrdiff_t before = WrittenFolders();
  DWORD effect = DROPEFFECT_COPY;
  target_->DragEnter(data.Get(), 0, {110, 70}, &effect);
  effect = DROPEFFECT_COPY;
  target_->Drop(data.Get(), 0, {110, 70}, &effect);
  EXPECT_EQ(effect, static_cast<DWORD>(DROPEFFECT_NONE));
  EXPECT_EQ(said_, std::vector<std::string>({"entered 10,20"}));
  EXPECT_EQ(WrittenFolders(), before);
}

TEST_F(FerretDropTarget, SaysNothingOnceItsWindowIsGone) {
  ::DestroyWindow(window_);
  EXPECT_FALSE(target_->registered());

  DWORD effect = DROPEFFECT_COPY;
  target_->DragEnter(text_.Get(), 0, {110, 70}, &effect);
  EXPECT_EQ(effect, static_cast<DWORD>(DROPEFFECT_NONE));
  EXPECT_TRUE(said_.empty());
}

}  // namespace
}  // namespace test
}  // namespace ferret_drag
