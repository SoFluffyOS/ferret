# Privacy

Ferret is built so your stuff never leaves your devices. That is the whole point.

## 🔒 What Ferret does

- Your devices talk **directly to each other on your network**. Nothing goes through a server.
- Every connection is **end-to-end encrypted** with the [Noise protocol](https://noiseprotocol.org) (`Noise_XX_25519_ChaChaPoly_SHA256`).
- A device can only connect after you **paired** it, by comparing six digits or scanning a code. Strangers on the same Wi-Fi can't read anything. All they can send is a request to pair, which you have to accept.
- A pairing QR code works once, for 5 minutes, and whoever scans it in that time pairs without a question. Show it, don't post it.
- Devices you paired tell each other about your other devices, so you pair once. Only a device you already paired can add one, and each of your other devices asks you first: **Pixel 7 wants to add Anna's iPad to your devices**, with **Add** or **Not now**. Removing a device from another one asks too. A device added this way starts with the same features turned off as the one that added it. Turn it all off with **Settings → Advanced → Pair once for all my devices**.
- To find each other, your devices announce their name, kind and device id (a fingerprint of their key) on the Wi-Fi you're on. Nothing else, and never outside your network. The id is the same on every network, so a device announces only where it's needed:
  - on a network where it met one of your devices before,
  - while **Add a device** or **Fix connection** is open,
  - before anything is paired.
- Everywhere else it just listens, so nobody at the café can tell it's the same laptop as yesterday. Your devices still find it: one that announces is heard, and the quiet one calls it. Want the old way? Turn on **Settings → Advanced → Always visible**. **Pause** stops it all.
- To know a network again, Ferret keeps a salted hash of its addresses and, on a Mac and Linux, of its router's hardware address. No Wi-Fi name: that takes the location permission everywhere.
- Each device has its own key, kept in the system keychain on phones and on a Mac. On Windows and Linux it's a file only your user account can read, like your SSH keys, so apps you run yourself can read it too.

## 🙅 What Ferret never does

- No account. No sign-in. No email.
- No cloud, no relay, no "fallback over the internet". If you run your own VPN (Tailscale, ZeroTier, WireGuard), Ferret can use it, but only for a device you turned that on for. See [Reach your devices away from home](features/away-from-home.md).
- No analytics, no crash reporting service, no ads, no tracking of any kind.
- It never logs what you copy, the files you send, your messages or your notifications.

## 🔄 The one thing that talks to the internet

Ferret checks for a new version once a day: it asks GitHub for Ferret's latest release (`api.github.com/repos/SoFluffyOS/ferret/releases/latest`). That's the only time Ferret reaches the internet on its own.

- **What it sends**: a plain `User-Agent: Ferret`, nothing else. No device id, no name, no settings, nothing about your devices. GitHub sees your IP address, as with any website.
- **When**: once a day, and when you click **Check now**. Not while Ferret is **paused** (Check now still works). Never on an iPhone or a store install, where the store updates Ferret. Google Play is the exception: Ferret checks and sends you to the Play Store.
- **Installing**: only when you click **Install**. Then Ferret downloads the file and its `SHA256SUMS` from the same GitHub release, over HTTPS.
- **Turn it off**: **Settings → About → Check for updates**. One switch.

See [Updates](getting-started/updates.md).

## 🛂 You stay in control

- **Pause** Ferret any time, for an hour or until you resume. It stays paused after a restart.
- **Unpair** a device in one click; both sides forget each other. One that's away forgets the next time it shows up.
- Every feature is a switch in Settings, and sensitive ones (notifications, messages, calls) stay off until you turn them on.
- Ferret asks for each system permission when you turn on the feature that needs it, after a line that says why. Never at first launch.

## 👀 What each device can use

Open a device and tap **What Pixel 7 can use**. You see every feature that device can reach on this one, with a switch each:

| Feature | What it carries |
|---|---|
| Clipboard | What you copy, both ways |
| Files | Files and links you send, both ways |
| Notifications | A phone's notifications, and your replies |
| Messages | A phone's texts and contacts' names, and texts you send from a computer |
| Calls | Who is calling, recent calls, answering and placing calls |
| Continue | The page or thing you were on |
| Media | What's playing, and play, pause and skip |
| Screen | Showing a phone's screen, each time only after it says yes, its sound when you turn on **Send sound too** there, and clicks and typing on it after it says yes to control |
| Screen: Ferret Desktop | The names and icons of the phone's launcher apps, to a paired computer that asks while **Let my computers ask to see this screen** is on; Ferret asks when you open **Desktop**. Never the full list of installed packages. The apps' pictures go over adb, a cable or Wireless debugging, as with [Show a phone with a cable](features/mirroring-with-a-cable.md) |
| Control | Moving the pointer and typing, only after you allow it |
| Find | Ringing a device to find it |
| Computer actions | Which action to run (sleep, restart, shut down, volume, or one of yours by name), and whether it worked. Never a command line, never what it printed |
| Wake-on-LAN | A computer's network card (MAC) addresses, and asking a computer to wake another |
| Scripts | A short notice a script on a computer sends with `ferret-cli notify`, shown only after you allowed that computer. See [Scripting](features/scripting.md) |

Turn one off and it stops RIGHT AWAY, on both devices: Ferret reconnects, the other device no longer sees the feature, and anything it still sends for it is refused. **Turn everything off** does all of them in one tap and keeps the device paired. To stop it connecting at all, forget it.

## 🙈 On a computer you share

Notifications, texts, callers and copied text from a phone hide while the screen is locked or another account is in front. **Show previews on this computer**, at the bottom of **What Pixel 7 can use**, covers them all the time; it starts off on a computer where other accounts run Ferret. See [A computer the family shares](getting-started/shared-computer.md).

## 🔢 A PIN for Ferret

Turn on **Lock Ferret with a PIN** in **Settings → This device**, and Ferret asks for its own PIN when it starts, when your computer locks, and when you lock it. On Linux, it only sees the computer lock when your desktop tells systemd-logind, like GNOME and KDE do. While it's locked, every view and every notice shows nothing, and `ferret-cli` does nothing. See [Lock Ferret with a PIN](getting-started/ferret-pin.md).

## 🔑 Passwords and codes

- **Passwords you copy** stay here. Password managers mark them as private (`org.nspasteboard.ConcealedType` on a Mac, "sensitive" on Android 13 and later, the KeePassXC and KDE hints on Linux), and Ferret skips them unless you turn on **Include passwords**. See [Clipboard](features/clipboard.md).
- **One-time codes** in your phone's notifications stay on the phone. Your computer shows **Code hidden**. See [Notifications](features/notifications.md).

## 🟢 You see it while it happens

- While another device **sees your screen**, your phone shows Android's own recording icon and Ferret's "Sharing screen with…" notification with **Stop**.
- With **Send sound too** on, that notification says "Sharing screen and sound with…". Only what the phone plays is sent, never its microphone.
- While a computer **controls your phone** over Wi-Fi, the phone says "Being controlled by…" with **Stop control**, on Home and in a notice you can't swipe away. It only starts after you tap **Once** or **Always**, and ends with the picture.
- **Ferret control**, the accessibility service that carries those clicks, is off until you turn it on. It hears nothing about your screen until control starts. To type, it reads the one text field you type into, and keeps nothing.
- While a phone **controls your computer**, Ferret shows "Pixel 7 is controlling this computer" until it stops.
- On a Mac, the menubar icon keeps a dot for as long as either lasts, and its tooltip says who.

## 📡 What leaves this device

Checked against the code, line by line:

| What | Where it goes | When |
|---|---|---|
| Your device's name, kind and device id, and the port Ferret listens on | Your Wi-Fi only (Bonjour/mDNS and a broadcast), so your devices find each other. On a Mac, an iPhone and Android the system's own Bonjour answers for Ferret, under the local host name it already uses for its other services, such as AirPlay | On networks where it met your devices, while you add a device or fix a connection, before anything is paired, or always with **Always visible**. Elsewhere only a question with nothing about you in it |
| What your features carry (table above) | Only to devices you paired, end-to-end encrypted | When you use the feature |
| Whether someone is at this device, and its battery level and charging | Only to devices you paired, end-to-end encrypted | When it changes: the battery in 5% steps, each percent below 20% |
| A computer's network card (MAC) addresses and network, so your devices can wake it | Only to devices you paired, end-to-end encrypted. Turn it off with **Let my devices wake this computer** | When a device connects, and when the cards change |
| This device's VPN addresses (Tailscale, ZeroTier, WireGuard), so your devices can reach it away from home | Only to paired devices that have **Also reach … over your VPN** on for this device, end-to-end encrypted | When that device connects, and when it turns the switch on |
| A Wake-on-LAN magic packet (only the MAC address, repeated) | Your network, as a broadcast and to the computer's last address | Only when you tap **Wake**, or a phone of yours asks this computer to |
| Files and links | Phones you share with through Quick Share or LocalSend, on your Wi-Fi | Only when you turn that on in Drop |
| A download of Android's platform tools | `dl.google.com` | Only when you click **Download**, for [mirroring with a cable](features/mirroring-with-a-cable.md) |
| A request for Ferret's latest release, with `User-Agent: Ferret` and nothing about you | `api.github.com` | Once a day while **Check for updates** is on and Ferret isn't paused, and when you click **Check now** |
| A download of the new version and its `SHA256SUMS` | `github.com` (GitHub's release files) | Only when you click **Install** |

That's the whole list. Links you tap (like the Shizuku download page) open in your browser, not in Ferret. No crash reports, no fonts or images from the internet.

## 🗂️ Where Ferret keeps its data

On a computer, everything Ferret saves sits in **one folder**: `~/.sofluffy/ferret` (`%USERPROFILE%\.sofluffy\ferret` on Windows).

| Folder | What's in it |
|---|---|
| `settings` | Your settings |
| `secrets` | Your paired devices and this device's key, readable only by you. On a Mac the key itself is in your login keychain, and the file only says so |
| `features` | What features save, such as your saved texts |
| `tools` | Android's platform tools, if you downloaded them |
| `cache` | Things Ferret can rebuild |
| `cli` | The `ferret-cli` command line's own key, pairings and settings |
| `hooks` | Your own [hook scripts](features/scripting.md#-hooks), if you add any. Ferret never writes here |
| `app_control.json` | While the app runs: the loopback port and one-time secret `ferret-cli` uses, readable only by you |

On a Mac, the key sits in your login keychain as `io.sofluffy.ferret`. On phones, Ferret keeps its data in its own app storage, and its key in the system keychain.

## ⏳ How long Ferret keeps things

| What | Kept |
|---|---|
| Clipboard history | In memory only, the last 20. Gone when Ferret quits. Passwords you chose to sync: 2 minutes |
| Notifications from a phone | In memory only. **Clear all** empties the list |
| Ferret Desktop's recent apps and open windows | In `settings`: the last 8 apps you opened from each phone, and which apps were open where for the last 10 phones. **Forget all devices and start over** forgets them |
| Ferret Desktop's wallpaper picture | A copy of the picture you chose, in `features/mirroring`, until you choose another. **Remove picture** under it in the desktop's Settings deletes it |
| A phone's texts, on a computer | Saved in `features/messages` so they show offline. **Forget saved texts** in Settings deletes them, and unpairing the phone does too |
| Files on their way, or stopped halfway | Their names, sizes and places, in `features/drop` on both devices, so they can go on after a restart. The receiving device also keeps the half-written file with what arrived so far: in `.ferret-partial` inside the receive folder on a computer, hidden in **Download** on Android. Both go once everything arrived, when you cancel, when you unpair the device, or 7 days after they stopped. Ferret looks for old ones when it starts and every 6 hours while it's open, and for a half-written file it has no notes on when files next arrive. Text you send is never kept. **Forget all devices and start over** forgets them too |
| What you continued between devices | The last 50, never older than 30 days, listed in Activity. **Clear** in Settings → Continue & media |
| Times a phone controlled this computer | The last few, with **Clear history** in Settings → Control |
| Actions devices ran on this computer | The last 20: which action, which device, when. Not what it printed. **Clear history** in Settings → Control |

Ferret writes no log file. Release builds print only short status lines to the system log (Console on a Mac, logcat on Android), never what you copy, send, read or type. An error there says what kind it was, never the file, link or text it failed on.

## 🧹 Removing Ferret

1. **Unpair** this computer on your other devices.
2. Quit Ferret and delete the app.
3. Delete `~/.sofluffy/ferret`.
4. On a Mac, open **Keychain Access**, search for `io.sofluffy.ferret` and delete it.

That's it, nothing is left behind.

On a phone, uninstalling the app removes everything.

## 🧩 Browser extension

The [browser extension](getting-started/browser.md) collects nothing and sends nothing to the internet. It has no account and no analytics.

- It talks **only to the Ferret app on the same computer**, at `127.0.0.1`. Ferret passes what you send on to your paired devices, end-to-end encrypted, like everything else.
- **When you send a tab or a link**, it reads that page's address and title. For a video or a long page it also reads the video time and the scroll position, from that one page, at that moment.
- **Share the current tab** (off until you turn it on) tells Ferret which page you were on when you leave the browser, so your other devices can offer to continue it. Private windows are never shared.
- **Restore the video time and scroll position** (off until you turn it on) sets that spot on a page your device sent, right after it opens.
- It keeps its settings and the key from pairing in the browser's local storage for this extension. Never synced. Unpair it and the key is gone. Remove the extension and everything is.

## 🌐 This website

ferret.sofluffy.io has no analytics, no ads and no cookies, and it loads nothing from other sites. It keeps one value in your browser, your light or dark theme choice, and never sends it anywhere. Cloudflare, which hosts the site, may keep standard server logs, such as IP address and requested page, as most web hosts do.

## 🔓 Check it yourself

Ferret is open source. The apps are GPL-3.0 and the protocol is MIT, documented in the [protocol reference](spec/reference.md). What Ferret protects you from, and what it doesn't, is on the [security](spec/security.md) page.
