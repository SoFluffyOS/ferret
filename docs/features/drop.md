---
order: 2
---
# Drop

> **TL;DR**
>
> 1. Pair your devices.
> 2. Drop files or folders on Ferret, or pick **Send files…** on a device.
> 3. They land in **Downloads/Ferret** on the other side. That's it.

You need a photo from your phone on your laptop, or a PDF from your laptop on your phone. Cables, chat apps and emailing yourself all work, and all are slow.

With Ferret, files and text go straight from one of your devices to another, over your own network. Nothing is uploaded anywhere.

<figure class="shot shot-narrow">
  <img src="/assets/landing/popover-home-light.webp" alt="The Ferret popover on a Mac: your devices with Send files, and the shelf at the bottom" width="380" height="560" loading="lazy">
  <img src="/assets/landing/popover-home-dark.webp" alt="The Ferret popover on a Mac: your devices with Send files, and the shelf at the bottom" width="380" height="560" loading="lazy">
</figure>

## 📦 Send files

- **In the window:** drag files onto a device in the list on the left. The device under the pointer lights up and says **Send to Pixel 9**. Hold still for a moment and it opens, so you can see where they go. Or drop on the page itself: it goes to the device you have open, or to all your connected devices on **Activity** and **Settings**. The page stays where it was.
- **On a phone or in the Mac popover:** drag files over Ferret and it turns into one big tile per device. Drop on the one you want, or on **All my devices**, and the page is back. Or open a device and pick **Send files…**.
- **On Windows and Linux:** drop on the big window. The small one by the tray closes as you start dragging in another app, and the tray icon takes no drops.
- **On a Mac:** drag files onto the menubar icon and hold for a moment. The popover springs open on the same tiles. Drop right on the icon instead and they go to your one connected device, or to the device you dropped files on last while it is connected, after 3 seconds you can **Undo**. The icon's ring fills while they go. Otherwise Ferret shows the tiles so you pick. You can make the icon keep drops on the [shelf](shelf.md) or always ask instead.
- **On Android:** share from any app and tap your device in the share sheet's top row. It goes straight there. Or pick **Send with Ferret** and choose. Photos, PDFs, links, anything. A 1 GB video starts sending right away: Ferret reads it straight from the app you shared it from, with no copy first and no extra space needed.
- **From the file manager:** right-click a file and pick **Share → Ferret** in Finder, **Send to** on Windows or **Open With** on Linux. See [Send from the file manager](share-menu.md).
- **Offline devices** stay on screen, faded, and don't take the drop. In the window, an offline device says **Offline** while you drag over it.

After the drop, a small card shows the progress, then **Sent to Pixel 9**. It sits in the window's corner, or above the shelf in the popover, and you keep using the page while the files go.

- **Hide** puts the card away. The files keep going, and on a Mac the menubar icon's ring still fills.
- **Cancel** really stops it, on every device the files were going to.

If something went wrong, the card says how far it got, at which file it stopped and why: **120 of 340 files · IMG_1120.jpg: The file changed or moved while it was being sent.** Press **Resume** to go on from there. When nothing arrived that it can go on from, the button says **Try again** and it starts over. Hidden? Then it comes back to tell you. If everything arrived, it stays out of your way.

Each transfer sits at the top of **Activity** while it runs, with how far it is and the time left: **26 MB of 42 MB · 1 min left**. You can **Cancel** at any time.

## 📥 Receive files

Files from your paired devices are accepted on their own. No prompt to click.

When a transfer finishes, you get one quiet notice, such as **IMG_2041.jpg from Pixel 9**, with **Open** and **Show in Finder** (**Show in folder** on Windows, Linux and Android). Its line in **Activity** has the same buttons.

On a computer, that line IS the file: drag it to your file manager, your desktop or any app (mail, a chat, an editor) and a copy lands there. On a Mac, select it with the arrow keys and press Space for Quick Look.

Files from a phone that isn't paired (LocalSend or Quick Share) wait under **Needs you** at the top of the home screen: **Ana's Pixel wants to send** · **2 files · 6 MB**, with **Decline** and **Accept**. Tap the line to see everything about the offer first.

Every file is checked with a SHA-256 hash before it is saved. A transfer only says **Saved ✓** once the check passed. If the file arrived damaged, Ferret deletes it and says so, and sends it again when you press **Resume** (or **Try again** for a single file).

