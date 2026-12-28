# Ferret Desktop

> **TL;DR**
>
> 1. Connect your Android phone to your computer with USB debugging on, over a cable or Wireless debugging.
> 2. Open the phone in Ferret and click **Desktop**.
> 3. A desktop for that phone opens, with its apps in the dock. Click one and it opens in a window. That's it.

Some apps only live on your phone. A web app, a chat app, a dashboard. [Show screen](mirroring-with-a-cable.md) puts the whole phone on your computer, but in a tall, narrow window, and the phone is busy while you use it.

Ferret Desktop gives the phone a **desktop of its own** on your computer: a dock, a launcher and windows you move, resize and snap. Each app opens in **its own window**, at the size of that window. Make the window big and the app lays itself out like on a tablet. Your phone's own screen stays free for something else.

> 🧪 **Beta.** It was tested on a Pixel and an Android emulator, not yet on many phones.

## 🚀 Open an app

1. Open your phone in Ferret. In its **Screen** section, click **Desktop**.
2. The phone's desktop opens in a window of its own, titled **Pixel 9 — Desktop**. On Windows and Linux it fills the screen, with the dock as its only bar. **F11**, or the ⤡ button in the dock, leaves full screen. Out of full screen, the button at the end of the window's bar, or F11 again, puts it back. A hint says so each time it fills the screen. Until the phone's apps arrive, or if the phone can't be reached, the bar stays at the top in full screen, with **Close** at its start and **Exit full screen** at its end. On a Mac, **⌃⌘F**, the window's green button or the button at the end of its bar fills the screen, and the bar steps aside there too; ⌃⌘F again, or the ⤡ button in the dock, leaves.
3. Click an app in the **dock**, or open the **launcher** at the start of the dock, type a few letters of the app's name and press **Enter**.

Already showing the phone's screen over adb? **•••** → **Desktop** opens the same desktop. A phone on adb that isn't paired has **Desktop** next to **Show screen** under **Nearby**.

Already using an app on the phone itself? While one is open there, the top of the launcher lists it under **Open on Pixel 9**: click it and it moves into a window, where you left it. **✕** beside it closes it on the phone, as swiping it away from the phone's recent apps does. Stuck? Right-click it and pick **Force stop**: it stops all of it, even what it does in the background. It always asks first.

The dock starts with your **favourites**, the apps you opened on this desktop lately, and those open on the phone when the desktop opened. It takes them once, as the desktop opens, so it doesn't shift under you, and it follows what you use from one time to the next. Drag an icon with the mouse to put it where you want it, or drop an open app among them to keep it there. Right-click one to unpin it. Once you move or pin one, the dock keeps your order and your choices for that phone. Open another app and you get another window. Open one that is already open and its window comes to the front.

In the launcher, type a few letters, then use the arrow keys and **Enter**: ← and → move through the apps while you type; with Shift, ⌥ or ⌘ they move in the search instead.

### Open one app from the menu bar

Just want one app? Open Ferret from the menu bar and click **Open app** on your phone's row. Its apps show on a page of their own, with the search ready: type a few letters and press **Enter**, or click an app. It opens in a window of its own, with no desktop around it. Is the phone's desktop open already? Then the app opens there, and the desktop comes forward, out of the Dock if you minimized it. The page stays open, so you can open another one from there. Want the whole desktop after all? The window button at the top right of the page opens it. Ferret's own window has **Open app** on the phone's row and on its page too.

## 🖥️ The desktop

The first time, a card says where the phone's apps are: in the dock, and in the launcher, with its shortcut. It goes once you close it or open an app.

