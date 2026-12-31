# Google apps on nib os (optional)

> **Coming soon.** nib gapps is still being tested on the phone and isn't in the Releases yet.

nib os comes **without Google apps**. microG stands in for Google Play services, and that's enough
for most apps. Some apps need the real thing, though: **Google Wallet** tap-to-pay, and a few apps
that check your phone with Play Integrity.

**nib gapps** is a small installer that adds the real Google Play services, Play Store and Google
Services Framework to nib os. It doesn't contain any Google files itself: you download Google's
apps yourself from MindTheGapps, and the installer takes them from there.

## What you need
- nib os installed, and OrangeFox for the MP01.
- `nib-gapps-1.1.zip` from this repo's Releases.
- **MindTheGapps for Android 17, arm64**, from MindTheGapps' official download page
  <!-- TODO: link the official page once verified -->. Check its checksum against the one on the
  download page.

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

## For Google Wallet
Wallet also needs your phone to pass Google's device check. With **Magisk** (OrangeFox → Fox Addons
→ Magisk):
- turn on **Zygisk** and the **DenyList**,
- install the **nib wallet helper** module from this repo's Releases. It adds Play Integrity Fork
  and puts Wallet and the Google apps on the DenyList.

nib os doesn't include, and this guide doesn't cover, "keybox" files or anything aimed at
*strong* integrity.

## Updating nib os
Every nib os update replaces the system partition, which removes nib gapps again.
After installing an update, **install nib-gapps again** before rebooting. Keep the MindTheGapps zip
on the phone for this.

## Going back to microG
Install the nib os zip again (no wipe needed). microG comes back, and Google's apps are gone.

## If something goes wrong
The installer stops before changing anything if it can't find the MindTheGapps zip, if the zip
has no Play services inside, or if the phone isn't running nib os. It prints why in OrangeFox.