On Android, files are written straight into **Download/Ferret** while they arrive, hidden until that check passes. No copy at the end, so a 2 GB video is there the moment its last byte is, and it needs 2 GB of room, not 4.

Ferret never overwrites a file. If `photo.jpg` already exists, the new one becomes `photo (1).jpg`.

### 💾 Not enough space?

Before a single byte moves, Ferret checks the free space where the files land. If they don't fit, it says no right away, instead of filling your disk halfway and failing.

- **Here:** **Not enough space for clip.mov: needs 2 GB, 1.2 GB free**, with **Open Settings** on Android and **Show in Finder** (**Show in folder** elsewhere) on a computer.
- **On the sending side:** **Pixel 7 is out of space: needs 2 GB, 1.2 GB free**. Make room, press **Try again**, and it goes.

On a Mac, the space macOS can free on its own (caches, purgeable files) counts too, so a nearly full disk doesn't say no too early.

## 📁 Send folders

Drop a whole folder, the same way you drop files. Everything inside goes along, subfolders included.

- **In the window or the popover:** drag the folder onto a device.
- **Pick one:** open a device's **Files** and click **Choose a folder…**, or use **Send a folder** on the device's page. On macOS, Windows and Linux.
- **From Finder or Files:** **Share → Ferret** works on folders too.
- **From the terminal:** `ferret-cli send ~/Pictures/Holiday`.

While it goes, the line counts files as well as bytes: **Photos · 120 of 340 files · 1.2 GB of 3.4 GB**. A dropped connection pauses it at the file it was on, and it goes on from there.

On the other side, the folder lands in the receive folder with its tree as it was: `Downloads/Ferret/Photos/2024/…`. Modified dates are kept on computers.

Ferret NEVER merges into a folder you already have. If `Photos` is there, the new one becomes `Photos (2)`. **Open** opens the folder, **Show in Finder** (**Show in folder** elsewhere) shows it.

A few things stay behind on purpose:

- **Links and special files** don't travel. A link can point anywhere, even outside the folder. The line says how many were left out.
- **System litter** such as `.DS_Store` and `Thumbs.db` is skipped.
- **Names the other side can't use** are cleaned up: no `..`, no paths from the root, no names Windows refuses, nothing too long. A folder that tries to climb out of the receive folder is refused whole.

Sending to a device with an older Ferret? It says **Pixel 7's Ferret is too old for folders. Update it, or send the files.** **Send the files** sends everything inside, without the folders. Nothing gets flattened behind your back.

LocalSend and Quick Share carry folders too: a folder you send to LocalSend arrives as a folder, and a folder a phone shares with Quick Share lands as one here.

## 💬 Send text

Share text to **Send with Ferret** on Android and it arrives as a notice on your other device, with a **Copy** button. A link asks first: send it as text, or **Open on MacBook** to open it there, like [Handoff](handoff.md).

On a computer, drag text onto a device in Ferret's window: it lands on that device's clipboard. Drag a link and it opens there. On a Mac, the popover takes both too. See [Clipboard](clipboard.md) and [Handoff](handoff.md).

## 🔁 Dropped connection? It continues

Wi-Fi drops, a laptop goes to sleep, a phone walks out of range. Ferret keeps what already arrived. When the device is back, the transfer continues where it stopped, without starting over.

While it waits, its line in **Activity** stays at the top and says so: **Paused at 620 MB of 1.8 GB. It goes on when Pixel 7 is back.** Nothing to press. **Cancel** stops it for good, **Resume** knocks right away.

Sent something while the other device was away? Same thing: it waits, then goes as soon as the device is back.

Something else went wrong halfway, such as a full disk or a file that changed while it was sent? **Resume** goes on at that file, in the same folder on the other side. What already arrived isn't sent twice, and a file you edited meanwhile arrives as it is now.

Several stopped at once? In the window, the device's **Files** section has **Try all again**. One click, and they go in the order you sent them.

A transfer that crawls says why: **Weak connection · 620 MB of 1.8 GB · 12 min left**. Move closer to the Wi-Fi.

LocalSend and Quick Share can't pick up where they stopped, so those start over.

If something fails for another reason, its line in **Activity** says why in plain words, with **Resume** or **Try again**.

### 🔌 It survives a restart

Quit Ferret, restart the computer, or have the app crash halfway: the transfer is still in **Activity** on both devices when Ferret is back, and goes on at the byte where it stopped.

