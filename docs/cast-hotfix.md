# Google Cast (optional hotfix)

microG, which stands in for Google Play services on nib os, can't cast yet. A fix has been written
([microG pull request 4001](https://github.com/microg/GmsCore/pull/4001), by Schnillonski) but isn't part
of microG yet. The **nib Cast hotfix** lets you use it now, and steps aside once microG catches up.

Other ways to cast, and how microG compares with Google apps: [microG or Google apps?](microg-or-google.md)

## What it is
A Magisk module with microG 0.3.19 plus that Cast fix, and nothing else changed. It lays these over the
microG that comes with nib os, so switching it off brings back official microG straight away.

Good to know before you install:
- The fix works well in testing (TIDAL to a Chromecast speaker), but **the microG team hasn't reviewed it
  yet**. microG handles your Google sign-in, so only install it if you're comfortable with that.
- While it's on, microG doesn't update from F-Droid. New nib os releases bring hotfix updates.
- It only connects to genuine Cast devices (ones Google has certified).

## What you need
- nib os **1.2 or newer** (the hotfix won't install on older versions)
- **Magisk** (install it from the OrangeFox recovery)
- **Play Integrity Fork switched off**, if you have it. It hides Magisk modules from microG, so the hotfix
  can't work while it's on. The hotfix warns you if that happens.

## Install
1. Download `nib-cast-hotfix-0.3.19-cast2.zip` from [Releases](../../../releases).
2. In **Magisk › Modules › Install from storage**, pick the zip.
3. Restart. Open an app with a Cast button, such as TIDAL, and pick your speaker or TV.

Your Google sign-in stays when you turn the hotfix on or off.

## Turn it off
In **Magisk › Modules**, switch off **nib Cast hotfix** and restart. You're back on official microG.
To remove it for good, tap **Remove** instead.

## It looks after itself
- **microG gets Cast built in:** the hotfix switches itself off and tells you with a notification.
- **nib os brings a newer microG without Cast:** the hotfix stays on so Cast keeps working, and tells you
  once. Update the hotfix when a new one is out, or switch it off to use the newer microG.
- **Something hides it from microG** (like Play Integrity Fork): you get one notification explaining why
  Cast isn't working.

## Credits and licence
The Cast fix is by Schnillonski ([pull request 4001](https://github.com/microg/GmsCore/pull/4001)).
microG is by the microG project and licensed under Apache 2.0. The hotfix's apps are built from
microG 0.3.19 with that fix and signed with nib os' own key, so they aren't official microG builds.
The zip includes microG's licence and a note of what changed. Its scripts are in
[cast-hotfix/](../cast-hotfix/). Not made by or affiliated with the microG project.