The windows, the dock and the launcher work as in [Fluffy Desktop](https://github.com/SoFluffyOS/fluffy_desktop/blob/main/docs/using.md): drag a title bar to move a window, drag it to an edge to snap it, double-click the title to maximize it, and click the active app in the dock to minimize it. Right-click the wallpaper, a title bar or a dock icon for more.

One button at the end of the dock holds the status: 🔔 with what's new, 🔊 the sound, and 🔋 the battery, its level showing when it runs low. Click it for the panel: one row with the battery (and Do Not Disturb, where the phone lets it change) and the sound's volume and where it plays, with ⚙ Settings at the top, then the phone's notifications when [Notifications](notifications.md) sends them to this computer: answer one there, dismiss it, or click it: it opens as tapping it on the phone does, and what it opens comes into a window. Clicking **USB debugging connected** opens the phone's Settings, for example. Several from one app stack behind the newest: **more from** under it shows them all. **Clear all** clears them on the phone too.

What's still going on on the phone, such as a download, a route or a timer, sits under **Ongoing** at the top, with its progress bar. It never pops up, and **Clear all** leaves it: it ends on the phone.

🎵 When the phone plays something, the top of the notifications shows it: the cover, the title, the artist and the app, with ⏮ ⏯ ⏭. Click the position line to jump, or use the arrow keys on it. Want them on the wallpaper? Right-click it and pick **Widgets › Media controls**.

🧩 **Widgets** in the wallpaper's menu has more: a **Clock**, this month's **Calendar** and the phone's **Battery**. They sit on the same grid as your icons. Drag one and it snaps into place; drag any edge or corner to make it bigger or smaller, and it shows more: the month instead of today, the cover and a position bar for the music. Your icons and other widgets step out of the way as you go. Right-click one and pick **Remove widget** to take it off. The player's own notification doesn't show twice. It needs [Media](media.md) on the phone, with **Share my media** on.

Its shortcuts work while an app has the keyboard too: on Windows and Linux, **Ctrl + Shift + L** opens the launcher, **Ctrl + Shift + Y** and **Ctrl + Shift + E** switch windows, and **Ctrl + Shift + O** opens notifications. On a Mac, **⌥ Space** opens the launcher, **⌥ Tab** switches windows and **⌃ ⌥ N** opens notifications. Other keys go to the app. **Shortcuts** in the desktop's Settings lists them all, in sections, and changes them. On a Mac they're in the menu bar too, under **Desktop**, while the desktop has the keyboard.

## 🖼️ Apps on the wallpaper

Right-click an app in the launcher or the dock and choose **Add to desktop**: its icon sits on the wallpaper, under your windows. Double-click it to open the app, drag it where you want it, or right-click it to take it off. Each phone keeps its own icons, and its own dock apps. **Show desktop icons** in the desktop's Settings hides them.

## 🔀 Switch windows and desktops

- **Switch windows** as with Alt + Tab: hold the keys and press again to step through this desktop's windows, minimized ones too. Nothing moves until you let go; then the window you chose comes to the front. **Esc** changes nothing, the arrows and **Enter** work too, and **Delete** closes the window you're on.
- **Task view** (**Ctrl + Shift + D**, or two fingers swiped up on the wallpaper) shows every window of this desktop as a card over your blurred wallpaper, with your desktops in a row above, each a small picture of its windows. The arrows pick a card and **Enter** brings its window back, or click it. **Delete** closes it. Drag a card onto a desktop to move it there, or click a desktop to go to it. **＋** adds one.
- **Go between desktops**: two fingers swiped left or right across the wallpaper, or **Ctrl + Shift + [ / ]**. **Alt + 1** to **9** go straight to a desktop (**⌃⌥ 1** to **9** on a Mac). Its name shows for a moment: turn that off with **Name the desktop when switching** in the desktop's Settings.
- **Close a maximized window** by flinging the pointer into the top-right corner and clicking, as on Windows.

Close the desktop and open it again, and the apps you had open come back in their windows, where they were. A minimized one stays minimized. Ferret keeps this, in its settings, for the last ten phones you used it with.

A window you minimize, one another window covers all of, such as a maximized one, or the whole desktop when you minimize its window, **stops showing its app's picture**: your computer decodes nothing for it. It picks up again, from a fresh picture, when you look at it.

## 🪟 Use it like a desktop app

- **Resize the window** and the app follows. It isn't stretched: the phone makes room for it at that size.
- **Mouse**: click, scroll, hover. On a trackpad, pinch to zoom a map or photo. A right-click is a right-click, so long-press menus open. Your mouse's back button is **Back**, and so is the arrow at the start of the window's title bar.
- 🔊 **Sound**: what the phone plays comes out of your computer while anything of it shows here, the desktop or an app's own window, and the phone goes quiet, as with [Show screen](mirroring-with-a-cable.md). It plays once, with Show screen open too. Close the last one, pull the cable, or let your computer sleep, and the music pauses: the phone does it itself, so it never bursts out of its speaker. Choose to play the sound on the phone and it carries on there. It needs Android 11 or later (on Android 11, unlock the phone when the desktop opens). To keep it on the phone, pick **On** your phone in Show screen's **••• → Sound**.
- **Keyboard**: type as usual. **Esc** is **Back**, as the arrow in the title bar is. `⌘V` pastes your computer's clipboard. What the app copies lands on your computer.
- **Your input method works**: Vietnamese Telex, Pinyin, Japanese, accents and dictation compose on your computer as in any app, and the finished word lands in the phone's app. The input method's choices open where you last clicked in the app, next to its text field.
- **Drop files on the window**: an app (`.apk`) installs on the phone, and any other file goes to its **Downloads**, with progress and one plain line if it fails. `⇧⌘O` picks files instead. The file lands in Downloads, not inside the app: open it from there.
- **Screenshot**: the camera in the window's title bar, or `⇧⌘S` (Ctrl + Shift + S on Windows and Linux), saves just that app to **Downloads › Ferret**, named after the phone and the app.
- **Open in its own window**: **••• → Open in its own window** in the window's title bar takes the app off the desktop into a window of its own on your computer, beside your other apps, where **Keep on top** works (not on Linux with Wayland, which doesn't let a window do that). **••• → Move to Desktop** there puts it back on the desktop while the desktop is open. The app carries on as it was, without starting again.
- **Close the window** and the app **closes on the phone too**, as if you'd swiped it away from its recent apps. Desktop asks first: tick **Don't ask again**, or turn off **Settings → Phone apps → Ask before closing an app**, to close without the question.
- Want to go on with it on the phone instead? **••• → Move to Pixel 9** puts it **in front** on the phone's screen, as if you'd tapped its icon, still open. If the phone won't bring it forward, Desktop says so: open it from the phone's recent apps.
- 🌙 **Phone screen off**, the moon in the title bar: the phone's own screen goes dark while its apps go on here. It's one screen, so it goes for every window of that phone, and comes back on when the last one closes.
- **Close the desktop** and every app goes back to the phone, still open: next time, the desktop opens them where they were.

