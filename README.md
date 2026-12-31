<p align="center"><img src="screenshots/nib-mark.png" width="140" alt="nib os mark"></p>

# nib os

Welcome to a  calm, paper-like Android build for the **Minimal Phone (MP01)** 🎉
nib os is based on LineageOS 24 and made for the MP01's e-ink screen and keyboard: pure black and white,
no animations, big touch targets, and settings that fit the hardware.

> **Unofficial.** Not made by or affiliated with Minimal Company. Installing it erases your phone.
> Be sure to read the whole guide first, and make a backup.

<!-- screenshot row: home · quick settings · nib settings · lock screen -->
| Home | Quick settings | nib settings | Lock screen |
|---|---|---|---|
| ![](screenshots/home.png) | ![](screenshots/quick-settings.png) | ![](screenshots/nib-settings.png) | ![](screenshots/lock.png) |

## What's different

**Made for e-ink**
- Everything in pure black and white, with soft 1-bit dither shadows instead of greys.
- No animations; screens appear at once and the panel refreshes cleanly to your preferences.
- Save Per-app refresh modes (clear, balanced, smooth, fast) from the Refresh panel.
- **Ink**: make apps sharper, higher-contrast text - for all apps or the ones you choose.
- **Paper**: dark-only apps magically turn light, (finally, light theme tidal).
- Options for faster refresh while scrolling and auto clean after a few gestures (optional).

**Made for the MP01's physical keyboard**
- Back, home and recents on the keys below the screen - no edge swipes are on by default.
- Customize the side key, emoji key and recents key to any action or app you want!
- Integrated HeliBoard keyboard - a slim toolbar is above the hardware keys, with custom panels for e-ink symbols and emoji panel.
- Set your own user preferences for Keyboard light, front light and warmth in one Light panel.

**Calm everyday parts**
- A single quiet notification shade - no swiping guesses needed. 
- A six-tile row quick settings and editor.
- Volume in as fine steps as you pick (choose how percent each key press moves in settings).
- A clear, human finger sized PIN pad for unlocking!
- Calls over VoLTE work out of the box on carriers without 3G ( Tested on Verizon ).
- Android Auto support natively (wired), with a helper setup in settings. Display off working perfectly with android auto, no more glowing screen.

**Your apps, your choice**
- No Google apps preinstalled. microG, Aurora Store, Droid-ify, Firefox and inkOS (home) are included.
- Seedvault backups (bring your apps over from Minimal's Android) - Experimental and restore can be silly with notification permissions. But it did work for me!
- Optional: install Magisk and root from the Orangefox recovery. 
- Optional: install Google apps as a separate add-on ([GAPPS.md](GAPPS.md)).

## How to Install

You'll need a few things: an unlocked bootloader, **OrangeFox for the MP01** (see the orangefox-mp01 repo), and about an hour of time ( for backups and restore ).

1. Back up your phone (Seedvault for apps, and copy your files off your internal storage). This will wipe your phone and files!
2. Consider removing the pin security on your phone, to make the Google FRP process easier later.
3. Flash OrangeFox for the MP01 to `vendor_boot_a`.
4. Copy `nibos-17-v1.0-mp01-flashable.zip` to the SD card.
5. In OrangeFox: **Install** the zip, then **Wipe → Format Data**.
6. Reboot, go through setup, and restore your Seedvault backup if you have one saved somewhere else - not on the internal storage you just wiped.

Future updating: install the new zip in OrangeFox; no wipe needed!

## App tips
- **A banking app says "unsupported"?** Install the Magisk module **BetterKnownInstalled**, put the
  app on Magisk's **DenyList**, then clear the app's storage and open it again.
- **An app can't sign in or says it can't be verified?** In **microG Settings**, turn on
  **Google device registration** and **Device Attestation**, and add a Google account. (They're off by
  default for privacy.) If the app still refuses, it needs real Google apps: see [GAPPS.md](GAPPS.md).
- **Ad blocking with AdAway:** in Magisk settings turn on **Systemless hosts**, reboot, then install and enable
  AdAway.
- **Android Auto (wired):** nib settings › android auto shows the apps it needs, each with a button
  to get it from Aurora Store.

## Known quirks
- Google Wallet tap-to-pay needs the optional Google apps and Magisk ([GAPPS.md](GAPPS.md)).
- After a Format Data, the first boot asks for your previous PIN once (Google's factory reset
  protection). Enter it and it won't ask again.

## Back to Minimal's Android
The easiest way back is the OrangeFox backup you made before installing: **Restore** it, and untick
**Vendor_boot** if you want to keep OrangeFox. Without a backup, flash Minimal's own images with fastboot.

## Credits and licences
The Minimal Company · LineageOS · TrebleDroid (phh) · HeliBoard · inkOS · microG · Aurora Store · Droid-ify · Firefox ·
Seedvault · Phosphor Icons (MIT) · Adwaita Sans (OFL) · Noto Emoji (OFL) · Momo Trust Display (OFL).
Source for our changes: [source/](source/) (HeliBoard patch, GPL-3.0); more to follow. nib os is not affiliated with any of these projects.
