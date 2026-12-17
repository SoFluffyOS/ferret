# Ferret Desktop

> **TL;DR**
>
> 1. Connect your Android phone to your computer with USB debugging on, over a cable or Wireless debugging.
> 2. Open the phone in Ferret and click **Desktop**.
> 3. Type an app's name and press Enter. It opens in a window of its own. That's it.

Some apps only live on your phone. A web app, a chat app, a dashboard. [Show screen](mirroring-with-a-cable.md) puts the whole phone on your computer, but in a tall, narrow window, and the phone is busy while you use it.

Ferret Desktop opens **one app** in **one window**, at the size of that window. Make the window big and the app lays itself out like on a tablet. Your phone's own screen stays free for something else.

> 🧪 **Beta.** It was tested on a Mac with an Android emulator, not yet on many phones.

## 🚀 Open an app

1. Open your phone in Ferret. In its **Screen** section, click **Desktop**.
2. The search field is ready. Type a few letters of the app's name.
3. Press **Enter**, or click the app.

Already showing the phone's screen over adb? **•••** → **Desktop** opens the same launcher. A phone on adb that isn't paired has **Desktop** next to **Show screen** under **Nearby**.

The app opens in a window titled with its name. Open another one and you get another window. Back in the launcher, ⌘K goes to the search field.

Without a search, the launcher shows:

- **Open on Pixel 9**: what is open on the phone right now. Click one and it **moves** into a window, with what it was doing. No second copy.
- **Favourites**: right-click an app and pick **Add to favourites**.
- **Recent**: the last apps you opened here.
- **All apps**.

## 🪟 Use it like a desktop app

- **Resize the window** and the app follows. It isn't stretched: the phone makes room for it at that size.
- **Mouse**: click, scroll, hover. A right-click is a right-click, so long-press menus open. Your mouse's back button is **Back**, and so is the arrow at the start of the window's bar.
- **Keyboard**: type as usual. `⌘V` pastes your computer's clipboard. What the app copies lands on your computer.
- **Your input method works**: Vietnamese Telex, Pinyin, Japanese, accents and dictation compose on your computer as in any app, and the finished word lands in the phone's app.
- **Drop files on the window**: an app (`.apk`) installs on the phone, and any other file goes to its **Downloads**, with progress and one plain line if it fails. `⇧⌘O` picks files instead. The file lands in Downloads, not inside the app: open it from there.
- **Screenshot**: the camera in the window's bar, or `⇧⌘S`, saves just that app to **Downloads › Ferret**, named after the phone and the app.
- **Close the window** and the app goes **back to the phone**, still open, behind what the phone shows. **•••** › **Move to Pixel 9** puts it **in front** on the phone's screen, as if you'd tapped its icon. If the phone won't bring it forward, Desktop says so: open it from the phone's recent apps.
- **•••** in the window's bar:
  - 📌 **Keep on top**: the window stays above your other apps, handy for a chat.
  - 🌙 **Phone screen off**: the phone's own screen goes dark while its apps go on here. It's one screen, so it goes for every window of that phone, and comes back on when the last one closes.
  - 📎 **Send file…** (`⇧⌘O`): the same as dropping files on the window.

## 📏 Size

The window gives the app its room. **100 %** (the size button, top right of the launcher) makes one point on your screen one point in the app, the size things have on a tablet. Pick **125 %** or **150 %** if the text is too small for you. It applies to the next window you open.

## 🔌 What you need

- An Android phone with **Android 10** or later.
- A way in through adb, as for [Show a phone with a cable](mirroring-with-a-cable.md): a USB cable with **USB debugging**, or **Wireless debugging** on the same Wi-Fi (Android 11 and later). Neither yet? **Desktop** says so and **How** walks you through it.
- For a paired phone, a Ferret on it recent enough to say which phone it is. Desktop never guesses by name: another phone of the same model on your desk must not get your apps.
- Ferret on the phone, paired, gives the launcher the apps' **icons**. Without it (an older Ferret, or a phone that isn't paired) you get their names, from adb, on a letter tile.

## 🩺 When it doesn't work

| Ferret says | What to do |
|---|---|
| Connect Pixel 9 | Connect the phone with a cable or Wireless debugging, and allow debugging. Click **How** for the steps. Already connected? Update Ferret on the phone, so it can say which phone it is |
| Couldn't look at Pixel 9's apps | Ferret lost adb on the way. Click **Try again**; if it keeps happening, unplug the phone and plug it in again |
| Desktop needs Android 10 or later | The phone can't make a display for an app. Use [Show screen](mirroring-with-a-cable.md) instead |
| Pixel 9 can't send more apps at once | The phone's video encoder is full. Close one of its windows, then open the app again |
| Gmail stayed on Pixel 9 | Some apps only open on the phone's own screen: use Show screen for those. An app in split screen stays too: leave split screen and try again |
| Pixel 9 couldn't send Gmail | Try again. If it keeps happening, restart the phone |
| Pixel 9 isn't connected anymore | The cable was pulled, or Wireless debugging went off. Connect it again, then open the app again. If it had opened, it's back on the phone |
| No apps found | Unlock the phone and click **Try again** |

A window stays **black**? That app protects its screen (banking apps, DRM video), as with any screen capture.

## 🧭 Limits

| Computer | Works |
|---|---|
| macOS | Yes, each app in its own window |
| Windows, Linux | Not yet: **Desktop** shows on a Mac only for now |
| Android, iPhone | No |

- **How many apps at once** depends on the phone: most can send 2 to 4. Ferret tells you when it's full.
- **Sound** stays on the phone.
- The app's own **on-screen keyboard** doesn't show in the window. Your computer's keyboard types instead.

## 🔐 Privacy

The pictures go from the phone to your computer over adb: the cable, or your own Wi-Fi with Wireless debugging.

The list of apps, names and icons, goes from Ferret on your phone to a paired computer over Ferret's own encrypted connection. Ferret on your computer asks for it when you open **Desktop**. Any computer paired with the phone can ask for it while **Let my computers ask to see this screen** is on, in the phone's **Screen** settings; turn that off and the phone answers with no apps. Ferret on the phone reads only the apps that have an icon in your launcher, never every package. Nothing is sent anywhere else.

## 🙏 Thanks

This works thanks to [scrcpy](https://github.com/Genymobile/scrcpy) by Genymobile, under the Apache License 2.0. Its server makes the display on the phone.