## 📏 Size

The window gives the app its room. **100 %** makes one point on your screen one point in the app, the size things have on a tablet. Pick **125 %** or **150 %** in **Settings → Phone apps → App size** if the text is too small for you. It applies to the next window you open.

## ⚙️ Settings

**⚙** at the top of the notifications opens the desktop's Settings, as does **Settings** in the menu of a right-click on the desktop, or its shortcut. Without the phone's notifications, ⚙ sits in the dock instead. Choose the theme (**Automatic**, the first time, is light or dark as Ferret is), the wallpaper (**Tracks**, faint paw prints crossing the screen past the ferret, to start with; **Paws**, **Relay**, **Black (OLED)**, true black for an OLED screen, or a picture of your own, which **Remove picture** deletes again), the dock (its place, size and when it hides), how windows look and snap, and the shortcuts. A computer with a touch screen? Turn on **Touch mode** for finger-sized title bars, window buttons and dock; it's off until you turn it on. **Phone apps** has the size of the phone's apps, and whether closing an app's window asks first. Ferret keeps your choices for the desktop of every phone, and two phones' desktops open at once change together; the apps in each phone's dock are that phone's favourites.

## 🔌 What you need

- An Android phone with **Android 10** or later.
- A way in through adb, as for [Show a phone with a cable](mirroring-with-a-cable.md): a USB cable with **USB debugging**, or **Wireless debugging** on the same Wi-Fi (Android 11 and later). Neither yet? **Desktop** says so and **How** walks you through it.
- On Windows and Linux, an H.264 decoder, as for [Show screen](mirroring-with-a-cable.md): Windows has one unless it's an N edition without the Media Feature Pack, and on Linux it comes with GStreamer's `gst-libav`. Desktop says what's missing.
- For a paired phone, a Ferret on it recent enough to say which phone it is. Desktop never guesses by name: another phone of the same model on your desk must not get your apps.
- Ferret on the phone, paired, gives the launcher the apps' **icons**. Without it (an older Ferret, or a phone that isn't paired) you get their names, from adb, on a letter tile.

## 🩺 When it doesn't work

| Ferret says | What to do |
|---|---|
| This computer can't play the video yet | Install the decoder it names, then click **Try again** |
| Connect Pixel 9 | Connect the phone with a cable or Wireless debugging, and allow debugging. Click **How** for the steps. Already connected? Update Ferret on the phone, so it can say which phone it is |
| Couldn't look at Pixel 9's apps | Ferret lost adb on the way. Click **Try again**; if it keeps happening, unplug the phone and plug it in again |
| Desktop needs Android 10 or later | The phone can't make a display for an app. Use [Show screen](mirroring-with-a-cable.md) instead |
| Pixel 9 can't send more apps at once | The phone's video encoder is full. The app's window says so: close one of the phone's other windows, then click **Retry** or **Try again** in it |
| Gmail stayed on Pixel 9 | Some apps only open on the phone's own screen: use Show screen for those. An app in split screen stays too: leave split screen and try again |
| Pixel 9 couldn't send Gmail | Click **Try again** in its window. If it keeps happening, restart the phone |
| Pixel 9 isn't connected anymore | The cable was pulled, or Wireless debugging went off. Connect it again, then click **Try again** in the app's window: it opens there again. If it had opened, it's back on the phone until then |
| No apps found | Unlock the phone and click **Try again** |

A window stays **black**? That app protects its screen (banking apps, DRM video), as with any screen capture.

## 🧭 Limits

| Computer | Works |
|---|---|
| macOS | Yes, the desktop in a window of its own |
| Windows, Linux | Yes, the desktop in a window of its own, full screen |
| Android, iPhone | No |

- **How many apps at once** depends on the phone: most can send 2 to 4. Ferret tells you when it's full.
- **Sound** comes to your computer on Android 11 or later. On older phones it stays on the phone.
- The app's own **on-screen keyboard** doesn't show in the window. Your computer's keyboard types instead.
- Not in the desktop yet: **Keep on top**, which an app has once it opens in a window of its own.

## 🔐 Privacy

The pictures go from the phone to your computer over adb: the cable, or your own Wi-Fi with Wireless debugging.

The list of apps, names and icons, goes from Ferret on your phone to a paired computer over Ferret's own encrypted connection. Ferret on your computer asks for it when you open **Desktop**. Any computer paired with the phone can ask for it while **Let my computers ask to see this screen** is on, in the phone's **Screen** settings; turn that off and the phone answers with no apps. Ferret on the phone reads only the apps that have an icon in your launcher, never every package. Nothing is sent anywhere else.

## 🙏 Thanks

This works thanks to [scrcpy](https://github.com/Genymobile/scrcpy) by Genymobile, under the Apache License 2.0. Its server makes the display on the phone.
