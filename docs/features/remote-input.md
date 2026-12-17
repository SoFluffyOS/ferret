# Control

> **TL;DR**
>
> 1. On your phone, open your computer in Ferret.
> 2. Tap **Control**.
> 3. Click **Always allow** or **Allow once** on the computer. That's it.

You're on the couch. The laptop is across the room, playing a movie. You want to pause it, or click "Next episode".

With Ferret, your phone becomes the computer's touchpad and keyboard. Over your own Wi-Fi, nothing else.

<figure class="shot shot-narrow">
  <img src="/assets/landing/presentation-light.webp" alt="A phone as a touchpad and presentation remote for a computer" width="390" height="844" loading="lazy">
  <img src="/assets/landing/presentation-dark.webp" alt="A phone as a touchpad and presentation remote for a computer" width="390" height="844" loading="lazy">
</figure>

## 🖱️ The touchpad

- **One finger** moves the pointer. A quick flick goes further.
- **Tap** to click. Tap twice for a double click.
- **Hold** to right-click. A **two-finger tap** works too.
- **Two fingers** scroll. Flick them and the page on the computer glides on for a moment, like on a laptop.
- **Tap, then slide** to drag. Or hold **Left click** under the pad and move with another finger.

The page itself never scrolls or bounces under your fingers, and the iPhone's swipe back is off while you're in control. **Stop control** or Back leaves.

## ⌨️ The keyboard

Tap **Keyboard** and type: the text appears on the computer, in any language. Backspace and Enter work as you'd expect.

Done typing? Tap **Hide keyboard**, or just touch the pad. While the keyboard is up, the pad shrinks to stay above it.

Under it: Esc, Tab, the arrows, Backspace and Enter. Then **Ctrl**, **Alt**, **Shift** and **Cmd** (Win or Super on Windows and Linux). Tap one, then a letter: that's a shortcut, such as Cmd then C to copy.

Next to them sit the media keys: previous, play or pause, next, and the volume. A row that doesn't fit slides sideways.

## 🎤 Present from your phone

Giving a talk and the clicker is at home? On your phone, open the computer and tap **Present on MacBook Air** (under **More**).

- 👉 A huge **Next**, plus **Previous**. They press Page Down and Page Up, like a clicker, so they work in PowerPoint, Keynote, Google Slides and PDFs in full screen.
- ⬛ **Black screen** blacks the slides out (the `B` key), and **Show slides** brings them back.
- ⏱️ A timer starts with the first slide. Tap the time to start over.

It asks for control like the touchpad does, and lets go when you close the page.

## 🔒 Lock this computer

Walked away from your desk and forgot to lock it? On your phone, open the computer and tap **Lock MacBook Air** (under **More**).

The first time, the computer asks: **Let Pixel 7 lock this Mac?** Pick **Always allow** and next time it locks right away, with no question. A phone you always allow to control the computer may lock it too. Change your mind in the computer's **What Pixel 7 can use → Lock this Mac without asking**. Once allowed, it locks at most once every 10 seconds. Turned off **Lock this Mac with one tap** for that phone? Then this Lock stops too. A phone you haven't allowed yet can ask at most once every 30 seconds.

**Lock** under **Power and sound**, in Shortcuts, Control Center and the iPhone widget is a [Computer action](computer-actions.md): it never asks, at most once every 10 seconds. Don't want a device to use it? Turn off **What Pixel 7 can use → Lock this Mac with one tap**.

- 🍎 macOS: the same lock as **Apple menu → Lock Screen**. No Accessibility access needed.
- 🪟 Windows: the same as Windows+L.
- 🐧 Linux: `loginctl lock-session`, which GNOME, KDE Plasma and most desktops follow. Falls back to `xdg-screensaver lock`.

Only locking, never unlocking. Sleep, restart, shut down and your own commands are [Computer actions](computer-actions.md). Want it to lock by itself when you walk off with your phone? See **Lock when your phone leaves** in [Computer actions](computer-actions.md).

