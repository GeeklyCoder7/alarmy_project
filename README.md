# Alarmy - Configurable alarm app with notification & persisten user preference built by - Afwan Husaini C-225 S.Y. MCA

# Project Description

This Flutter project implements a configurable notification system that plays an alarm sound when triggered. Users can select from multiple alarm tones, adjust volume, and preview the chosen sound. Preferences are saved persistently for future use.

## Project Setup Instructions

1. **Clone the repository:**
   git clone https://github.com/yourusername/configurable-alarm-notification.git

2. **Navigate to the project directory:**
   cd alarmy

3. **Install dependencies:**
   flutter pub get

4. **Add alarm sound assets:**
   Ensure the folder `assets/sounds/` contains audio files (`alarm1.mp3`, `alarm2.mp3`, `alarm3.mp3`).

5. **Run the app on an emulator or physical device:**
   flutter run




## Key Features Implemented

- **Notification Trigger:** Press a button to trigger a local notification.
- **Alarm Sound Playback:** Plays a selected alarm sound on notification.
- **Multiple Audio Formats Supported:** Uses MP3 files bundled as assets.
- **Volume Control:** Users can adjust alarm volume with a slider.
- **Music Selection:** Choose between multiple alarm tones.
- **Settings UI:** Simple, responsive user interface for configuration.
- **Preview/Test Sound:** Allows previewing the selected sound and volume.
- **Persistence:** Preferences (tone and volume) are saved using `shared_preferences`.

## Assumptions / Known Limitations

- Alarm sounds are limited to bundled asset files; no dynamic file selection.
- Volume control only affects app playback volume, not system or notification stream volume.
- Notifications are local to the device; no push or remote notifications implemented.
- The project currently targets Android and iOS; web and desktop are untested.
- Background playback and long alarm durations are not handled, audio stops after notification triggers.
- Does not manage multiple simultaneous alarms; single alarm support only.
- Also the notification permission must be granted by the user manually.