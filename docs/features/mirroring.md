---
order: 7
---
# Screen

> **TL;DR**
>
> 1. On your computer, click **Show screen** on your phone in Ferret.
> 2. On the phone, choose to share the entire screen, then **Start**.
> 3. Done? Click **Stop**. That's it.

Your phone is charging across the desk. A message comes in, or you want to show an app in a call. Picking the phone up every time gets old.

With Ferret, the phone's screen shows up on your computer. Over your own Wi-Fi, nothing else.

> 🧪 **Beta.** Show screen works in my tests, over Wi-Fi and over a cable, but it hasn't met enough real devices yet. Something off? [Open an issue](https://github.com/SoFluffyOS/ferret/issues).

<figure class="shot">
  <img src="/assets/landing/screen-mirroring-light.webp" alt="A phone's screen in its own window, with Back, Home, Rotate, Screenshot and Stop next to it" width="500" height="700" loading="lazy">
  <img src="/assets/landing/screen-mirroring-dark.webp" alt="A phone's screen in its own window, with Back, Home, Rotate, Screenshot and Stop next to it" width="500" height="700" loading="lazy">
</figure>

## 🚀 One button

**Show screen** is on every phone and tablet in Ferret, connected or not. It is all you need to know.

Ferret picks the way by itself:

1. **A cable**, when the phone is plugged in. It's the FASTEST way, and you can click and type from the start. See [Show a phone with a cable](mirroring-with-a-cable.md).
2. **Ferret on the phone**, over your Wi-Fi. The phone asks you every time, then asks once more to let you click and type. See **Control over Wi-Fi** below.
3. **An iPhone or iPad** gets three steps to do on the iPhone. See [Show an iPhone's screen](mirroring-from-iphone.md).

A plugged-in phone Ferret can't reach over Wi-Fi goes over the cable too.

The name on top of the page says which one you got: **Wi-Fi**, **Cable** or **AirPlay**.

In Ferret's window, **Screen** is also one of the phone's sections in the device list. It starts with the same button.

A no is a no. If someone taps Cancel on the phone, Ferret NEVER goes around it with the cable.

Phone not connected? The page says so, waits, and starts by itself the moment the phone shows up.

## 🪟 A window in the phone's shape

A phone is tall. A window is wide. Put one in the other and you get a small picture with a lot of nothing around it.

So on a Mac the phone gets its OWN window. Click **Show screen** anywhere, the menubar popover included, and it opens.

- **It has the phone's shape.** Drag any edge or corner: the shape holds, so there are never bars around the picture.
- **A slim bar on top** holds the phone's name and its controls, next to the window's own buttons. The picture sits whole under it. Drag the bar to move the window.
- **Turn the phone** and the window turns with it.
- **Each phone gets its size and place back** next time.

On Windows and Linux the phone gets its own window too, in its shape and as big as fits your screen. It keeps that shape as you resize it, turns with the phone, and opens next time where you left it, at that size. The system's title bar names it, so Ferret's bar below holds only the controls. On Linux the shape and the place need X11: most Wayland desktops resize the window freely, with room beside the picture, and choose where it opens.
- The title says whose screen it is: "Pixel — Screen".

Three sizes on the usual keys:

| Keys | Size |
|---|---|
| `⌘0` | Actual size: one phone pixel per screen pixel, bar not counted |
| `⌘+` | Larger |
| `⌘−` | Smaller |

Meanwhile the phone's **Screen** section in Ferret's window says where things stand: "Showing Pixel's screen", since when and which way, with **Bring to front** and **Stop**.

Closing the window stops sharing. That is the only way to be sure nothing shares behind your back.

On Windows and Linux the picture lives in the **Screen** section itself, or in a page on a small window.

## ⏳ While the phone asks

The page tells you what to tap, and how long the question stays:

- "On Pixel, choose to share the entire screen, then Start."
- A clock counts down the minute you have.
- Nothing on the phone after a few seconds? Open the notice from Ferret there.

Android asks every time. Ferret can't skip it, and wouldn't.

## 🧰 The toolbar

One small toolbar, and it NEVER covers the phone's screen.

- **In the phone's own window** it sits in the bar on top: Back, Home, Recents, ••• and Stop. The rest waits behind •••. Stop moving the pointer and the buttons go quiet. Move, and they are back. Their room stays, so the picture never jumps.
- **Everywhere else** it sits under the picture, or beside it with words when that leaves the picture bigger. Short on room? The picture gets smaller, never covered.

| Button | Does | Keys |
|---|---|---|
| Back | The phone's Back | right-click, `⌘[`, `Esc` |
| Home | Home | middle-click, `⌘1` |
| Recents | Recent apps | `⌘2` |
| Rotate | Turns the phone's picture | `⌘R` |
| Screenshot | Saves the picture as it is right now | `⇧⌘S` |
| Keyboard | A field for accents, emoji, another language | `⌘K` |
| The three bars | How the picture is doing, and its presets | |
| ••• | Send file…, Sound, Keep toolbar visible, Notifications panel, Volume, Power, Phone screen off (cable only, see [Show a phone with a cable](mirroring-with-a-cable.md#-keep-the-phones-screen-dark)) | Send file… `⇧⌘O` |
| Stop | Ends it on both devices | |

On Windows and Linux the keys use `Ctrl`.

The phone's own buttons only show when you can press them. Over Wi-Fi, Ferret asks the phone for control as soon as the picture is up. Said no? The **Control** chip asks again. Phone without Ferret control set up? The chip says **View only**, and a click on it says how to turn it on. Phone on Wi-Fi debugging? It offers **Control with the cable** too.

Too narrow for all of it? The toolbar folds what you use least behind **•••**.

Want the window's buttons to stay lit? **••• → Keep toolbar visible**.

## 📸 Screenshot

Click the camera, or press `⇧⌘S`. Ferret saves the phone's screen as a PNG in **Downloads › Ferret**, at the phone's full size, whatever size the window has.

A line above the picture says "Saved to Downloads › Ferret", with **Show in Finder** (**Show in folder** on Windows and Linux). Easy, right?

It works over Wi-Fi too. You can't click a phone that is **View only**, but you can keep what you see.

## 📦 Drop files and apps on the phone

Testing a build, or moving a PDF to your phone? Drag it onto the phone's screen.

- **Over a cable or Wireless debugging**: an `.apk` installs. Any other file goes to the phone's **Downloads**, and Ferret asks the phone to list it in Files and Gallery. Nothing to tap on the phone.
- **Over Wi-Fi with Ferret**: everything goes with [Drop](drop.md), to **Downloads › Ferret** (on Android 9 and older, Drop's own folder). An app lands there too, but it isn't installed: Android only lets a computer install apps over debugging. [Plug in a cable](mirroring-with-a-cable.md) and it is.

While you drag, the screen dims and says what a drop does. No mouse? **••• → Send file…**, or `⇧⌘O`.

A line above the picture says how it goes: "Copying Notes to Pixel… 45%", then "Installing Notes…", then "Notes installed." with **Open**. Drop more while one installs. They wait their turn: "Installing Maps, 2 of 3…".

A file with the same name is already in Downloads? It stays. The new one is `photo (1).jpg`.

| The line says | What to do |
|---|---|
| Pixel has a newer Notes | **Try anyway** asks Android to put the older one on. It only says yes for test builds, and the app's data may not work with it |
| Notes on Pixel comes from someone else | It's signed by someone else. Uninstall it on the phone first, after backing up its data: uninstalling deletes it |
| Not enough space on Pixel for Notes | Free some room on the phone |
| Notes isn't made for Pixel | It's built for another kind of processor |
| Notes needs a newer Android | The phone's Android is too old for it |
| Pixel blocks installs from a computer | See below |
| Couldn't install Notes | **Details** shows what Android said |

Several apps in a row end with one line: "3 apps installed, 1 didn't." **Show** goes through the ones that didn't.

App bundles (`.apks`, `.xapk`, `.apkm`) go to Downloads for now. Folders can't go over the cable yet. Over Wi-Fi they go with Drop.

### When the phone blocks installs

Some phones ask before a computer installs anything, or say no:

- **Xiaomi, Redmi and POCO** (MIUI and HyperOS): open **Settings → Additional settings → Developer options** and turn on **Install via USB**. It wants you signed in to a Mi account, and often a SIM card in the phone.
- **"Installing Notes… Check Pixel, it may be asking you."** The phone shows a question, such as Xiaomi's install prompt or Google Play Protect offering to scan the app. Answer it on the phone.
- A **work profile**, or a phone your company manages, may block it for good. That's your IT team's call.

Good to know: Google's [developer verification](https://developer.android.com/developer-verification/guides/faq) for apps from outside the Play Store doesn't cover apps installed this way, over adb. Your test builds keep working.

## 🔊 Sound

A video on the phone, and the sound stays in your pocket. Not anymore.

**Over Wi-Fi** (🧪 beta), the phone decides. On the phone, open Ferret, then **Settings → To your computer**, and turn on **Send sound too**. Android asks for its "record audio" permission once. It files it under Microphone, but Ferret only captures what the phone PLAYS: music, videos, games. Never the microphone.

From then on, the phone's question says so, and so does its notice: "Sharing screen and sound with MacBook". Sound goes only while the screen is shown.

**Over a cable**, it just works on Android 11 and later. The phone goes quiet while its sound plays here. With the cable in, it comes over the cable even when the picture comes over Wi-Fi.

The sound plays ONCE, whatever shows the phone: its screen, [Ferret Desktop](ferret-desktop.md), or an app's window. Change where it plays and the picture goes on.

On the computer, open **••• → Sound**:

- **On this computer**: the phone's sound plays here, with a volume slider.
- **On Pixel**: it stays on the phone.

Over Wi-Fi the phone keeps playing too. Turn its volume down to hear it only on your computer. Easy, right?

Ferret keeps sound and picture together. A late bit of sound is dropped, never played behind the picture.

## 🖱️ The mouse is a finger

This is for a phone on a cable, or one that let you control it over Wi-Fi:

- **Click** is a touch. **Drag** is a swipe. Click and hold is a long press.
- **Right-click** is Back. **Middle-click** is Home.
- The **wheel** scrolls. So do **two fingers on a trackpad**, and a **pinch** zooms.
- **Typing types.** Over a cable, letters and space are real key presses, in your keyboard's layout. Hold `W` in a game and it stays held. An app's one-key shortcuts work too. Over Wi-Fi they're typed as text.
- Symbols, accents and emoji go as the character they make. Accents and emoji go through the phone's clipboard. You don't have to think about it.
- `⌘V` pastes your computer's clipboard on the phone. `⌘C`, `⌘X`, `⌘A` and `⌘Z` do on the phone what they do here.
- **Copy on the phone, paste on your computer.** Over a cable, whatever the phone copies lands on your computer's clipboard right away. While Ferret is locked it waits, and lands once you unlock. Over Wi-Fi that's [Clipboard](clipboard.md)'s job.

## 🕹️ Control over Wi-Fi

> 🧪 **Beta.** It works in my tests, but it hasn't met enough real devices yet. Something off? [Open an issue](https://github.com/SoFluffyOS/ferret/issues).

No cable on the desk? Click and type on your phone over Wi-Fi anyway.

1. Show the phone's screen. Ferret asks the phone for control by itself.
2. The phone asks: **Let MacBook Air control Pixel 7?** Tap **Once**, **Always** or **No**. Tapped **Always** before? It skips the question.
3. That's it. Back, Home and Recents show up, and the mouse is a finger.

Your phone needs a way to take the clicks. Ferret picks it by itself:

- **Power-ups** (Shizuku or root) when you turned them on. See [Shizuku](../android-modes/shizuku.md) and [Root](../android-modes/root-magisk.md).
- Otherwise **Ferret control**, an accessibility service. It is OFF until you turn it on: on the phone, open Ferret, then **Settings → To your computer → Turn on control…**. Ferret says what it does, then opens Android's Accessibility settings. Tap **Ferret control** and turn it on.

While it lasts, the phone says **Being controlled by MacBook Air** with **Stop control**, on Home and in a notice you can't swipe away. **Stop sharing** next to it ends the picture too. Control ends with the picture, always.

**Always** skips the question next time for that computer. Changed your mind? **Ask every time** in the same settings.

A few things work differently with Ferret control than with a cable or power-ups:

- A drag lands on the phone once you let go of the mouse button. Taps, long presses and the wheel feel the same.
- Typing goes into the text field that has the cursor. Arrow up and down, and keys outside a text field, do nothing.
- `⌘C`, `⌘X`, `⌘V` and `⌘A` work in text fields. `⌘Z` doesn't.

An iPhone can't be controlled from a computer. iOS doesn't let any app do that, so Ferret can't either.

## 📶 Good, Slow, Poor

No row of numbers under the picture. Three bars, one word.

Click the bars for three presets:

- **Auto**: Ferret adapts.
- **Sharp**: full size.
- **Fast**: smaller, smooth.

Over a cable a change restarts the picture at once. Over Wi-Fi the phone would have to ask you again, so it applies next time.

The numbers are still there, at the bottom of that panel, for when you want them.

## 🔁 When the connection drops

Wi-Fi hiccups. Ferret keeps the last picture, dims it and says "Reconnecting to Pixel…".

Back within 20 seconds? The picture goes on, with NO new prompt. It is the same sharing you said yes to.

Longer than that, the phone stops sharing for real. The page says "Lost Pixel" and waits. When the phone is back, Ferret asks it again, once.

Pulled the cable? Plug it back in and the picture picks up by itself.

## 🛑 Stopping

**Stop** ends it on both devices. So does closing the phone's window, and leaving the page where there is no window: Back asks "Stop showing Pixel?" first.

Nothing shares from a window or a page that is closed.

While a screen is shown, Activity has a pinned line, "Showing Pixel's screen", with **Stop**. Click it to bring the picture back to the front.

Asked for a second phone while one is on screen? Ferret asks before it swaps them. Never silently.

Rotate the phone and the picture follows. Screen off? The picture dims and says so, with **Wake** when the phone is on a cable.

Want it the other way round, your phone driving the computer? That is [Control](remote-input.md).

## 🔐 You stay in charge

Nobody sees your screen without you knowing.

- **Every time**, Android asks you with its own prompt. Ferret never remembers a yes. There is no "Always".
- **While it happens**, a notice you can't swipe away says "Sharing screen with MacBook" with **Stop**. The home card says it too, and Android shows its own icon in the status bar.
- **Over a cable it is different.** A phone that allowed your computer for debugging doesn't ask each time, and shows no notice. Ferret says so the first time, right above the picture. Only do this with your own phone.
- **Afterwards**, both devices keep a line such as "MacBook saw this phone's screen for 12 min at 21:10". The last 20 are under **Screen**: in **Settings → To your computer** on the phone, in **Settings → From your phone** on the computer.
- Don't want it at all? On the phone, turn off **Let my computers ask to see this screen** in **Settings → To your computer**.
- Only one computer you'd rather keep out? On the phone, open that computer in Ferret and turn off **Ask to see this phone's screen**. It can't even ask anymore.

Phone in your pocket when the computer asks? Ferret posts a notice: "MacBook wants to see this screen". Tap it to get the prompt. The question stays for a minute.

Said no? The same computer can ask again after 30 seconds, not before.

Only devices you paired can even ask. One computer at a time.

## 🩺 When it doesn't start

The page always says why, with the button that fits:

| It says | What to do |
|---|---|
| Pixel said no | Someone tapped Cancel on the prompt. **Ask again** lights up after half a minute, with a countdown |
| Nobody answered on Pixel | Wake the phone, then **Ask again** |
| Pixel isn't connected | Open Ferret on the phone, or plug it in. It starts by itself |
| Pixel couldn't show the question | Open Ferret on the phone, or allow its notifications |
| Screen sharing is off on Pixel | On Pixel: open Ferret's settings, then Screen, and turn it on |
| Stopped on Pixel | Someone tapped Stop there. **Show again** |
| Pixel stopped sharing | Android ends sharing when the phone locks (Android 15 and later) or when you stop it from the status bar. Unlock it, then **Show again** |
| Lost Pixel | The page waits and picks up when the phone is back |

**Try again** only shows after a real failure.

## 🎞️ How the picture travels

The phone encodes its screen as H.264 video with its hardware encoder: up to 1080p, up to 60 frames per second, 2 to 8 Mbps. Ferret picks the bitrate from how the connection is doing, and drops frames instead of falling behind.

It travels inside the same encrypted connection as everything else in Ferret. No server, no cloud.

A Mac decodes it with its own hardware decoder. Windows decodes it with its own H.264 decoder, on the graphics card. Linux uses VA-API on the graphics card when it has it, else the decoder GStreamer or FFmpeg already has on your computer. Either way, the picture goes to the screen without being copied around. A computer without any gets a JPEG picture about 10 times per second instead: slower, but it works with nothing to install. See [Show an iPhone's screen](mirroring-from-iphone.md#-this-computer-cant-play-the-video-yet) for what to install.

## 🧭 Limits per platform

| Phone | Shares its screen |
|---|---|
| Android 7 and later | Yes |
| iPhone and iPad | No. iOS only lets an app record itself |

| Computer | Shows the phone | Picture | Its own window |
|---|---|---|---|
| macOS | Yes | H.264, up to 60 fps | Yes |
| Windows | Yes | H.264, up to 60 fps (JPEG on Windows N without the Media Feature Pack) | Yes |
| Linux | Yes | H.264, up to 60 fps, with GStreamer's or FFmpeg's decoder (JPEG without one) | Yes; on Wayland it may not keep its shape or place |

- **Sound** needs Android 10 or later over Wi-Fi, Android 11 or later over a cable. Some apps (a few video and call apps) don't let their sound be captured: they stay silent on the computer.
- **Protected screens stay black.** Banking apps, password fields and DRM video can tell Android to hide them from any capture. Ferret can't see them, and shouldn't.
- **One app only**: on Android 14 and later the prompt lets you share a single app instead of the whole screen. Ferret shows whatever you pick.
- **One phone at a time.** A second phone takes the first one's place, after asking.
- **No full screen** for the phone's window yet. The green button makes it as big as the screen allows.
