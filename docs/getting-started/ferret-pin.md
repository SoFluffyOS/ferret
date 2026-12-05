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
- **After it's hidden for a while**, if you want. Pick 1, 5 or 15 minutes under **Lock after Ferret is hidden for**. On a computer, hidden means the window, the popover and any phone screen window are closed. On a phone, it means Ferret is in the background. Phones start at 5 minutes, computers at **Never**.
- **By hand.** **Lock now** sits in the menu bar or tray menu, and in the ••• menu.

## 🔒 What the PIN protects

While Ferret is locked, every view shows the same lock screen: the popover, the window and the app on your phone. No device names, nothing that arrived.

- **Notifications** all say **Something new · Unlock Ferret to see it**. No names, no previews, no Reply button. The ones already showing go away when Ferret locks.
- **The menu bar or tray menu** has only **Unlock Ferret** and **Quit**. Its tooltip says just "Ferret".
- **The Mac's menu bar** at the top of the screen has only **Unlock Ferret**, Hide, Quit and the Window menu, and the window's title says just "Ferret".
- **Drops** on the menu bar icon, the window or the shelf are refused. ⌃⌥V only shows the lock screen.
- **Send with Ferret**, the share sheet and Finder or Explorer hand-offs wait. Once you unlock, Ferret asks whether to send them. While it's locked, the share sheet lists no devices.
- **Copied text from your phone** waits too. The newest clip goes on the clipboard once you unlock.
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

Ferret never stores your PIN itself. It keeps a salted PBKDF2-HMAC-SHA256 hash, 200,000 rounds: in the keychain on a Mac, in the phone's keystore, and in Ferret's secrets file on Windows and Linux. The wrong tries are kept with it.

## 👆 Unlock with Touch ID, Face ID, Windows Hello or your fingerprint

Typing a PIN ten times a day gets old. Turn on **Unlock with Touch ID** under **Lock Ferret with a PIN** (it says Face ID, Windows Hello or fingerprint where that's what your device has). Ferret asks for your PIN, then shows the system prompt once to be sure.

From then on the lock screen shows the prompt by itself, and **Use Touch ID** tries again. The PIN field is always there.

- It's OFF until you turn it on.
- After Ferret starts, it asks for the PIN once before Touch ID works again. Same after you change the PIN or start over.
- A failed or cancelled prompt never counts as a wrong PIN. Cancel just leaves you at the PIN field.
- On a Mac, an iPhone and Android, only your finger or face counts, never the device password.
- Windows Hello can't tell Ferret whether a face or a finger is set up, so the switch says it plainly: your Windows Hello PIN works too.
- Linux has no system prompt, so the switch isn't there.

## 🆘 Forgot your PIN?

Tap **Forgot PIN?** under **Unlock**. Your phone is the key.

1. Tap **Approve on Pixel 9**. Every connected phone and tablet gets a button. Computers never do: one could sit at the same desk.
2. Your phone asks **Reset the Ferret PIN on Work PC?**, with the computer's name in big letters. Tap **Approve**, then unlock your phone: with its own Ferret PIN (or Touch ID, if that's on), or with its screen lock when it has no Ferret PIN.
3. Ferret opens, with every device and all your history still there, and asks for a new PIN. Skip it and the lock stays off.

That's it. Your phone shows **Ferret on Work PC unlocked**, so you know.

A coworker at your desk doesn't have your phone, so they can't do this. And a few things keep it honest:

- The question goes over the same encrypted connection as everything else, only to devices you paired.
- Each question carries a fresh random code. An answer counts only for that code, from that device, within 2 minutes.
- One question at a time. After a **Decline**, a cancel or no answer, asking again waits 1, then 2, 5 and 15 minutes.
- Your phone ignores a computer that asks more than 3 times in 10 minutes, and tells you quietly.
- A phone whose own Ferret is locked keeps the question behind its lock screen.
- A phone with no Ferret PIN and no screen lock can't approve. It says so.
- **Turn everything off** for a device covers this too: it can't ask or approve.

No phone around? **Forget all devices and start over** is still there, under the buttons:

- every paired device is unpaired, and told so;
- texts, notifications, clipboard history, Activity and the shelf are cleared on this computer;
- the PIN goes away and Ferret opens.

This computer keeps its name and settings. Pair your devices again and you're good to go!

Deleting Ferret's files to get rid of the PIN doesn't work either. Ferret remembers that the lock is on, and a missing or broken PIN keeps it locked until your phone approves or you start over.

## ⚙️ Change it or turn it off

**Settings → This device → Change PIN** asks for the current one first. Turning off **Lock Ferret with a PIN** asks for it too.

## ⚠️ What the PIN can't do

The PIN stops someone from casually opening Ferret at your desk. It does NOT stop someone determined who uses your unlocked account:

- They can open Ferret's data folder, like any other app's, and read the files it saved.
- They can copy the PIN's hash and guess it on their own computer. A 4 to 6 digit PIN has at most a million choices, so that takes hours, not years.

Lock your screen when you walk away. That is the only way to keep everything yours.

## Happy Coding 🦊
