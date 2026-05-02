# Acceleracers Daily Clip

A Flutter mobile app that surfaces a new Hot Wheels Acceleracers clip every day of the year. Dark Aesthetic and animated homescreen.

![Home Screen](acceleracers-daily-clip/acceleracers_app/Home%20Screen.gif)
gif is recorded on a chrome android emulator
---

## Features

- **Daily Clip** — one clip per day of the year, auto-selected by date
- **Browse All Clips** — calendar view to watch any clip from the full archive
- **Animated Home Screen** — logo rises and reveals with the "daily" text sweeping in, over a darkened GIF background
- **Playback Controls** — tap to play/pause, scrubable progress bar, and a persistent play/pause button
- **Watch History** — completed days are tracked in local storage via `StorageService`

---

## Data Model 

Clips are stored in `lib/assets/clips.json`. Each entry maps to a day of the year:

```typescript
interface Clip {
  id: number;         // Unique clip identifier
  title: string;      // Display name shown above the video
  file: string;       // Asset path — e.g. "lib/assets/clips/clip_001.mp4"
  duration: number;   // Clip length in seconds
  dayOfYear: number;  // 1–365, determines which day this clip plays
}
```

---

## Project Structure

```
acceleracers_app/
├── lib/
│   ├── main.dart                  # App entry point + animated HomePage
│   ├── helper.dart                # getDayOfYear() utility
│   ├── screens/
│   │   ├── daily_clip_screen.dart # Loads and plays today's clip
│   │   └── calendar_screen.dart   # Browse all clips by date
│   ├── services/
│   │   └── storage_service.dart   # Local watch-history persistence
│   └── assets/
│       ├── clips.json             # Clip metadata (365 entries)
│       ├── clips/                 # .mp4 video files
│       ├── Acceleracers.png       # Logo asset
│       └── AcceleracersCompilation.gif  # Home screen background
```

---

## HOW TO USE ?!?

```bash
flutter pub get
flutter run
```

Requires Flutter 3.x+. Videos are bundled as assets — no network connection needed.
App is a test, future implementations will fetch videos from external cloud server and app will have much more functionality.
