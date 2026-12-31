<p align="center"><img src="screenshots/nib-mark.png" width="140" alt="nib os mark"></p>

# nib os

A calm, paper-like Android for the **Minimal Phone (MP01)**.
nib os is based on LineageOS and made for the MP01's e-ink screen and keyboard: pure black and white,
no animations, big touch targets, and settings that fit the hardware.

> **Unofficial.** Not made by or affiliated with Minimal Company. Installing it erases your phone.
> Read the whole guide first, and keep a backup.

<!-- screenshot row: home · quick settings · nib settings · lock screen -->
| Home | Quick settings | nib settings | Lock screen |
|---|---|---|---|
| ![](screenshots/home.png) | ![](screenshots/quick-settings.png) | ![](screenshots/nib-settings.png) | ![](screenshots/lock.png) |

## What's different

**Made for e-ink**
- Everything in pure black and white, with soft 1-bit dither shadows instead of greys.
- No animations; screens appear at once and the panel refreshes cleanly.
- Per-app refresh modes (clear, balanced, smooth, fast) from the Refresh panel.
- **Ink**: sharper, higher-contrast text, for all apps or the ones you choose.
- **Paper**: dark-only apps shown light, black on white.
- Fast while scrolling and auto clean after a few gestures (optional).

**Made for the MP01's keys**
- Back, home and recents on the keys below the screen; no edge swipes by default.
- Remap the side key, emoji key and recents key to any action or app.
- HeliBoard keyboard as a slim toolbar above the hardware keys, with an e-ink symbols and emoji panel.
- Keyboard light, front light and warmth in one Light panel.

**Calm everyday parts**
- A single quiet notification shade, a six-tile row and an outlined tile editor.
- Volume in fine steps (choose how much each key press moves), with the level shown in a circle.
- A clear PIN pad sized to your PIN; optional unlock without OK for 6+ digit PINs.
- Calls over VoLTE work out of the box on carriers without 3G.
- Android Auto support (wired), with a page that gets the apps it needs.

**Your apps, your choice**
- No Google apps preinstalled. microG, Aurora Store, Droid-ify, Firefox and inkOS (home) are included.
- Seedvault backups (bring your apps over from Minimal's Android).
- Optional: Magisk from the recovery; Google apps as a separate add-on ([GAPPS.md](GAPPS.md)).

## Install

You need: an unlocked bootloader, **OrangeFox for the MP01** (see the orangefox-mp01 repo),
a microSD card, and about an hour.

1. Back up your phone (Seedvault for apps, and copy your files off).
2. Flash OrangeFox for the MP01 to `vendor_boot_a`.
3. Copy `nibos-17-v1.0-mp01-flashable.zip` to the SD card.
4. In OrangeFox: **Install** the zip, then **Wipe → Format Data**.
5. Reboot, go through setup, restore your Seedvault backup if you have one.

Updating: install the new zip in OrangeFox; no wipe needed.

## App tips
- **A banking app says "unsupported"?** Install the Magisk module **BetterKnownInstalled**, put the
  app on Magisk's **DenyList**, then clear the app's storage and open it again.
- **An app can't sign in or says it can't be verified?** In **microG Settings**, turn on
  **Google device registration** and **Device Attestation**, and add a Google account. (They're off by
  default for privacy.) If the app still refuses, it needs real Google apps: see [GAPPS.md](GAPPS.md).
- **Ad blocking with AdAway:** in Magisk settings turn on **Systemless hosts**, reboot, then enable
  AdAway.
- **Android Auto (wired):** nib settings › android auto shows the apps it needs, each with a button
  to get it from Aurora Store.

## Known issues
- Google Wallet tap-to-pay needs the optional Google apps and Magisk ([GAPPS.md](GAPPS.md)).
- After a Format Data, the first boot asks for your previous PIN once (Google's factory reset
  protection). Enter it and it won't ask again.

## Back to Minimal's Android
The easiest way back is the OrangeFox backup you made before installing: **Restore** it, and untick
**Vendor_boot** if you want to keep OrangeFox. Without a backup, flash Minimal's own images with fastboot.

## Credits and licences
LineageOS · TrebleDroid (phh) · HeliBoard · inkOS · microG · Aurora Store · Droid-ify · Firefox ·
Seedvault · Phosphor Icons (MIT) · Adwaita Sans (OFL) · Noto Emoji (OFL) · Momo Trust Display (OFL).
Source for our changes: [source/](source/) (HeliBoard patch, GPL-3.0); more to follow. nib os is not affiliated with any of these projects.
