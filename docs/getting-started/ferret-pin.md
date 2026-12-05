---
order: 8
---
# Lock Ferret with a PIN

You step away from your desk. Your computer is unlocked. A coworker sits down, opens Ferret, and there are your texts, your photos, your clipboard, and a button to reply as you.

A **Ferret PIN** stops that. It's a PIN just for Ferret, separate from your Windows sign-in or your Mac password.

> TL;DR
> 1. Open **Settings → This device** and turn on **Lock Ferret with a PIN**.
> 2. Pick 4 to 6 digits, and type them again.
> 3. Ferret now asks for it when it starts, when your computer locks, and whenever you pick **Lock now**.

## 🔑 When Ferret locks

- **When it starts.** Every time, as long as a PIN is set.
- **When your computer locks**, sleeps, or someone else's account comes in front.
- That covers **Lock this computer when my phone leaves** too: the computer locks, so Ferret does.
- **After it's hidden for a while**, if you want. Pick 1, 5 or 15 minutes under **Lock after Ferret is hidden for**. On a computer, hidden means the window and the popover are closed. On a phone, it means Ferret is in the background. Phones start at 5 minutes, computers at **Never**.
- **By hand.** **Lock now** sits in the menu bar or tray menu, and in the ••• menu.

## 🔒 What the PIN protects

While Ferret is locked, every view shows the same lock screen: the popover, the window and the app on your phone. No device names, nothing that arrived.

- **Notifications** all say **Something new · Unlock Ferret to see it**. No names, no previews, no Reply button. The ones already showing go away when Ferret locks.
- **The menu bar or tray menu** has only **Unlock Ferret** and **Quit**. Its tooltip says just "Ferret".
- **Drops** on the menu bar icon, the window or the shelf are refused. ⌃⌥V only shows the lock screen.
- **Send with Ferret**, the share sheet and Finder or Explorer hand-offs wait. They go out once you unlock.
- **Requests from your own devices**, like your phone asking to control this computer, never show a question someone else could answer. They wait behind the lock screen and expire if you don't come back in time.
- **The browser extension** sees no devices and no suggestions, and can't send a tab.

Easy, right? And nothing stops in the background. Your devices stay connected, clipboard and files keep syncing, transfers finish. What arrives waits for you behind the lock.

## ⌨️ ferret-cli while locked

Every command answers with:

```
Ferret is locked. Unlock it to use ferret-cli.
```

and exits with code **77**, so a script can tell. `watch` prints one `{"ok":false,"error":"locked"}` line and stops, also when Ferret locks while it's watching.

Your [hooks](../features/scripting.md) still run, so your automations keep going. They get no private names while Ferret is locked: no notification titles, no callers, no file names. Same as a device whose previews are off.

## 🔢 Wrong PINs

Five wrong tries in a row, and Ferret makes you wait 30 seconds. Each wrong try after that doubles the wait, up to 15 minutes. Quitting Ferret doesn't reset it.

Ferret never stores your PIN itself. It keeps a salted PBKDF2-HMAC-SHA256 hash, 200,000 rounds, in the same secret store as its keys.

## ⚙️ Change it or turn it off

**Settings → This device → Change PIN** asks for the current one first. Turning off **Lock Ferret with a PIN** asks for it too.

One thing to know: the PIN locks Ferret, not your computer. Someone with your unlocked account can still open the files Ferret saved, like any other app's. Lock your screen when you walk away. That is the only way to keep everything yours.

## Happy Coding 🦊
