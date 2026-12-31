# Changelog

## [Unreleased]

## [0.8.0] - 2026-12-31

Transfers go on where they stopped, and Windows and Linux get a small window from the tray icon.

### Added

#### 🪟 Windows
- **Ferret by the clock**: click the tray icon for a small window with your devices, as in a Mac's menu bar, without opening the whole app. [How](docs/getting-started/windows.md#-the-tray-and-closing-the-window)
- **Drag and drop**: drop text and links on a device, not only files, or attachments straight from a mail. Drag a file that just arrived, a photo or a clip out into any app. [How](docs/features/drop.md)

#### 🐧 Linux
- **Ferret by the panel**: click the tray icon for a small window with your devices, on X11 and on Wayland outside GNOME. [How](docs/getting-started/linux.md#-the-tray-and-closing-the-window)
- **Drag and drop**: drop text, links and pictures on a device, not only files. Drag a file that just arrived, a photo or a clip out into any app. [How](docs/features/drop.md)

### Changed

#### 🖥️ Ferret Desktop
- **Less round windows**: windows start with 16 px corners instead of 20, which looked too round on small ones. If you already changed anything in Ferret Desktop, such as its wallpaper or dock, yours stay as they are.

#### 📦 Files
- **Sending no longer takes over the popover**: once you drop files, the page comes back with a small card above the shelf. **Hide** it and the files keep going, or **Cancel** to really stop them. If one fails, the card says how far it got, at which file it stopped and why, also when it was hidden. The window's card has both buttons too. [How](docs/features/drop.md#-send-files)

### Fixed

#### 🖥️ Ferret Desktop
- **Open in its own window**: the app takes the new window's size right away, not only once you resize it.
- **Keep on top**: no longer offered on Linux with Wayland, where it did nothing.

#### 📦 Files
- **Cancel right after sending**: cancelling before the other device answered no longer leaves the transfer stuck on both sides.
- **Resume after a failed transfer**: **Resume** goes on at the file where it stopped, in the same folder, instead of sending everything a second time. That works after a dropped connection, a full disk, a damaged file or a file that changed meanwhile, and after Ferret restarts or crashes on either side, for 7 days. It only goes to the devices that still miss something. The button says **Try again** when it has to start over. [How](docs/features/drop.md#-dropped-connection-it-continues)

#### 🐧 Linux
- **Phone windows**: they keep moving after you close Ferret's own window to the tray, and typing goes to the window in front.

#### 🪟 Windows
- **Lock when hidden**: with a Ferret PIN, closing Ferret to the tray now counts as hidden once no phone window is open either, so it locks after the time you picked. [How](docs/getting-started/ferret-pin.md)
- **Quitting**: Ferret no longer crashes as it closes.
- **Dropped files**: their paths are no longer printed when Ferret runs from a terminal.

## [0.7.0] - 2026-12-22

Ferret Desktop becomes a desktop for your phone, on a Mac, Windows or Linux.

### Added

#### 🖥️ Ferret Desktop
- **A desktop for your phone**: the phone's apps in a dock and a launcher, each in a window you move, resize and snap. It reopens as you left it. On Windows and Linux it fills the screen; F11 leaves. [How](docs/features/ferret-desktop.md)
- **Open app from the menu bar**: **Open app** on a phone's row on Home searches its apps; **Enter** opens one in its own window, or in the phone's desktop when that's open. [How](docs/features/ferret-desktop.md#open-one-app-from-the-menu-bar)
- **Apps move between phone and computer**: click an app open on the phone to move it into a window. Closing a window closes the app on the phone (after asking); **Move to the phone** hands it back open.
- **Windows and desktops**: an Alt + Tab switcher, **Task view** (Ctrl + Shift + D) and several desktops to drag windows between.
- **Make it yours**: reorder and pin dock apps, put apps and widgets (media, clock, calendar, battery) on the wallpaper, and pick Ferret's own wallpapers or your own picture. Settings live under ⚙ in the dock, with **Touch mode** and the size of the phone's apps.
- **Notifications, music and sound**: answer, dismiss or open the phone's notifications in the dock, with **Ongoing** ones and media controls on top. While the desktop is open, the phone's sound plays on your computer (Android 11+), and its music pauses when you leave.
- **Mac menus and keys**: submenus as on a Mac, the desktop's commands in the menu bar, and ⌥ Space, ⌥ Tab and ⌃ ⌥ N.
- **Smooth and sharp**: hidden windows decode nothing, pictures are pixel-exact, and an app that can't show says why, with **Try again**.

#### 🪞 Screen
- **Its own window on Windows and Linux**: **Show screen** opens in a window in the phone's shape, as on a Mac. [How](docs/features/mirroring.md)
- **Pinch to zoom** from your trackpad, on the phone's screen or in Ferret Desktop.

### Changed

#### 🪞 Screen
- **Decoded on the graphics card on Windows and Linux**, so several windows stay smooth. `FERRET_H264_GPU=0` turns it off.
- **Pinyin and Japanese choices** open where you typed, not in the window's corner.

## [0.6.0] - 2026-12-18

### Added

- 🪟 **Ferret Desktop** (beta): click **Desktop** on an Android phone plugged into your Mac and open its apps, each in a window of its own, at the window's size, with your mouse and keyboard. The phone's screen stays free, and closing the window gives the app back to the phone. Apps that protect their screen, such as some banking apps, show a black window. [How](docs/features/ferret-desktop.md)
- 📦 **Drop an app on the phone's screen to install it**: over a cable or Wireless debugging, an `.apk` dropped on the phone's screen installs, and any other file goes to its Downloads, with progress and one plain line if it fails. Over Wi-Fi, files go with Drop. No mouse? **••• → Send file…**.
- 📋 **Copy on the phone, paste on your computer**: while a phone's screen shows over a cable, whatever it copies lands on your computer's clipboard.
- 🖱️ **A PC's or Linux computer's keyboard and mouse on your other computers** (beta): turn it on in **Settings → Control**, then **Ctrl+Alt+→** sends them to your Mac or another computer and **Ctrl+Alt+Esc** brings them back. Ctrl+C is ⌘C on a Mac, also for a Ctrl from PowerToys, AutoHotkey or Logi Options+; swapped Ctrl and ⌘ in macOS yourself? Turn off **Ctrl is ⌘ on a Mac**. On Linux it takes the `input` group. [How](docs/features/remote-input.md)

### Changed

- 🔌 **A plugged-in phone shows over its cable**: faster than Wi-Fi, and the mouse and keyboard work from the start. Ferret on the phone tells your computer which phone it is, so another phone of the same model never stands in for it. Update Ferret on the phone too.
- 🕹️ **Control comes with the picture over Wi-Fi**: Ferret asks the phone for control right away, no **Control** click first. Tapped **Always** before? It just works.
- ⌨️ **Real key presses**: over a cable, letters are typed as keys in your keyboard's layout, like scrcpy does, so a game sees `W` held down and an app's one-key shortcuts work.

### Fixed

- 🔒 **Turning a feature off for a device stops its answers at once**: an answer that was still being made, or waiting to go out, when you turned that feature off for a device no longer reaches it.
- 🖱️ **Clicks keep working after a trackpad scroll**: scrolling a phone's screen with a Mac's trackpad, then clicking, no longer leaves every later click ignored, seen on Android 17. The trackpad and the mouse are now one mouse on the phone, as in scrcpy.
- 🖱️ **The Dock icon brings back what's open**: with a phone's screen open and Ferret's main window closed, clicking Ferret in the Dock brings the screen to the front instead of opening the main window again. The main window opens only when nothing else is.
- 🔌 **Phones on a cable show before you pair anything**: with **Look for phones on a cable** on, a phone plugged in with USB debugging now shows under **Nearby** on the welcome screen too, with **Show screen**.
- 📱 **iPhone screens show on Windows and Linux**: mirroring an iPhone over AirPlay no longer fails right away with "This computer couldn't show the picture". Ferret decodes the video with Windows' own decoder, or on Linux with GStreamer (a hardware decoder when there is one) or FFmpeg. A computer without one says which package to install. An Android phone's screen gets the same decoders: H.264 at up to 60 fps instead of JPEG pictures.
- 🔒 **Touch ID asks once on a Mac**: with **Lock when hidden** set to Right away, the Touch ID prompt no longer closes Ferret's menu bar window and locks it again behind you. Pass it and Ferret is open.
- ⌨️ **Shortcuts wait for the unlock**: ⌃⌥V on a locked Ferret shows the lock screen, then Recent clips once you unlock. Same for Settings from the menu bar.
- 📥 **The shelf shows again after unlocking**: it no longer stays on "3 items, hidden" until something else changes.
- 🧊 **No more freezing while devices announce themselves**: Ferret could hang for good, using a full CPU core, if another device's announce or a LocalSend device's arrived just as it started looking for devices, such as at launch or after waking.
- 🍎 **Mac permission prompts explain themselves in English**: asking for Local Network, Accessibility, Bluetooth or automation access showed the raw `NS…UsageDescription` key instead of why Ferret needs it.

## [0.5.0] - 2026-12-07

### Added

- 🔒 **Ferret PIN**: lock Ferret with its own 4–6 digit PIN in **Settings**, so someone at your phone or computer can't read your clips, texts or notifications, or send anything but the phone's own clipboard. It locks when Ferret starts, on **Lock now**, and when it's been hidden for the time you pick. Touch ID, Face ID, Windows Hello or a fingerprint can unlock it too. Forgot it? Approve on a paired phone or tablet, or start over.
- 📡 **Faster finding on iPhone**: Ferret on iOS now uses multicast like every other platform. Ferret on your iPhone and LocalSend devices find each other right away, instead of after a few seconds of asking each address on the Wi-Fi.
- 📤 **Choose in Ferret from the iPhone's share sheet**: always there, even when no device is connected. Ferret opens on the device list right away, with LocalSend devices and devices still connecting.

### Changed

- 🔍 **Search again** in the device list is full width, like the other buttons.
- 🧹 **Take Activity lines away**: every line that's over has a ✕, copied clips and texts too. **Clear** on the Activity page takes them all away and can be undone for a moment; calls and transfers going on stay. **Settings → This device → Show Activity** keeps only what's going on now under your devices.
- 🖼️ **Pictures in Recent clips**: a copied picture shows itself, not just a picture icon.
- 🪟 **Clearer device rows on a Mac**: in the menu bar popover, a device shows that it opens in Ferret's window. The shelf fades where it scrolls on, so you can tell there's more.

### Fixed

- 📋 **Recent clips opens once**: pressing its keyboard shortcut again shows Ferret without stacking another Recent clips page, so one Back is enough.
- 🖱️ **Control ends cleanly when the other computer stops answering**: your Mac gets its pointer back within seconds instead of after a minute, keys and buttons are let go, and input that piled up isn't replayed when the other computer wakes. The Mac's pointer also stays put while you control the other screen, even with another app in front.
- 🪟 **No more freeze when controlling Ferret's own window on Windows**: closing, minimizing or maximizing Ferret on a PC you control from another computer works again, instead of freezing Ferret and ending control. The tray icon opens Ferret even while it's busy, and starting Ferret again brings up the one already running.

## [0.4.0] - 2026-12-03

### Added

- 🎟️ **Send once without pairing**: a Ferret device that isn't paired can send files, a link or copied text to yours after you tap **Allow once**. Both screens show the same six digits, every offer asks first, and nothing is remembered.
- 📥 **Receive from other phones in Settings → Files**: Quick Share and LocalSend each get a row there to let phones without Ferret send for 10 minutes. The one-file offer under **Do more** now names the apps.
- 🌑 **Phone screen off**: showing a phone over a cable, pick **Phone screen off** behind **•••**. The phone's screen goes dark while you keep seeing and controlling it on the computer. It comes back on when you stop.

### Fixed

- 🔁 **Reconnecting after a restart**: when a restarted device and the other one dialed each other at the same moment, both connections could drop, and they stayed apart until the next try. Now both ends keep the same one.
- 🏠 **Networks Ferret learned**: a network where Ferret just met one of your devices is saved before it quits, so it still counts as known next time.
- 🙅 **Declining a file**: Activity says **Declined** when you turn an offer down, instead of naming the device that sent it as the one that said no.
- 🌐 **Anywherelan**: **Also reach over your VPN** now finds your Anywherelan address, and your ZeroTier address on Windows. **Fix connection** no longer mistakes them for your home network.
- 🔄 **Updating from About on Android**: **Install** in **Settings → About** shows each step there, and asks for **Install unknown apps** before it downloads.

## [0.3.0] - 2026-11-29

### Fixed

- 🤖 **Android opens again**: Ferret 0.2.0 closed right after its splash screen on every Android phone. Thanks for the report!

### Added

- 🌐 **16 more languages**: Chinese (Simplified and Traditional), Dutch, French, German, Indonesian, Italian, Japanese, Korean, Polish, Portuguese (Brazil), Russian, Spanish, Thai, Turkish and Ukrainian. Ferret follows your system, or pick one in **Settings → Advanced → Language**. Spot a word that sounds off? [Tell me](https://github.com/SoFluffyOS/ferret/issues).

## [0.2.0] - 2026-11-29

### Added

- 🍎 **iPhone public beta**: [join on TestFlight](https://testflight.apple.com/join/BPcfxPt2).
- 🍎 **iPhone actions without opening Ferret**: Ring Device, Open Link, Lock Computer and Play or Pause run from Shortcuts and Siri while Ferret stays closed. Send Clipboard does too when iOS lets it read the clipboard. On iOS 18, put **Send Clipboard**, **Lock Computer** or **Play or Pause** in Control Center or on the Action Button, and the **Your Computer** widget gives you Send, Lock and Ring.
- 🍎 **Send Last Photo**: your newest photo or screenshot, to any of your devices, from Shortcuts or Siri.
- 🍎 **Big files keep going**: Send File from Shortcuts hands the file to iOS, which keeps sending after you leave Ferret, with progress on the lock screen and in the Dynamic Island on iOS 18.
- 🔒 **Lock never asks**: **Lock** under **Power and sound** locks the computer right away, at most once every 10 seconds. Don't want a device to? Turn off **Lock this Mac with one tap** on its page. Shortcuts, Tasker and `ferret-cli lock` do it too.
- ⏯️ **Play or pause from scripts**: `ferret-cli media <device> toggle`, `next` or `previous`, and the same in Tasker.
- 🤖 **Home screen widgets on Android**: **Your computer** sends it your clipboard or rings it, in one tap. **Recent clips** puts a clip from your other devices on your phone's clipboard. Private clips and one-time codes never show.

### Changed

- ⏸️ **Pause holds after a restart**: paused for an hour, or until you resume? Ferret stays paused when it starts again, on every device.

## [0.1.0] - 2026-11-25

The first release. Your phone and your computers, working as one: on the Wi-Fi you already have, with no account and no cloud.

Things marked *Beta* work in my tests but haven't met enough real devices yet. Tried one? [Tell me how it went](https://github.com/SoFluffyOS/ferret/issues).

### Added

#### 🔑 Pair and stay connected
- **Pairing**: tap **Pair** next to a device near you and check that both screens show the same six digits. Or scan a QR code, from Ferret or the phone's own camera. No account, ever.
- **Pair once, join them all**: a device you pair with one of yours joins all of them, once each asks you. **Forget** removes it everywhere (each one asks too), or only here.
- **Flaky Wi-Fi, handled**: a device that drops says **Reconnecting…** instead of offline, and comes back right after sleep or a network change. A slow link says **weak connection**.
- **Easy on your phone's battery**: once all your devices are connected, Android stops waking Ferret for every announce on the Wi-Fi. It listens again the moment one drops or you open Nearby.
- **Fix connection**: says in plain words why a device won't connect, with the fix. Firewalls on Windows and Linux, café Wi-Fi that keeps devices apart, your phone's hotspot, mobile data.
- **Work laptops**: Fix connection says when a work VPN carries everything, even traffic to your phone, and when the firewall needs an administrator. A [page for your IT team](docs/getting-started/work-computer.md) lists ports, what leaves the device and the Mac permissions.
- **Easy to read for anyone**: plain words, calm colors and short buttons that still fit at 200% text. **Copy details for a helper** puts a short report on the clipboard for whoever helps you.
- **Away from home**: already on Tailscale, ZeroTier or WireGuard? Ferret reaches your devices through your own VPN, and moves back to the Wi-Fi at home. No Ferret server. The page says how much went over it, since that's your mobile data.
- **On the road**: your laptop on your phone's hotspot finds the phone right away, even on a hotspot it never joined before. On café or hotel Wi-Fi that keeps devices apart, the device's page says so and points to the hotspot.
- **New phone?** Pair it and Home asks **Is this your new Pixel 7?** One tap and it takes the old one's name, pin and settings.
- **New computer?** Migration Assistant or a restored backup brings Ferret along, and it starts there as a new device with a list of what to pair again. Two computers never answer as one.
- **Forget means forget**: a removed device loses its "Always allow" answers, and its notifications and clips leave this one.
- **Says who needs an update** instead of staying offline.
- **A calm first two minutes**: right after pairing, Home shows your device and one thing to try. The extras wait until something went through.
- **Your iPhone under Nearby**: with Ferret open, an iPhone shows up on your computer, and your computer on the iPhone. Tap **Pair**, no QR code needed.
- **iPhone asks about the local network when it makes sense**: a short card says why before iOS asks, not at first launch. Said no? Nearby and Fix connection take you to Settings.
- **What a device can use** lists only what does something between the two. No calls or texts rows for an iPhone.

#### 📋 Clipboard
- **Clipboard sync**: copy on one device, paste on another. Text, links and images. Password-manager items stay put.
- **Recent clips**: the last 20 things you copied, on any device. **⌃⌥V** opens them from any app on a Mac.
- Copied with no device around? It goes as soon as the device is back.

#### 📦 Files and folders
- **Drop**: drag files or a whole folder onto a device. Checked with SHA-256, never overwrites, and a transfer cut off by the Wi-Fi goes on by itself when the device is back.
- **Fast**: a folder of small files streams without waiting on each file, and big files go at full speed, encrypted. Sharing a big file from Android starts at once, with no copy and no extra space needed. Files sent to Android land straight in Download.
- **Room first**: a file that doesn't fit is turned down before a byte moves, with how much space it needs.
- **Share menus**: **Share → Ferret** on Mac and iPhone, **Send with Ferret** on Windows and Linux. On Android, your connected devices sit right in the share sheet's top row.
- **Needs you**: files from a device you didn't pair wait for **Accept**. **Allow once** lets a guest's phone send you one file.
- **LocalSend and Quick Share**: send to LocalSend, and receive from both. Android phones send to your computer with nothing installed.

#### 📥 Shelf (Mac)
- **Shelf**: a box at the bottom of the popover to put things down for a moment. Drop files, photos, text or links on it, and drag them back out into any app or onto a device. Mid-drag, rest on the menubar icon or shake the pointer and it comes to you. It never leaves your Mac. See [Shelf](docs/features/shelf.md).
- **Keep copies**: turn it on and what you copy lands on the shelf too, until you quit or for a day or a week.
- **Drag photos and clips out**: a phone photo or a Recent clip drags straight into Mail, Finder or any app.
- **Drop on the icon**: files dropped on the menubar icon go to your last device, with 3 seconds to **Undo**.

#### 🔔 From your Android phone
- **Notifications** on your computer, with **Reply** and **Dismiss** synced both ways. One-time codes stay on the phone as **Code hidden**. A busy group chat can't flood your screen: past 3 popups a minute per app, the rest wait quietly in Ferret, where you can reply too.
- **Messages**: read and reply to your texts, with names, photos and pictures.
- **Search your texts**: names, numbers and words, accents or not ("nguyen" finds "Nguyễn").
- **Copy code**: a text with a sign-in code puts just the digits on your clipboard.
- **One notification per text**, even when Google Messages' own notification is mirrored too. Same for a missed call.
- **Call back** from a missed call: your phone dials. Two SIMs? Replies leave from the SIM the conversation used.
- **Calls**: see who's calling, then answer, decline, silence or hang up. Your music pauses while you talk.
- **Private previews**: texts, callers and copied text hide while the computer is locked or someone else's account is in front.

#### 🪞 Screen, photos and camera
- **Show screen**: your phone's screen on your computer, over Wi-Fi (*Beta*) or a cable with no Ferret on the phone (*Beta*). Click, scroll and type on it, with its sound too (*Beta*). On a Mac it gets its own phone-shaped window.
- **Control over Wi-Fi** (*Beta*): click and type on the phone with no cable. The phone asks first and says who's in control the whole time.
- **iPhone and iPad through AirPlay** (*Beta*).
- **Photos**: browse your phone's recent photos and screenshots from the computer, and save the ones you want. New screenshots can land by themselves.
- **Take a photo**: press **⌃⌘P**, shoot on the phone, and it's on your computer's clipboard. On iPhone, **Scan a document** too.
- **Your phone's camera in a window** (*Beta*): **Use camera** on your Android phone's page shows its camera and microphone on your computer, over Wi-Fi.

#### 🖥️ A second display (*Beta*)
- **Another Mac as a display**: click **Use as display** on your other Mac, **Allow** there, and it's a real extra display. Its mouse and keyboard work on it. See [A second display](docs/features/second-display.md).
- **An Android tablet or phone as a display**: same button. Tap to click, drag, hold to right-click, two fingers to scroll.
- **One keyboard and mouse**: press **⌃⌥→** and your Mac's keyboard and mouse work on the computer next to it. **⌃⌥⎋** brings them back, every time. See [Control](docs/features/remote-input.md).

#### 🔍 Find, wake and control
- **Ring** a lost phone or computer, even on silent.
- **Wake** a sleeping computer with Wake-on-LAN.
- **Your phone as a touchpad and keyboard**, or as a **presentation clicker**.
- **Computer actions**: **Sleep**, **Restart…**, **Shut down…**, **Lock**, the volume, or your own commands, from your phone. The computer asks first, once.
- **Lock when your phone leaves**: walk away with your Android phone and your computer locks itself after a 10-second **Cancel**.
- **Media**: see what plays on your other devices, control it, and **Continue here** at the same second.
- **Continue on…**: send a page to another device, or from the browser extension.
- **Battery**: every device's battery, and one heads-up when it's low.

#### 🤖 Scripting
- **`ferret-cli`**: `send`, `devices`, `ring`, `clipboard`, `open`, `notify`, `wake`, `action` and `camera`, with tab completion for bash, zsh and fish.
- **`ferret-cli watch --json`** streams what happens to your own scripts, and **hooks** in `~/.sofluffy/ferret/hooks` run on each event. See [Scripting](docs/features/scripting.md).
- **Tasker** plugin on Android, **Shortcuts** actions on iPhone.

#### 💻 At home on every platform
- 🍏 **Mac**: a menubar app with a popover and a full window, **⌃⌥Space** from any app, a real menu bar with keys, and start at login.
- 🤖 **Android**: a quiet background service and a Quick Settings tile. **Stay connected** says when Android limits Ferret and how to fix it. Swipe Ferret's notice away and it stays away. Ready for Android 17's local network permission.
- 🍎 **iPhone**: the share sheet, Shortcuts, a tip for the Allow Paste question, and files from LocalSend while Ferret is open. A Windows or Linux computer shows an iPhone's notifications over Bluetooth.
- 🪟 **Windows**: an installer just for you, no admin, a tray icon, and one box for the firewall.
- 🐧 **Linux**: a one-line install, an AppImage and a `.deb`, a tray icon, and the one line your firewall needs.
- 👪 **A computer the family shares**: one Ferret per account, each under its own name.

#### 💎 Easy to use, for everyone
- **Your devices are the home screen**, with **Send files**, **Send clipboard** and **Ring** on each row. **Activity** says what just happened.
- **Do more, once**: the extras card on Home goes away with its ✕ and stays in **Settings → Do more**. It only comes back when something new is on offer.
- **Short buttons**: the whole sentence is in the tooltip and what screen readers say.
- **Large text**: up to 200%, and pages grow with it.
- **Accessibility**: VoiceOver and TalkBack (headings to jump between sections, one stop per device or row, a device that connects or drops is spoken), a keyboard alone, and readable contrast in light and dark.
- **Ferret in Vietnamese**, and ready for every language, right-to-left included. [Translate Ferret](docs/contributing/translating.md).
- **Beta tags** on what hasn't met enough real devices yet.

#### 🔒 Privacy and security
- **Updates, when you say so**: once a day Ferret asks GitHub whether a new version is out (one switch in About turns it off). **Install** downloads it, checks it against the release's checksums and its signature, and restarts. Mac, Windows, the Linux AppImage and the Android APK.
- **Local network only**: your devices talk directly, end-to-end encrypted with Noise. Nothing goes through a server.
- **Strangers can only ask to pair**, in short messages and a few at a time. Say no and they wait before they can ask again.
- **What a device can use**: a switch per feature on each device. **Turn everything off** keeps it paired.
- **Watched? You know**: the menubar icon keeps a dot while a device sees your screen or controls your Mac.
- **No hiding in file names**: received names lose the marks that flip text direction.
- **Logs stay clean**: never a path, link or text you copied.
- **Quiet on strange Wi-Fi**: your devices announce themselves only where they met each other before, or while you add a device. Elsewhere they just listen, so nobody at the café can tell it's the same laptop as yesterday. **Always visible** in Advanced makes them announce everywhere.
- **Your Mac's key in the keychain**, where other apps can't copy it from a file.
- **Privacy** and **Security** pages: every byte that leaves a device, and what Ferret protects you from.

#### ❤️ Sponsor
- Ferret is free and always will be. **Settings → About → Sponsor Ferret** opens my GitHub Sponsors page on Mac, Windows, Linux and Android. Never a popup, never a reminder.
