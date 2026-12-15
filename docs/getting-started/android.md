---
order: 4
---
# Ferret on Android

> **TL;DR**
>
> 1. Install Ferret and open it once.
> 2. Allow notifications, so you can see that Ferret is running.
> 3. Turn off battery optimization for Ferret (and your phone maker's own killer, see below).
> 4. Add Ferret's **Send clipboard** tile to Quick Settings: copy something, tap the tile, and it's on your laptop.

Android loves to stop apps in the background. That is the number one reason apps like Ferret "lose" your phone.

Ferret runs a small background service, shows one quiet notification while it does, and reconnects the moment your phone wakes up or changes network.

Don't want the notification? Swipe it away (Android 14+). Ferret keeps running and leaves it hidden until Ferret starts again.

<figure class="shot shot-narrow">
  <img src="/assets/docs/android-home-light.webp" alt="Ferret on an Android phone: a connected Mac with Send files, Send clipboard and Ring" width="380" height="822" loading="lazy">
  <img src="/assets/docs/android-home-dark.webp" alt="Ferret on an Android phone: a connected Mac with Send files, Send clipboard and Ring" width="380" height="822" loading="lazy">
</figure>

## 📦 Install

Download [Ferret-android.apk](https://github.com/SoFluffyOS/ferret/releases/latest/download/Ferret-android.apk) on your phone and open it. Android asks once whether your browser may install apps: tap **Settings**, turn on **Allow from this source**, go back and tap **Install**. It comes from GitHub, not the Play Store, so Android asks.

Google Play Protect warns or blocks instead? See [When Android stops the install](#-when-android-stops-the-install).

Then open Ferret on the phone and on your computer, on the same Wi-Fi. Each shows the other under **Nearby**. Tap **Pair** and check that both screens show the same six digits. See [Pair your devices](pairing.md).

That's it. Ferret now keeps running when you close the app.

That's why the ••• menu and **Settings → Advanced** say **Close Ferret**, not Quit: it closes the screen, and your devices stay connected. Want it fully off? **Pause** it from the notification, or stop it in **Settings → Apps → Ferret → Force stop**.

Going back works like in Android's own apps: swipe from the edge and the page shrinks to show the one behind it (Android 14 and later). Let go to go back, or swipe back the other way to stay.

## 🚧 When Android stops the install

Google Play Protect checks every app you install from outside the Play Store. Ferret isn't on the Play Store, and it asks for things scammers ask for too: your messages and calls, your notifications, and accessibility (to control the phone from your computer). So Play Protect may stop and ask before it installs Ferret.

What you see depends on your phone. There are three different cases.

**🔍 App scan recommended.** Play Protect hasn't seen this app before and offers to check it. **Scan app** sends some details about the app to Google, which looks at them and answers. It's details about Ferret, not your messages or files. Fine with that? Tap **Scan app**, and install when it's done. Rather not? Tap **Don't install** and [install from a computer](#-install-from-a-computer).

**⚠️ Play Protect says the app is harmful.** That's a verdict, not a question. First check where your copy came from: only trust the APK from [Ferret's releases on GitHub](https://github.com/SoFluffyOS/ferret/releases/latest). If it came from there, Play Protect is most likely reacting to the permissions above. Some phones then show **More details**, then **Install anyway**, and may ask for your fingerprint or PIN. Others don't: [install from a computer](#-install-from-a-computer). Either way, please [tell us](https://github.com/SoFluffyOS/ferret/issues), so we can ask Google to look again.

**⛔ App blocked to protect your device.** In some countries, Android blocks apps downloaded from the web that ask for messages, notifications or accessibility. There is no button past it on the phone. [Install from a computer](#-install-from-a-computer) instead.

Ferret is open source, built on GitHub from the code you can read, and talks only to your own devices. See [Privacy](../privacy.md).

### 💻 Install from a computer

You need **adb**, Android's tool for talking to phones. It comes with Android Studio, or get Google's [platform tools](https://developer.android.com/tools/releases/platform-tools).

1. On the phone, turn on **USB debugging**. See [Turn on debugging on the phone](../features/mirroring-with-a-cable.md#-turn-on-debugging-on-the-phone).
2. Plug it in and tap **Allow** on the phone.
3. Download [Ferret-android.apk](https://github.com/SoFluffyOS/ferret/releases/latest/download/Ferret-android.apk) on the computer and run:

   ```bash
   adb install Ferret-android.apk
   ```

That's it. Updates from Ferret itself install over it as usual.

### ❓ "Developer not verified"

Ferret's releases are registered with Google, so you shouldn't see this. If you do, check that you downloaded Ferret from [Ferret's releases on GitHub](https://github.com/SoFluffyOS/ferret/releases/latest), and please [tell us](https://github.com/SoFluffyOS/ferret/issues).

## 🔔 The notification

Android requires a notification while an app runs in the background. Ferret keeps it useful and silent:

- **Connected to MacBook** when a paired device is connected, or **Waiting for your devices** when none is around.
- **Send clipboard** sends what you copied to your connected devices.
- **Pause 1 h** stops all networking for an hour, even if Ferret restarts in between. Tap **Resume** to come back early.
- Tap the notification to open Ferret.

On Android 13 and later, Ferret asks before showing notifications. If you say no, Ferret still runs. You just won't see the notification.

Don't want to see it at all? Long-press it, then turn off the **Stay connected** category. Ferret keeps running.

## 🔋 Battery settings

Android's battery optimization can put Ferret to sleep, and some phone makers add a second killer on top.

Ferret shows what is in the way on its **Stay connected** card, each with a **Fix** button. For your phone maker it writes the exact steps under the button.

The short version: **Settings → Apps → Ferret → App battery usage → Unrestricted**.

Samsung, Xiaomi, OnePlus, Oppo, Huawei or Vivo? See [Keep Ferret running on Android](android-keep-running.md) for the steps on your phone.

Ferret notices when Android stopped it anyway, and tells you: "Android stopped Ferret 3 times today". That is your hint to check these settings.

## ⚡ The Quick Settings tile

Android doesn't let apps read your clipboard in the background. The **Ferret** tile is the one-tap workaround:

1. Pull down Quick Settings, tap the pencil, and drag **Ferret** into your tiles. On Android 13 and later, Ferret can add it for you.
2. Copy something.
3. Tap the tile. Your clipboard is on your laptop.

Easy, right?

- The tile shows the connected device under its name, or **Not connected**.
- Long-press the tile to open Ferret.

## 🧩 Home screen widgets

Long-press your home screen, tap **Widgets**, and find Ferret. There are two:

- 💻 **Your computer** (4×1): your computer's name and how it's doing: **Connected**, **Seen 5 min ago** or **Paused**. **Send**, the clipboard button, puts what you copied on it. The bell rings it. A connected computer goes first, then the one you saw last.
- 📋 **Recent clips** (4×2): the last few clips from your other devices, one line each, with where and when they came from. Tap one and it's on your phone's clipboard.

Private clips, like passwords from a password manager, and one-time codes never show up in the widget. Nothing you copied on the phone does either. While Ferret is paused, or **Receive automatically** is off in Clipboard settings, no clip shows at all.

The clips live in memory only, like the list in Ferret. They leave the widget when Ferret stops. One catch: if Android ends Ferret without a word, such as to free memory, the last clips stay on the widget until it's drawn again. And the widgets stay on the home screen: nothing shows on the lock screen.

## 🚀 Start when the phone starts

Ferret asks you once, on the **Stay connected** card: **Start Ferret when Pixel 7 restarts?** Tap **Yes** and it's back as soon as you unlock your phone after a restart. Tap **Not now** and it reconnects only when you open it.

Either way, Ferret comes back by itself right after an update. Changed your mind? **Settings → Background → Start when the phone starts**.

## 🔄 After sleep and Wi-Fi changes

Ferret reconnects right away when:

- your phone joins a network, or its Wi-Fi changes,
- the screen turns on, or the phone leaves deep sleep,
- Android lets Ferret back on the network,
- you open the app.

It checks which connections still answer, replaces the ones that died, and calls your paired devices at their last known address without waiting for discovery. While none of your devices is connected, it looks again every 15 minutes, without waking the phone for it. So it stays light on battery.

🦊

## 🔓 Power-ups

Want more? With [Shizuku](../android-modes/shizuku.md) or [root](../android-modes/root-magisk.md), Ferret can send your clipboard on its own and set itself up in one tap. Start with [what works without them](../android-modes/standard.md).
