# Android Auto

nib os supports **wired + wireless Android Auto**: connect the phone to your car and your apps appear on the
car's screen. The phone's own screen stays off while it runs, so there's no glowing screen in the car.

nib os doesn't include Google's apps, so Android Auto and its helpers are installed from
**Aurora Store** the first time. nib settings has a page that does the looking up for you.

![The android auto page in nib settings](img/android-auto.png)

*Each app it needs, with **get** to install it, or **installed** once it's there (as here).*

## Set it up
1. Open **nib settings › android auto**.
2. Tap **get** next to each app. Aurora Store opens on that app: tap **Install**.
   - **Android Auto**: the car connection.
   - **Google**: voice and the assistant in the car.
   - **Google Maps**: navigation on the car screen.
   - **Speech services by Google**: spoken directions.
3. Come back to the page. Each app now says **installed**.
4. Connect to the car. The first time, follow the prompts on the phone and the car screen.
   - **Wired:** plug the phone into the car's USB port with a good data cable.
   - **Wireless:** if your car supports it, pair the phone over Bluetooth from the car's screen.

## Tips
- If Aurora Store shows an error or a blank page, try again a little later: its servers are
  sometimes busy. The **get** buttons still open the right app once it's back.
- Music apps (TIDAL, Spotify and others) show up in Android Auto by themselves once installed.
- If an app asks for Google sign-in and can't get past it, see the [app tips](../README.md#app-tips).

## How it works (for the curious)
A high-level look at what nib os does behind the scenes. The code is in the nib app
(`org.mp01.device`, `Core.java`).

**Letting Android Auto in without Google Play services**
- **The car role.** Android only lets one app drive a car screen: the "automotive projection"
  role. Google-certified phones name Android Auto for it; nib os does the same in its framework
  settings, pinned to the SHA-256 of Google's signing certificate, so only the genuine app qualifies.
- **The setup screen.** Android Auto ships its car-setup screen switched off, and normally
  Google Play services switches it on. With microG nobody does, and connecting stopped at "activity
  not found". The nib app switches that one component on when Android Auto is installed.
- **Notification access.** Android Auto won't start without notification access, but Android
  blocks granting it to store-installed apps. The nib app grants it, again only after checking the
  app is signed with Google's Android Auto certificate.

**Turning the phone screen off while projecting**
- While Android Auto runs, it holds a "keep the screen bright" wake lock on the phone, so the
  front light would stay on the whole drive. Projection keeps working with the phone asleep.
- The nib app listens for Android's **projection state** (`UiModeManager`, automotive projection).
  About 8 seconds after projection starts, it checks what's on the phone screen:
  - Android Auto's own "running" screen, or the placeholder screen a projected app leaves behind
    (Maps, music…): the phone goes to sleep.
  - A setup, permission, consent or settings screen: it waits and checks again 20 seconds later,
    because those need you.
  - Any other app: you're using the phone, so it's left alone.
- If you wake the phone during a drive, you get 20 seconds to look, then it goes dark again.
- When projection ends, the watch stops.
