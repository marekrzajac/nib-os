# microG or Google apps?

nib os comes with **microG**, a free stand-in for Google Play services. You can keep it, or swap in the
real Google apps with nib gapps. Here's how the two compare, and the ways to cast.

## The short version

| | microG (comes with nib os) | Google apps (nib gapps add-on) |
|---|---|---|
| Google sign-in, Play Store apps via Aurora | Yes | Yes, plus the real Play Store |
| Notifications from apps | Yes, once you turn on Cloud Messaging in microG Settings | Yes |
| Android Auto | Yes, wired or wireless | Yes |
| Google Cast to speakers and TVs | With the optional [nib Cast hotfix](cast-hotfix.md) | Should work as on any phone (not tested on nib os yet) |
| Apps that need the newest Play services | Some refuse, or lose a feature | Yes |
| Google Wallet tap to pay | No | No (needs a locked bootloader) |
| Privacy | You choose what Google sees; most is off by default | Google's usual data collection |
| After a nib os update | Nothing to do | Install nib gapps again before rebooting |

## microG
microG answers apps that expect Google Play services, so most of them just work. Extras such as device
registration, Cloud Messaging (notifications) and Device Attestation are **off until you turn them on**
in microG Settings. If an app can't sign in or says it can't be verified, turning those on and adding a
Google account usually fixes it.

Some apps ask for a newer Play services than microG offers. Most carry on anyway, but a few refuse or
switch a feature off.

## Google apps (nib gapps)
The real Google Play services, Play Store and Services Framework, for apps that won't settle for microG.
It's a separate add-on you install in OrangeFox; nib os doesn't include Google's files. See
[GAPPS.md](../GAPPS.md) for how to install it, and how to go back.

## Casting
There are three ways, and they don't all need Google:

1. **The app's own connect feature.** TIDAL Connect, Spotify Connect and similar talk to speakers directly.
   They work on nib os as they are, with microG or Google apps.
2. **Google Cast with microG:** install the optional [nib Cast hotfix](cast-hotfix.md). It adds the
   microG Cast fix that hasn't been released yet, and switches itself off once microG has Cast built in.
   It doesn't work while Play Integrity Fork is on.
3. **Google Cast with Google apps:** the real Play services include Cast, so it should work as on any
   phone. It hasn't been tested on nib os yet.

## Switching
- **To Google apps:** install nib gapps in OrangeFox ([GAPPS.md](../GAPPS.md)). microG is set aside.
- **Back to microG:** install the nib os zip again, no wipe needed. If you use the Cast hotfix, it works
  again once microG is back.
