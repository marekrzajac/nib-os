<p align="center"><img src="screenshots/nib-mark-circle.png" width="160" alt="nib os mark"></p>

# nib os

Welcome to a calm, paper-like Android build for the **Minimal Phone (MP01)** 🎉
nib os is based on LineageOS 24 and made for the MP01's e-ink screen and keyboard: pure black and white,
no animations, big touch targets, and settings that fit the hardware.

> **Unofficial.** Not made by or affiliated with Minimal Company. Installing it erases your phone.
> Be sure to read the whole guide first, and make a backup.

| Home | Quick settings | nib settings | Lock screen | PIN pad | Call keypad |
|---|---|---|---|---|---|
| ![](screenshots/home.png) | ![](screenshots/quick-settings.png) | ![](screenshots/nib-settings.png) | ![](screenshots/lock.png) | ![](screenshots/lock-pin.png) | ![](screenshots/keypad.png) |

**See more:** [Before and after](docs/before-after.md), Minimal's Android next to nib os.

## What's different

**Made for e-ink**
- Everything in pure black and white, with soft 1-bit dither shadows instead of greys.
- No animations; screens appear at once and the panel refreshes cleanly to your preferences.
- Save per-app refresh modes (clear, balanced, smooth, fast) from the Refresh panel.
- **App size**: make any app small, normal, large or larger, and it stays that way.
- **Ink**: sharper, higher-contrast text, for all apps or just the ones you choose.
- **Paper**: dark-only apps magically turn light (finally, a light TIDAL!).
- Optional faster refresh while scrolling, and an auto clean after a few gestures.

**Made for the MP01's physical keyboard**
- Back, home and recents on the keys below the screen, with no edge swipes by default.
- Customize the side key, emoji key and recents key to any action or app you want!
- Integrated HeliBoard keyboard: a slim toolbar above the hardware keys, with e-ink symbol and emoji panels.
- Keyboard light, front light and warmth together in one Light panel.

**Calm everyday parts**
- A single quiet notification shade, no swiping guesses needed.
- A six-tile quick settings row, with an editor to pick your own.
- Volume in steps as fine as you like (choose how many percent each key press moves).
- A clear, finger-sized PIN pad for unlocking!
- A phone app made for e-ink: clear call buttons, bold tabs, and a big keypad with a grid.
- Calls over VoLTE work out of the box on carriers without 3G (tested on Verizon).
- Android Auto support built in, with a helper page in settings. The phone screen stays off while it runs, so no more glowing screen.

**Little things fixed and polished**
- Working NFC connections ( not Google Pay without your own community project workarounds 😉 )
- Eink layouts optimized throughout android: lock screen, qs panels, inputs, media controls, and more!
- Notifications can't be swiped away by accident: each one has its own close button, plus a big
  Clear all.
- Optional "advanced restart" to reboot straight to recovery.
- Gentle feedback by default: no touch vibration (switch it on in sound & vibration), and the keyboard light
  starts on for typing in the dark.
- Outlined, high-contrast copy / paste pop-ups, Files app and Seedvault restyled for e-ink.
- A calls & data page: VoLTE is on by default, plus optional "refresh calling" and modem restart
  fixes in settings for networks that drop calls.
- Its own **OrangeFox recovery** in the same e-ink friendly style, with Magisk install built in.

**Your apps, your choice**
- No Google apps preinstalled. microG, Aurora Store, Droid-ify, Firefox and inkOS (home) are included.
- Seedvault backups: bring your apps over from Minimal's Android (experimental, see Known quirks). It did work for me!
- Optional: install Magisk for root, straight from the OrangeFox recovery.
- Optional: install Google apps as a separate add-on ([GAPPS.md](GAPPS.md)). Not sure? See
  [microG or Google apps?](docs/microg-or-google.md)
- Optional: Google Cast to Chromecast and Google speakers, with the nib Cast hotfix ([guide](docs/cast-hotfix.md)).

## How-to guides
- [nib settings](docs/nib-settings.md): where everything lives
- [The refresh panel](docs/refresh-panel.md): how the screen redraws and how big things are, per app
- [Front light, warmth and keyboard light](docs/light.md)
- [Ink and Paper](docs/ink-and-paper.md): sharper apps, and dark apps turned light
- [Quick settings and notifications](docs/quick-settings.md)
- [App cards](docs/app-cards.md): your recent apps
- [Symbols and emoji](docs/keyboard.md)
- [Keys and buttons](docs/keys.md)
- [Android Auto](docs/android-auto.md)
- [Google Cast](docs/cast-hotfix.md): the optional hotfix
- [microG or Google apps?](docs/microg-or-google.md)
- [Before and after](docs/before-after.md)

## How to Install

You'll need a few things: an unlocked bootloader, **OrangeFox for the MP01** ([orangefox-mp01](https://github.com/marekrzajac/orangefox-mp01)), and about an hour of time (for backups and restore).

1. Back up your phone (Seedvault for apps, and copy your files off your internal storage). This will wipe your phone and files!
2. On Minimal's Android, remove your Google account and screen lock first. That keeps Google's
   factory reset protection (FRP) from asking for your old PIN after the install.
3. Flash OrangeFox for the MP01 to `vendor_boot_a` (steps in the [orangefox-mp01 repo](https://github.com/marekrzajac/orangefox-mp01)).
4. Copy `nibos-17-v1.2.1-mp01-flashable.zip` (from [Releases](../../releases)) to a microSD card (internal storage gets wiped in step 5).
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
- **Android Auto (wired or wireless):** nib settings › android auto shows the apps it needs, each with a button
  to get it from Aurora Store.

## Known quirks
- microG can't cast on its own yet. The optional [nib Cast hotfix](docs/cast-hotfix.md) adds it, as long as
  Play Integrity Fork is switched off.
- Google Wallet tap to pay isn't possible on a microg phone, without exploring community fixes for Google Wallet Root Fix & Strong Integrity: it needs Google's Device integrity, which expects a locked bootloader ([more](GAPPS.md#about-google-wallet-tap-to-pay)).
- Seedvault restore is experimental: some apps come back without their sign-ins or notification
  permission. Check those apps after restoring.
- After a Format Data, the first boot asks for your previous PIN once (Google's factory reset
  protection). Enter it and it won't ask again.

## Back to Minimal's Android
The easiest way back is the OrangeFox backup you made before installing: **Restore** it, and untick
**Vendor_boot** if you want to keep OrangeFox. Without a backup, flash Minimal's own images with fastboot.

## Credits and licences
nib os is built on LineageOS, TrebleDroid and AOSP, and includes inkOS, HeliBoard, Droid-ify, Aurora Store,
Firefox, microG and Seedvault. Versions, licences and sources are in [CREDITS.md](CREDITS.md).
Thank you to The Minimal Company for the MP01. nib os is not affiliated with any of these projects.
