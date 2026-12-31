# XO — Tic-Tac-Toe

> **Course Task** — built as a course task and included in Salah Ayman's portfolio under Course Tasks.

A Flutter Tic-Tac-Toe game with a start screen, player-turn flow and timed gameplay.

## Features

- Choose who goes first
- Two-player X/O gameplay on a 3×3 grid
- Player-turn label on the game screen
- Game timer
- Custom X and O artwork and reusable game components

## Tech Stack

Flutter · Dart · Flutter SVG · Gap

## Screenshots

<img src="docs/screenshots/01-pick-who-goes-first.png" alt="Pick Who Goes First" width="240"> <img src="docs/screenshots/02-gameplay.png" alt="Gameplay" width="240">

## Project Structure

```text
lib/
├── main.dart          # app entry point
├── home_view.dart     # start / pick-who-goes-first screen
├── game_play_view.dart  # gameplay screen and game logic
├── coustom_sacfold.dart # reusable scaffold component
└── coustoms/          # reusable grid, cell-container and text components
```

A deliberately small course-task structure: two screens composed from reusable custom components in `lib/coustoms`.

## Getting Started

### Requirements

Flutter SDK and a connected device or emulator.

### Run

```bash
flutter pub get
flutter run
```

## Project Status

This project was built as a course task and is included in Salah Ayman's portfolio under Course Tasks.

## Author

**Salah Ayman**  
GitHub: https://github.com/salah-124
