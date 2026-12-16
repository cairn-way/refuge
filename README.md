# Refuge

Refuge is a self-help app for mood and anxiety that only ships tools backed by peer-reviewed research. Each tool shows what the studies found, how strong the evidence is, and the references. Approaches common in wellbeing apps but not supported by evidence are listed in the app with the reason they were left out.

Refuge is not a medical device and does not replace care.

## Tools

| Tool | Evidence |
|---|---|
| Behavioural activation: plan activities, rate pleasure and achievement | strong (Cuijpers 2007, Ekers 2014, COBRA 2016) |
| Thought record from CBT | moderate as a self-guided exercise (Hofmann 2012, Karyotaki 2021) |
| Slow breathing at six breaths a minute | moderate (Zaccaro 2018, Fincham 2023) |
| Cyclic sighing | limited, one randomised trial (Balban 2023) |
| Progressive muscle relaxation, 8 muscle groups | moderate (Manzoni 2008, Kim 2018, Muhammad Khir 2024) |
| Graded exposure: fear ladder, expectation before and outcome after each attempt | moderate, weaker evidence in autistic adults (Wolitzky-Taylor 2008, Carpenter 2018, Craske 2014, Weston 2016) |
| PHQ-9 and GAD-7 questionnaires | validated screening instruments (Kroenke 2001, Spitzer 2006, Levis 2019, Plummer 2016) |
| AQ-10 autism screening for adults | recommended by NICE CG142, weaker in specialist clinics (Allison 2012, Ashwood 2016) |
| Crisis log for meltdowns and shutdowns (functional analysis) | clinical recommendation, no trial (NICE CG142 1.5.3) |
| Crisis plan: dark, large-text screen with a message to show and a contact to text | clinical practice and lived accounts, no trial (Lewis 2023, Phung 2021) |
| Imagined safe place, described sense by sense while calm and recalled one sense at a time from the crisis plan | limited, two small lab studies, none in autistic adults (Sun 2025, Drujan 2023, Griessenauer 2026, Dance 2022) |
| Ambient sounds (waves, rain, stream, breeze, wood fire) with a sleep timer | limited (Buxton 2021, Alvarsson 2010, Lynn 2014, Riedy 2021) |
| Self-compassion writing offered after a logged crisis (what you would tell a friend, then yourself) | limited, one uncontrolled pilot of a full programme in autistic adults (Leary 2007, Shapira 2010, Ferrari 2019, Cai 2024) |
| Messages to oneself for a crisis, written, spoken or filmed on a calm day, opened from the crisis plan | limited, from complete crisis tools set up with a clinician (Bryan 2017, Bush 2017), not tested on their own |

Full references are in `lib/content/evidence.dart` and on the in-app Sources page.

A positive answer to PHQ-9 item 9 shows the French suicide prevention line (3114). A Help button in the top bar lists emergency numbers at all times.

## Sounds