## 💻 One keyboard and mouse for your computers

> 🧪 **Beta.** It works in my tests, but it hasn't met enough real devices yet. Something off? [Open an issue](https://github.com/SoFluffyOS/ferret/issues).

A Mac on the desk, a PC next to it. Two keyboards, two mice, and you always grab the wrong one.

On the Mac, turn on **Use this Mac's keyboard and mouse on my other computers** in **Settings → Control**. Then:

- **⌃⌥→** sends the Mac's keyboard and mouse to the next connected computer. Press it again for the one after. After the last one, they come home.
- **⌃⌥⎋** brings them back to the Mac. ALWAYS, whatever happens on the other computer.

Not sure which one is next? The setting says it: **On. ⌃⌥→ goes to Desk PC → iMac.**

That's it. Type on the PC with your Mac keyboard: **⌘C** is Ctrl+C there, so copy and paste feel the same. Switch back and every key you held is let go, so nothing stays stuck down.

- 🔐 The other computer asks the first time: **Let MacBook Air use this PC with its keyboard and mouse?** Pick **Always allow** and the next switch is instant. While it's allowed, that computer says **MacBook Air is controlling this PC**, with **Stop**.
- 🖱️ That first question shows up on the PC, so answer it with the PC's own mouse. Or skip it: on the PC, open **MacBook Air** in Ferret and turn on **Control this PC without asking**. Do it once and the PC's mouse can go in a drawer.
- 🔌 Lose the connection and the keyboard and mouse are back on the Mac right away. Same when someone presses **Stop** on the other computer.
- 🙈 While they're away, the Mac's pointer freezes and nothing you type lands on the Mac.
- 🍎 The Mac needs **Input Monitoring** and **Accessibility** for this. Ferret asks the first time you turn it on or press ⌃⌥→. Still asking after you allowed both? Quit and reopen Ferret.
- 🔑 A password field on the Mac turns on macOS secure input, which hides your typing from Ferret. Ferret won't switch while one is active, and brings everything home if one turns on, with a notice that says why.
- 🔑 No password field in sight? Another app holds it. Password managers do that a lot. Ferret names the app, like **Bitwarden is holding your keys**: quit it or close its password field, and press ⌃⌥→ again.
- 🪟 On a PC, the sign-in screen and **Yes/No** admin prompts ignore it. That's a Windows rule. Use the PC's own keyboard for those.
- ♿ VoiceOver uses ⌃⌥ too. While this is on, ⌃⌥→ and ⌃⌥⎋ belong to Ferret.

### 🪟 🐧 From a PC or a Linux computer

It works the other way round too. On the PC or the Linux computer, turn on **Use this PC's keyboard and mouse on my other computers** (or this computer's) in **Settings → Control**. Then:

- **Ctrl+Alt+→** sends the PC's keyboard and mouse to the next connected computer.
- **Ctrl+Alt+Esc** brings them back. ALWAYS.

On a Mac, **Ctrl+C** is **⌘C**, and the Windows or Super key is ⌃. To another PC or Linux computer, Ctrl stays Ctrl. Already swapped Ctrl and ⌘ in macOS settings? Turn off **Ctrl is ⌘ on a Mac** (on a Mac: **⌘ is Ctrl on a PC or Linux computer**) in **Settings → Control**, or they'd swap twice.

- ⌨️ A Ctrl made by PowerToys, AutoHotkey or Logi Options+ goes over like your own: Ferret lets through only what it typed itself.

- ✅ Windows asks for no permission. Nothing to allow.
- 🙈 While they're away, the PC's pointer stays put and hides, and nothing you type lands on the PC.
- 🔊 Volume and media keys, and Caps Lock, stay on the PC.
- 🔒 Lock the PC, or press Ctrl+Alt+Del, while they're away and they come home.
- 🔐 The sign-in screen, **Yes/No** admin prompts and apps running as administrator don't see Ferret's keyboard hold. That's a Windows rule too. Your keys go to them, on the PC.

