# Credits and licences

nib os stands on the work of many open-source projects. Thank you to all of them.
nib os is unofficial and not affiliated with any of the projects below, or with Minimal Company.

## Made by
nib os is made by [marekrzajac](https://github.com/marekrzajac), together with
[Claude Code](https://claude.com/claude-code) (Anthropic's AI coding assistant), which helped write the
code and guides.

## The base
| Project | What it does in nib os | Licence | Source |
|---|---|---|---|
| Android Open Source Project | Android 17 | Apache-2.0 (mostly) | source.android.com |
| LineageOS 24 | The Android base nib os is built on | Apache-2.0 (mostly) | github.com/LineageOS |
| TrebleDroid (phh) | Generic system image support for the MP01's vendor | Apache-2.0 / GPL (see project) | github.com/TrebleDroid |
| TrebleDroid MediaTek IMS (`com.mediatek.ims`) | VoLTE calling on MediaTek phones, as distributed by TrebleDroid | Distributed by TrebleDroid | treble.phh.me |

nib os's own changes (the nib app, e-ink tuning, setup and theme work) are built on top of these.

## Apps included in the image
Official releases, unmodified and signed by their developers (so each keeps updating from its usual
source), except HeliBoard, which carries a small nib patch.

| App | Version | Licence | Source |
|---|---|---|---|
| inkOS launcher | 0.6 | GPL-3.0 | github.com/gezimos/inkOS |
| HeliBoard keyboard | 4.2 + nib patch | GPL-3.0 | github.com/Helium314/HeliBoard (tag v4.2) + [source/heliboard-nib.patch](source/heliboard-nib.patch) |
| Droid-ify | 0.7.9 | GPL-3.0 | github.com/Droid-ify/client |
| Aurora Store | 4.8.6 | GPL-3.0 | gitlab.com/AuroraOSS/AuroraStore |
| Firefox | 162.0.2 | MPL-2.0 | archive.mozilla.org (Firefox trademarks are Mozilla's) |
| microG Services and Companion | 0.3.19 | Apache-2.0 | github.com/microg/GmsCore |
| microG Cast fix (optional nib Cast hotfix) | pull request 4001, by Schnillonski | Apache-2.0 | github.com/microg/GmsCore/pull/4001 |
| Seedvault | (LineageOS build) | Apache-2.0 | github.com/seedvault-app/seedvault |

Source for the GPL apps is at each project, at the version listed. Our HeliBoard changes are in
[source/](source/).

## Design
| Asset | Licence |
|---|---|
| Phosphor Icons | MIT |
| Adwaita Sans | SIL Open Font License 1.1 |
| Noto Emoji | SIL Open Font License 1.1 |
| Momo Trust Display | SIL Open Font License 1.1 |
| The nib mark and boot animation | nib os |

## Not included, but supported
- **Magisk** (GPL-3.0, github.com/topjohnwu/Magisk): installed optionally from OrangeFox.
- **MindTheGapps** (github.com/MindTheGapps): downloaded by you for the optional nib gapps add-on.
- **OrangeFox Recovery** (GPL-3.0): see [orangefox-mp01](https://github.com/marekrzajac/orangefox-mp01).

Android is a trademark of Google LLC. Minimal Phone is Minimal Company's product.