The recordings in `assets/sounds/` are by Joseph Sardin, [BigSoundBank.com](https://bigsoundbank.com), released under CC0 1.0 (sounds 1046, 1019, 0823, 0908 and 3322). They were made into seamless loops with a 3-second crossfade, loudness-normalised and encoded as Ogg Vorbis.

On Android, a foreground service keeps a sound playing once the phone is locked. It shows a notification with a Stop button and holds a wake lock, so that the timer still ends the sound with the screen off. The service also holds the audio focus. A call pauses the sound, and another app that starts playing stops it, as does unplugging headphones. This is what the `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_MEDIA_PLAYBACK` and `WAKE_LOCK` permissions are for.

## Spoken guidance

The three soothing exercises can be guided by a voice, in French or English. It is off until turned on, from the screen before an exercise. The voice explains the exercise, then says each step: breathe in and out, or tense and release, with each muscle group named during the rest before it so that the whole tensing time is left for the effort.

The lines are in `lib/content/voice.dart`. The recordings in `assets/voice/` are made offline with [Piper](https://github.com/OHF-Voice/piper1-gpl), so the app needs no speech engine and works the same everywhere. The voices are `fr_FR-siwis-medium` and `en_GB-alba-medium` from [rhasspy/piper-voices](https://huggingface.co/rhasspy/piper-voices), trained on datasets published by the University of Edinburgh under CC BY 4.0 ([SIWIS](https://datashare.ed.ac.uk/handle/10283/2353) and [Alba](https://datashare.ed.ac.uk/handle/10283/3270)).

After changing a line, record it again (needs `pipx install piper-tts` and ffmpeg). The tool downloads both voices, checks them against pinned hashes, and writes one Ogg Vorbis file per line and language:

```sh
dart run tool/voice_assets.dart            # every line
dart run tool/voice_assets.dart release    # only the lines named
```

## Recorded messages

The messages to oneself can be recordings. A voice is recorded with [record](https://pub.dev/packages/record) on every platform. On Linux that plugin runs `parecord` and `ffmpeg`, which have to be installed (`pulseaudio-utils` and `ffmpeg` on Ubuntu). The Flatpak has neither, so recording fails there with a message. A video is filmed with [camera](https://pub.dev/packages/camera), which works on Android, iOS and the web only. [video_player](https://pub.dev/packages/video_player) plays it on Android, iOS, macOS and the web. Linux and Windows show a line instead: the one plugin that plays video there ships a closed-source library.

A voice lasts 3 minutes at most and a video 1 minute (medium resolution), since both are kept in the database and in every backup. This is what the `CAMERA` and `RECORD_AUDIO` permissions are for on Android.

## Data

Everything stays on the device, in a SQLite database (drift) encrypted with SQLite3MultipleCiphers. The 256-bit key is generated on first launch and kept by `flutter_secure_storage`: Keystore on Android, Keychain on macOS and iOS, libsecret on Linux, Credential Manager on Windows. Android cloud backup and the transfer to a new phone are off, since the database would arrive without its key. There is no account, server or analytics.

Recordings are stored in the database too. The players can only read files, so a recording is written to a `refuge-media` folder in the app's cache while it plays, and deleted afterwards. The folder is emptied at each launch, in case the app was stopped in between. The plugins also record into that folder first, and the file is deleted once it has been read into the database.

The key is never replaced while a database exists. On Android the plugin is told not to erase its storage when the Keystore fails (`resetOnError: false`). If the key or the database cannot be read, Refuge opens on a recovery screen, with the help lines still in reach. It offers to try again, to restore a backup file or to start over. The last two move the database into a `set-aside-<date>` folder next to it and never delete it.

A backup is a file saved wherever the user wants. It is encrypted with AES-256-GCM, and its key comes from the password through PBKDF2-HMAC-SHA256 (600,000 iterations, a count written in the file so that older backups still open).

The schema lives in `lib/data/database.dart`. See [Change the database schema](#change-the-database-schema) before editing a table.

## Platforms

| Platform | Release build | Tested on a device |
|---|---|---|
| Android | APK, signed | yes |
| Linux | archive and Flatpak | yes, on Ubuntu 26.04 (X11) |
| Windows | archive | no |
| macOS | disk image, ad-hoc signature | no |
| Web | GitHub Pages | yes, in Firefox |
| iOS | none (needs an Apple Developer account) | no |

## Installation

### Requirements

- [Flutter](https://docs.flutter.dev/get-started/install) (stable channel)
- Linux desktop: `clang cmake ninja-build pkg-config libgtk-3-dev libsecret-1-dev`
- Android: JDK 17 and the Android SDK
- macOS and iOS: Xcode
- Windows: Visual Studio with the "Desktop development with C++" workload

### Run

```sh
flutter pub get
flutter run
```

The web version needs `web/sqlite3.wasm` and `web/drift_worker.js`, which are not in the repository. `dart run tool/web_assets.dart` downloads the first from the sqlite3 release matching `pubspec.lock`, checks it against the hash pinned in that package, and compiles the second from drift. Run it again after upgrading drift or sqlite3.

```sh
dart run tool/web_assets.dart
flutter run -d chrome
```

### Test

```sh
dart run build_runner build
flutter analyze
flutter test
```

On Linux, `tool/start_without_keyring.sh` starts the release build on a session bus that has no keyring and checks that it stays up, on its recovery screen.

### Change the database schema

Raise `schemaVersion` in `lib/data/database.dart`, then run `dart run drift_dev make-migrations`. It saves the new schema in `drift_schemas/` and generates the `fromXToY` step to fill in. `test/drift/` checks every migration against the saved schemas, and the CI fails if a schema change was not saved.

## Layout

```
lib/
  main.dart          starts the app
  app/               startup and recovery screen, MaterialApp, home shell, launcher shortcuts, reminder sync
  core/              pure helpers (dates, statistics)
  content/           questionnaires, soothing exercises, emotions, evidence and references
  data/              models, drift database, collections, Riverpod providers, backup
  services/          notifications, sound playback and keeping the screen on
  features/
    breathing/       guided breathing, muscle relaxation and ambient sounds
    measure/         PHQ-9, GAD-7 and AQ-10, scores and history
    activities/      behavioural activation
    thoughts/        thought records
    problems/        structured problem solving
    exposure/        graded exposure ladders and attempts
    compassion/      self-compassion writing and its offer after a crisis
    emotions/        emotion wheel
    crisis/          journal: crisis log, calendar, crisis plan
    sleep/           sleep diary
    report/          PDF summary for a professional
    reminders/       reminder settings and check-in schedule
    backup/          encrypted export and restore
    info/            sources, about and help pages
  ui/                shared widgets, editor frame, formatting
  l10n/              French and English strings
```

Pure logic (statistics, schedules, summaries) lives in its own file next to the pages that show it, and has unit tests under `test/` with the same layout.

Adding a tool means adding its evidence entry first. If the evidence is not there, the tool goes to the "left out" list instead.

## Releases

Bump `version` in `pubspec.yaml`, merge, then push the matching tag (`git tag v0.2.0 && git push origin v0.2.0`). The release workflow builds the Android APKs, the Linux archive and Flatpak bundle, the Windows archive, the macOS disk image and the web version, publishes them as a GitHub release, and deploys the web version to https://cairn-way.github.io/refuge/.

There is no iOS build, as distributing one needs an Apple Developer account. The macOS build only has an ad-hoc signature: open it the first time with a right click, then Open.

The Android signing key is in the repository secrets. Losing it means existing installations can no longer be updated.

## License

GPL-3.0-or-later, see [LICENSE](LICENSE). The Roboto fonts are under the Apache License 2.0 (`assets/fonts/Roboto_LICENSE.txt`) and the sounds under CC0 1.0 (see above).
