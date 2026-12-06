<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="branding/ferret-icon-dark.svg">
    <img src="branding/ferret-icon.svg" alt="Ferret" width="128" height="128">
  </picture>
</p>

<h1 align="center">Ferret</h1>

<p align="center">
  <b>Your phone and your computers, working as one. On your Wi-Fi, with no account.</b>
</p>

<p align="center">
  <b>F.E.R.R.E.T.</b> · <b>F</b>ast <b>E</b>ncrypted <b>R</b>elay for <b>R</b>esuming <b>E</b>very <b>T</b>ask
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0-blue" alt="License: GPL-3.0"></a>
  <a href="https://github.com/sponsors/simonpham"><img src="https://img.shields.io/badge/sponsor-%E2%9D%A4-db61a2" alt="Sponsor"></a>
</p>

Hi folks 👋

You copy something on your phone and need it on your laptop. A file sits on the wrong device. Your phone rings in the other room. Every fix out there wants an account, a cloud, or a phone from one brand.

**Ferret** connects your own devices straight to each other, on the Wi-Fi you're already on. Android, iPhone, Mac, Windows and Linux, in any mix.

- 🔒 **Local network only.** Your devices talk directly, end-to-end encrypted with Noise. Away from home, Ferret can go through your own VPN.
- 🙅 **No account. No cloud. No telemetry.** Nothing to sign up for, nothing phoning home.
- 🔓 **Open source.** GPL-3.0 apps and an MIT protocol, so anyone can build a compatible client.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/assets/readme/window-overview-dark.png">
    <img src="docs/assets/readme/window-overview-light.png" alt="The Ferret window: a phone's Overview with a call, a song and a file on the way" width="720">
  </picture>
</p>

