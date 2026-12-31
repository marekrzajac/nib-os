# Google apps on nib os (optional)

nib os comes **without Google apps**. microG stands in for Google Play services, and that's enough
for most apps. Some apps work better with the real thing.

**nib gapps** is a small installer that adds the real Google Play services, Play Store and Google
Services Framework to nib os. It doesn't contain any Google files itself: you download Google's
apps yourself from MindTheGapps, and the installer takes them from there.

## What you need
- nib os installed, and OrangeFox for the MP01.
- `nib-gapps-1.1.zip` from this repo's Releases.
- **MindTheGapps for Android 17, arm64**, from MindTheGapps' releases on GitHub
  ([MindTheGapps/17.0.0-arm64](https://github.com/MindTheGapps/17.0.0-arm64/releases)).
  Tested with `MindTheGapps-17.0.0-arm64-20261127_104311.zip`, SHA-256
  `3e4cbb79d9b5caf74ebbbfaacf2097a59c48ad9432eaeff4c879842fda3bbd75`.

## Install
1. Copy the **MindTheGapps zip** into the **top folder** of your phone's internal storage (where
   folders like Download and Pictures are). A microSD card works too. Don't unzip it, and don't put
   it in a subfolder. Its name must start with `MindTheGapps`.
2. Copy `nib-gapps-1.1.zip` anywhere on the phone.
3. Reboot to OrangeFox. Make a backup if you haven't recently.
4. **Install** `nib-gapps-1.1.zip`. It will:
   - find the MindTheGapps zip and show the start of its checksum,
   - take out only Play services, Play Store and Services Framework (nothing else from the pack),
   - make room in the system partition and copy them in,
   - set microG aside.
5. Reboot. The first boot takes a little longer.

## About Google Wallet tap to pay
Tap to pay needs Google's **Device integrity** check to pass. On Android 13 and newer, that check
expects a phone with a **locked bootloader**. nib os needs an unlocked bootloader, so with nib gapps
(and even with Magisk and Play Integrity Fork) the MP01 reaches **Basic integrity** only, and Wallet
says the device can't be set up for tap to pay.

Some people report getting further with extra community tools that change how the phone answers
Google's hardware checks. Those methods go beyond what nib os supports: they rely on signing keys
from other manufacturers' devices, which Google can switch off at any time. nib os doesn't include,
support or link them.

## Updating nib os
Every nib os update replaces the system partition, which removes nib gapps again.
After installing an update, **install nib-gapps again** before rebooting. Keep the MindTheGapps zip
on the phone for this.

## Going back to microG
Install the nib os zip again (no wipe needed). microG comes back, and Google's apps are gone.

## If something goes wrong
The installer stops before changing anything if it can't find the MindTheGapps zip, if the zip
has no Play services inside, or if the phone isn't running nib os. It prints why in OrangeFox.