On Linux:

- 🔑 Ferret reads the keyboard and mouse from `/dev/input`, on X11 and every Wayland desktop alike. That takes the `input` group, once:

  ```bash
  sudo usermod -aG input $USER
  ```

  Then sign out and back in. Settings says so if it's missing.
- ⌨️ What you type goes over in your keyboard layout, AltGr and accents included. Ferret asks GNOME, KDE or X11 which layout you use. With several, it takes the one in use on GNOME, the first one elsewhere.
- 🖐️ A touchpad moves, clicks with a tap or a press, right-clicks with two fingers, and scrolls with two.
- 🔊 While they're away, the whole keyboard goes over, volume keys too.
- 🪟 GNOME also uses Ctrl+Alt+→ to change workspace, so the first press does both. Don't want that? `gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-right "['<Super>Page_Down']"`.

Every computer can send and receive now. Pushing the pointer off the edge of the screen comes next ([#49](https://github.com/SoFluffyOS/ferret/issues/49)).

## 🔐 You stay in charge

Nobody takes over your computer without you knowing.

- **The first time** a phone asks, the computer asks you: "Let Pixel control this computer?" with **Always allow**, **Allow once** and **Don't allow**. It shows up as a notice, on top of Ferret, and on the home card.
- **While it happens**, a notice says "Pixel is controlling this Mac" with **Stop control**, and so does the top line of **Activity**, with **Stop**. Either cuts the phone off right away and lets go of any held key.
- **Afterwards**, **Activity** keeps a line such as "Pixel controlled this Mac · For 4 min" until you dismiss it with **✕**. The last 20 are in **Settings → Control**, under **History**.
- Changed your mind about Always allow? On the computer, open the phone in Ferret and turn off **Control this Mac without asking**. The same switch turns it on without waiting for the phone to ask.
- Don't want it at all? Turn off **Let my devices control this computer** in **Settings → Control**.

Control also ends on its own after 10 minutes without any input, or when the phone leaves the touchpad page.

Only devices you paired can even ask.

## 🍎 On a Mac: Accessibility access

macOS asks before any app may move the pointer or type. Ferret asks the first time it needs it:

1. Click **Allow access** in **Settings → Control** (or **Open Settings** on the card).
2. Turn on **Ferret** in **Privacy & Security → Accessibility**.
3. Come back to Ferret. It checks again on its own.

If a phone asks before that, the Mac tells you why it couldn't, and the phone says "Mac needs Accessibility access first".

## 🐧 On Linux

Ferret picks the best way it finds:

1. **uinput**: a virtual mouse and keyboard. Works on X11 and Wayland. Needs write access to `/dev/uinput` (for example a udev rule giving your user's group access).
2. **ydotool** on Wayland (1.0 or later, with the `ydotoold` service running).
3. **xdotool** on X11.

None of them? **Settings → Control** says what to install, with **Check again**.

With uinput, text types through a US keyboard layout. Ferret hands anything else, such as accents, to xdotool or ydotool when one is installed.

## 🧭 Limits per platform

| Computer | Works | Needs |
|---|---|---|
| macOS | Yes. Also sends its own keyboard and mouse | Accessibility access. Input Monitoring to send |
| Windows | Yes | Nothing. Apps running as administrator ignore it, a Windows rule |
| Linux | Yes | uinput access, ydotool or xdotool |

| Phone | Touchpad |
|---|---|
| Android | Yes |
| iPhone and iPad | Yes, while Ferret is open |

### Controlling a phone from the computer

Not yet. Android only lets an app tap and type for you through an Accessibility service (a big warning, and Google Play rules) or through Shizuku or root. iOS doesn't allow it at all.

The plan for Android: the same messages, the phone as the controlled side, behind an Accessibility service you turn on yourself, with the same consent, indicator and history. Shizuku would make it work without that service.