> 🧪 **Status: the first release is out for Android, Mac, Windows and Linux. iPhone is in [public beta on TestFlight](https://testflight.apple.com/join/BPcfxPt2).** Things marked *Beta* below mean it: they work in my tests, not yet on enough real devices.

## ✨ What you can do

### 📋 Clipboard

- Copy on one device, paste on another. Text, links and images.
- Password-manager items stay put.
- **Recent clips**: the last 20 things you copied, anywhere, one click to copy again. **⌃⌥V** opens them from any app on a Mac.

### 📦 Files and folders

- Drop files on a device and they're there. Progress, checked with SHA-256, resumes after a dropped connection, never overwrites.
- Send a whole folder and it arrives as a folder.
- **Share → Ferret** on Mac and iPhone, **Send with Ferret** in the Windows and Linux file managers, and `ferret-cli send`.
- Works with **LocalSend**, and Android phones can send with **Quick Share** with nothing installed.
- A file that doesn't fit is turned down before a byte moves.

### 📥 Shelf (Mac)

- A box at the bottom of the menubar popover to put things down for a moment: files, photos, text, links.
- Drag them back out into any app, or onto a device to send.
- Mid-drag, rest on the menubar icon or shake the pointer, and the shelf comes to you.
- Turn on **Keep copies** and what you copy lands there too. It never leaves your Mac.

### 🔔 Notifications, texts and calls (from Android)

- Your phone's notifications on your computer, with **Reply** and **Dismiss** synced both ways.
- Read and reply to your texts from the computer.
- See who's calling, then answer, decline or silence. Your music pauses while you talk.
- One-time codes stay on the phone as **Code hidden** unless you say otherwise.

### 🔄 Continue where you left off

- Send a page or link to another device with **Continue on…**, or from the browser extension (Chrome, Edge, Brave, Firefox).
- See what plays on your other devices, control it, and **Continue here** at the same second.

### 🪞 Your phone's screen on your computer

- **Show screen** puts an Android phone's screen on your computer, over Wi-Fi with Ferret on the phone. On a Mac it gets its own phone-shaped window. *Beta*.
- 🔊 Its sound comes along too. *Beta*.
- 🕹️ Click, scroll and type on it over Wi-Fi once the phone says yes. *Beta*.
- 🖱️ Or over a cable, with no Ferret needed on the phone. *Beta*, powered by scrcpy's server.
- 📲 iPhone and iPad through AirPlay. *Beta*.
- 📸 Screenshot at full size with one click.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/assets/readme/screen-mirroring-dark.png">
    <img src="docs/assets/readme/screen-mirroring-light.png" alt="A phone's screen in its own window, with Back, Home, Rotate, Screenshot and Stop next to it" width="420">
  </picture>
</p>

### 🖼️ Photos and the camera

- Browse your phone's recent photos and screenshots from the computer, and save the ones you want.
- New screenshots can land on the computer by themselves.
- On a Mac, drag a photo straight out into any app.
- **Take a photo**: press a key on the computer, shoot on the phone, and it's on your clipboard.
- **Use camera**: your Android phone's camera and microphone in a window on your computer, over Wi-Fi. *Beta*.

### 🖥️ A second display

- Your other Mac, or your Android tablet or phone, as one more display for your Mac. Drag windows onto it. *Beta*.
- **One keyboard and mouse**: press **⌃⌥→** and your Mac's keyboard and mouse work on the computer next to it. **⌃⌥⎋** brings them back. *Beta*.

### 🔍 Find, wake and control

- **Ring** a lost phone or computer, even on silent.
- **Wake** a sleeping computer with Wake-on-LAN.
- Use your phone as a **touchpad and keyboard**, or as a **presentation clicker**.
- **Sleep, restart, shut down, lock** or run your own commands on a computer from your phone. The computer asks first, once.
- **Lock when your phone leaves**: walk away with an Android phone and your computer locks itself.
- 🔋 See every device's battery, and hear about it once when it's low.

### 🤖 Scripting

- `ferret-cli watch --json` streams what happens (connected, battery, files, calls) to your own scripts.
- Drop an executable named after an event in `~/.sofluffy/ferret/hooks` and it runs.
- `ferret-cli send`, `devices`, `ring`, `clipboard`, `open`, `notify`, `wake`, `action` and `camera`, with tab completion.
- A **Tasker** plugin on Android and **Shortcuts** actions on iPhone.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/assets/readme/popover-home-dark.png">
    <img src="docs/assets/readme/popover-home-light.png" alt="The Mac menubar popover: your devices, and the shelf at the bottom" width="320">
  </picture>
  &nbsp;
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/assets/readme/phone-photos-dark.png">
    <img src="docs/assets/readme/phone-photos-light.png" alt="A phone's recent photos in the Ferret window" width="440">
  </picture>
</p>

Every feature has its own page in the [docs](docs/index.md).

## 💻 Platforms

| Platform | How it runs | Good to know |
|---|---|---|
| 🤖 **Android** | App with a quiet background service and a Quick Settings tile | Android stops apps reading the clipboard in the background: send with the tile, or let Ferret do it alone with [Shizuku or root](docs/android-modes/shizuku.md). Some phone makers kill background apps: [here's the fix](docs/getting-started/android-keep-running.md). |
| 🍎 **iPhone / iPad** | App, share sheet, Shortcuts | iOS pauses apps you leave, so Ferret syncs **only while it's open**. You send the clipboard with a tap. No notifications, texts or calls from an iPhone through the app, but Windows and Linux (and, in beta, a Mac) can show its notifications and media over [Bluetooth](docs/iphone/index.md). |
| 🍏 **macOS** | Menubar app with a popover, a shelf and a full window | macOS 12 or later (13 or later to start at login). Signed and notarized, outside the App Store (the sandbox would block adb for cable mirroring). |
| 🪟 **Windows** | Window and tray icon | Installs just for you, no admin. Tick one box and Windows Firewall lets your devices in. |
| 🐧 **Linux** | Window and tray icon. AppImage or .deb | On GNOME Wayland, copies go out while Ferret's window is in front (KDE Plasma and Sway watch by themselves with `wl-clipboard`). Stock GNOME needs the AppIndicator extension for the tray. |

## 📦 Install

Downloads are on the [releases page](https://github.com/SoFluffyOS/ferret/releases): Android, Mac, Windows and Linux. The iPhone app is in public beta: [join on TestFlight](https://testflight.apple.com/join/BPcfxPt2).

Then follow the guide for your device:

- [Android](docs/getting-started/android.md)
- [iPhone and iPad](docs/getting-started/iphone.md)
- [Mac](docs/getting-started/mac.md)
- [Windows](docs/getting-started/windows.md)
- [Linux](docs/getting-started/linux.md)

Open Ferret on two devices on the same Wi-Fi, tap **Pair**, and check that both screens show the same six digits. That's it. An iPhone shows up too while Ferret is open on it, or pairs by scanning your computer's QR code. See [Pair your devices](docs/getting-started/pairing.md).

## 🔒 Privacy

Ferret talks only to devices you paired, directly on your network, end-to-end encrypted. Nothing goes through a server. The one exception you turn on yourself: sharing with Quick Share and LocalSend devices nearby, and each of their offers asks you first.

Someone at your unlocked phone or computer? Give Ferret its own PIN, and it shows a lock screen instead of your clips, texts and notifications. It stops a quick look, not someone who digs through your files, so still lock your screen when you walk away. See [Lock Ferret with a PIN](docs/getting-started/ferret-pin.md).

Every byte that goes anywhere else is listed under **What leaves this device** on the [privacy page](docs/privacy.md). What Ferret protects you from, and what it doesn't, is on the [security page](docs/spec/security.md).

## 🛠️ Build from source

You need Flutter, the latest stable version. Your global install works, and so do [puro](https://puro.dev) and [fvm](https://fvm.app). The scripts detect whichever you have.

```bash
git clone --recurse-submodules https://github.com/SoFluffyOS/ferret.git
cd ferret
scripts/get.sh                     # pub get for the whole workspace
scripts/check.sh                   # format, analyze and test everything
cd apps/ferret && flutter run -d macos       # or windows, linux, an emulator
```

A few more scripts you may want:

```bash
scripts/gen.sh                     # proto/ -> packages/protocol
scripts/generate_icons.sh          # every app icon from branding/
scripts/package_macos.sh           # signed DMG
scripts/package_android.sh         # release APK
scripts/package_linux.sh           # AppImage, .deb and Flatpak
scripts/package_windows.ps1        # Windows installer (on Windows)
scripts/docs.sh serve              # the docs site on localhost
```

The command line lives in `apps/ferret_cli`: `dart run bin/ferret.dart --help`.

## 🤝 Contributing

Bug reports, translations and pull requests are all welcome.

- 🐛 **A bug?** Open an issue. Devices won't connect? Open **Fix connection** on the device and paste its **Copy diagnostics** report: no names, no addresses, no content.
- 🌐 **18 languages**: Chinese, Dutch, English, French, German, Indonesian, Italian, Japanese, Korean, Polish, Portuguese, Russian, Spanish, Thai, Turkish, Ukrainian and Vietnamese. Yours missing, or a word off? [Translate Ferret](docs/contributing/translating.md), no code needed.
- 💻 **Code?** Read [CONTRIBUTING.md](CONTRIBUTING.md) and [CONVENTIONS.md](CONVENTIONS.md), then run `scripts/check.sh` before you open a pull request.
- 🔐 **A security problem?** Please report it privately. See [SECURITY.md](SECURITY.md).

## ❤️ Sponsor

Ferret is free and always will be. If it saves you time, you can [sponsor me on GitHub](https://github.com/sponsors/simonpham) ❤️

## 📜 License

The apps are [GPL-3.0](LICENSE). The protocol (`proto/` and the [spec](docs/spec/reference.md)) is [MIT](proto/LICENSE), so you can build your own compatible client.

## Happy Coding 🦊
