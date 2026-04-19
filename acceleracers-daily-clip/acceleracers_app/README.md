# Acceleracers Daily Clip

A Flutter app themed around the *Acceleracers* franchise. It serves one video clip per day and lets you browse your watch history through a full-year calendar.

---

## Features

- **Daily Clip** — automatically selects a clip based on the current day of the year
- **Browse All Clips** — a scrollable calendar showing all 12 months, with watched days highlighted in red
- **Watch tracking** — days you've watched are saved locally and persist between sessions
- **Animated home screen** — logo rises into place with a "daily" text wipe-in animation over a background GIF

---

## File Structure:

![alt text](image-1.png)


main: Home page and entry point
helper Utility: day of year calculation into int

screens:
    -daily clip screen plays the daily clip or clip of passed int
    -calander screen is a calander showing watch history

Services: Persistant layer to track watched days.

Assets:
clips.json : bundled asset that lists objects maping day of year video file and title
looks something like this:
![alt text](image.png)

clips: a folder of mp4 files

## Architecture:

I had planned to use provider for my state management but the project was simpler in scope than i had thought, so i just used flutters StatefulWidget and set state with no state management framework.

## Third-Party Libraries

- **video_player** (^2.9.2) - Plays the bundled clip files with playback controls and a scrubbable progress bar.
- **shared_preferences** (^2.3.4) - Persists which days the user has watched using key-value storage on the device.
- **provider** (^6.1.2) - State management package included as a dependency but not yet used in the app.



