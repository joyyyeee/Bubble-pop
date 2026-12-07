# Bubble Pop

An iOS bubble-elimination game built with **Swift** and **SwiftUI** using the **MVVM** pattern. Players tap moving bubbles to score points before the timer runs out. The game gets harder as time passes.

> Built independently for UTS 41889 *Application Development in the iOS Environment* (Autumn 2026).

<p align="center">
  <img src="gameplay.png" alt="Gameplay" width="300">
</p>

## Features

- **Game states:** a 3-second countdown, the timed game and a game-over screen, managed in a central view model
- **Weighted bubble generation:** each colour appears with a set probability (red 40%, pink 30%, green 15%, blue 10%, black 5%), and collision checks keep bubbles from overlapping
- **Rising difficulty:** the bubbles' random movement range widens as time passes
- **Combo scoring:** popping the same colour twice in a row earns 1.5x points
- **Real-time game loop:** driven by `Timer` and `ObservableObject`, with the score and remaining time updating live
- **Animations:** smooth effects for bubbles appearing, moving and being popped
- **Leaderboard:** each player's best score is saved locally with `UserDefaults`

## Tech Stack

| Area | Tools |
|---|---|
| Language | Swift |
| UI | SwiftUI |
| Architecture | MVVM |
| State and timing | `ObservableObject`, `@Published`, `Timer` |
| Persistence | `UserDefaults` |

## Architecture

```
Model       Bubble data (colour, points, position) and game settings
ViewModel   Game state, timer loop, bubble generation and scoring
View        SwiftUI screens: start, settings, game and leaderboard
```

The views observe the view model, so any change to the score, the timer or the bubbles is shown on screen right away without manual refreshes.

## Getting Started

1. Clone the repository:
   ```bash
   git clone https://github.com/joyyyeee/Bubble-pop.git
   ```
2. Open the `.xcodeproj` file in Xcode.
3. Choose an iPhone simulator and press **Run** (⌘R).

## Author

**Jiayu Dai** · [GitHub](https://github.com/joyyyeee)

