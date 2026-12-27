# Gym Starter

An offline gym guide for beginners, in English and Hindi. Made with Flutter.

- 100 exercises, each with a looping 3D video, start and end pictures, a muscle map and three short steps
- A Monday to Saturday plan with 5 exercises a day, and Sunday for rest
- Ticks for finished exercises, weekly progress, a rest timer and a countdown for timed exercises
- Dark mode, and an optional easy start for the first two weeks
- No login, no internet and no personal data. Everything is stored on the phone.

---

## 1. What you need to install

| Tool | Version | Where to get it |
|------|---------|-----------------|
| Git | any recent | https://git-scm.com/downloads |
| Flutter SDK | **3.50.4** (stable), comes with Dart 3.14.4 | https://docs.flutter.dev/get-started/install |
| Android Studio | latest | https://developer.android.com/studio |
| Java (JDK) | 17 | Comes with Android Studio |
| VS Code (optional) | latest, with the **Flutter** extension | https://code.visualstudio.com |
| Python 3 (optional) | 3.8 or newer | Only needed to change the exercise list |

To build for iPhone you also need a Mac with Xcode.

### Check your setup

After installing Flutter, open a terminal and run:

```
flutter --version
flutter doctor
```

`flutter doctor` lists anything that is missing. Fix every item marked with a red cross for
Android (for example, run `flutter doctor --android-licenses` and accept the licences).

If your Flutter version is different, you can switch to the same one:

```
cd <your flutter folder>
git checkout 3.50.4
flutter doctor
```

---

## 2. Get the code

You must first accept the GitHub invitation to the repository (check your email or
https://github.com/notifications).

Then clone it:

```
git clone https://github.com/Tarun16050/gymInfo.git
cd gymInfo
```

This makes a folder called `gymInfo` with all the code.

---

## 3. Run the app

1. Install the packages:

   ```
   flutter pub get
   ```

2. Start a device. Pick one:
   - **Android phone:** turn on *Developer options* and *USB debugging*, then connect it with a USB cable.
   - **Android emulator:** in Android Studio open *Device Manager* and start a virtual phone.
   - **Chrome:** works for a quick look, but the phone is the real target.

3. Check that Flutter sees the device:

   ```
   flutter devices
   ```

4. Run:

   ```
   flutter run
   ```

   If more than one device is connected, choose one: `flutter run -d <device-id>`.

While the app is running, press `r` in the terminal to reload your changes, `R` to restart, and
`q` to quit.

In VS Code you can instead open the folder, pick a device in the bottom right corner and press **F5**.

---

## 4. Build an APK to install on Android

```
flutter build apk --release --split-per-abi
```

The files are in `build/app/outputs/flutter-apk/`. Most phones use `app-arm64-v8a-release.apk`.
Copy it to the phone and open it to install.

---

## 5. Check your work before you push

```
flutter analyze
flutter test
```

Both must pass with no errors.

---

## 6. How we work together with Git

Never work straight on `main`. For each task:

```
git checkout main
git pull                              # get the latest code
git checkout -b my-task-name          # make your own branch
# ... change the code, run the app, run the checks ...
git add .
git commit -m "Short description of the change"
git push -u origin my-task-name
```

Then open GitHub and click **Compare & pull request**. The other person reviews it and merges it
into `main`.

Do not commit these (they are already in `.gitignore`): `build/`, `.dart_tool/`,
`android/local.properties`, signing keys or passwords.

---

## 7. Change the exercises

1. Edit `tool/exercises.txt`. Each exercise is one line, in English and Hindi.
2. To change the weekly plan or the Gym basics pages, edit `tool/build_plan.py`.
3. Run `python3 tool/build_plan.py` (on Windows: `python tool/build_plan.py`). It writes `assets/data/plan.json`.

Each exercise needs three files in `assets/exercises/`: `<id>.mp4`, `<id>_a.webp` (start) and
`<id>_b.webp` (end). Muscle maps are in `assets/maps/`.

---

## 8. Folders

- `lib/main.dart`: where the app starts
- `lib/screens`: one file for each screen
- `lib/data`: the plan, settings, saved progress and all words on screen (`strings.dart`)
- `lib/models`: the exercise and workout day data types
- `lib/widgets`: shared parts, including the video player
- `assets`: videos, pictures, muscle maps, fonts and `plan.json`
- `tool`: the exercise list and the script that builds the plan
- `test`: checks for the plan, the screens and the timer

---

## 9. Common problems

| Problem | Fix |
|---------|-----|
| `flutter: command not found` | Add the `flutter/bin` folder to your PATH and open a new terminal. |
| `No devices found` | Check the USB cable, allow USB debugging on the phone, or start an emulator. |
| Package errors after `git pull` | Run `flutter pub get` again. |
| Strange build errors | Run `flutter clean`, then `flutter pub get`, then `flutter run`. |
| Gradle or Java errors | Use JDK 17. Run `flutter doctor -v` to see which Java Flutter uses. |
| Dart SDK version error | Your Flutter is too old. Use Flutter 3.50.4 or newer. |

---

## Before you publish

- The release build uses the debug signing key. Create your own key before you upload to Google Play.
- Ask a certified trainer to check the exercise texts, pictures and videos.

## Licences

The font is Anek Devanagari (SIL Open Font License 1.1, see `assets/fonts`). The 3D body comes from
MakeHuman, whose models are CC0.