- **A half-written file is checked like any other.** If a crash damaged it, the transfer stops there, and **Resume** sends that one file again, not the folder.
- **It waits for 7 days** after the last thing that happened to it. Then Ferret lets it go and deletes the half-written file, so failed transfers don't fill your disk. Files that arrived whole are yours and stay.
- **Clear** only takes it off the list. **Cancel** stops it for good and deletes the half-written file right away.
- **Both devices have to remember it.** If the receiving one lost its notes, everything is sent again into a new folder. If the sending one did, send it again.
- **Files shared from another app** on a phone may no longer be readable after the phone restarted. The line then says which file it stopped at. The same goes for something shared from or dragged out of another app that had to be copied first: Ferret keeps such a copy for 8 days.

Text is never written down, and neither are transfers with devices that aren't paired. See [what Ferret keeps](../privacy.md#-how-long-ferret-keeps-things).

## ⚙️ Settings

In **Settings → Files**:

- **Receive folder**: where files land. `~/Downloads/Ferret` on computers. On Android, a folder inside **Download**, `Ferret` by default.
- **Accept from my devices**: on by default. Turn it off to approve each transfer with **Accept** or **Decline**.

The row itself says where files go, such as **To Downloads › Ferret**.

LocalSend and Quick Share have their own switches in **Settings → Other apps**. See [LocalSend](../interop/localsend.md) and [Quick Share](../interop/quick-share.md).

Each device's page lists **Files** under **What works**: where files arrive, or how the last transfer with that device ended. A transfer that broke has a **Fix** button that picks it up again.

## 🧭 Limits per platform

| Platform | Send | Receive into | Notes |
|---|---|---|---|
| macOS | Drop on the window or menubar icon, **Share → Ferret** in Finder, or **Send files…** | `~/Downloads/Ferret`, or a folder you pick | **Show in Finder** |
| Windows | Drop on the window, or **Send files…** | `Downloads\Ferret`, or a folder you pick | **Show in folder** opens Explorer |
| Linux | Drop on the window, or **Send files…** | `~/Downloads/Ferret`, or a folder you pick | **Show in folder** uses your file manager |
| Android 10+ | **Send with Ferret** from any app, or **Send files…** | `Download/Ferret`, visible in the Files app | **Show in folder** opens Downloads |
| Android 7 to 9 | Same | Ferret's own folder in `Android/data` | No storage permission asked |
| iPhone and iPad | **Share → Ferret** from any app, or **Send files…** | Ferret's folder in the Files app (**Files › Ferret** in the app) | Receives while Ferret is open, from your devices and from LocalSend |

Folders: drag them anywhere, or **Choose a folder…** on macOS, Windows and Linux. On iPhone and iPad, share a folder from the Files app. Android can't pick a folder to send yet: send the files inside. Android receives folders with their tree, but without their modified dates.

File names and contents are never logged, and nothing leaves your network.

## Send to LocalSend

Ferret also talks to [LocalSend](../interop/localsend.md), so you can send files to friends' phones and computers that run it, iPhones included.

## Receive from any Android phone

No Ferret on that phone? Make your computer visible to [Quick Share](../interop/quick-share.md) for 10 minutes and send from the phone's share menu.

## Receive one file from a guest

A friend without Ferret wants to send you something? Under **Do more**, tap **Allow once** next to **Receive a file with Quick Share or LocalSend**. Your computer shows up in Quick Share and LocalSend for 10 minutes, and closes again once the first file arrives. See [A computer the family shares](../getting-started/shared-computer.md).

## Send once to a Ferret that isn't paired

Your friend has Ferret too, and you don't want to pair for three photos? Pairing is for your own devices. A guest sends once.

1. On their device, they tap **Allow once** under **Do more**. For 10 minutes, or until the first file arrives, their Ferret lets one guest in.
2. On yours, pick **Send files…**, or share a photo, a link or copied text to Ferret. Their device shows up in the list as **Ferret, not paired**. Pick it.
3. Your screen says **Check that Anna's laptop shows code 482 913.** Theirs shows the offer with the same six digits.
4. Same code? They tap **Accept**. Different code, or an offer they don't expect? **Decline**.

That's all a guest can do: send files or a piece of text that wait for a yes. Their notification only says **Text** until they accept, so a stranger's words never show up on the lock screen. No clipboard sync, no notifications, nothing else, and neither device remembers the other. The connection closes when the transfer ends. Want more than once? [Pair](../getting-started/pairing.md) instead. How it's checked: [Security](../spec/security.md#-how-a-guest-shares-once).
