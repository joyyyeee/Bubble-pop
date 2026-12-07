# Bubble Pop

An iOS bubble-elimination game built with **Swift** and **SwiftUI** using the **MVVM** pattern. Players tap moving bubbles to score points before the timer runs out. The game gets harder as the score grows.

> Built independently for UTS 41889 *Application Development in the iOS Environment* (Autumn 2026).

<!-- Optional: add a screenshot or GIF here, e.g. ![Gameplay](docs/gameplay.gif) -->

## Features

- **Game states:** running, paused and ended, managed in a central view model
- **Adaptive difficulty:** a probability-based generator adjusts how often each bubble colour appears based on the player's score, and widens the bubbles' random movement range over time
- **Real-time game loop:** driven by `Timer` and `ObservableObject`, with the score and remaining time updating live
- **Animations:** smooth effects for bubbles appearing, moving and being popped
- **Leaderboard:** the highest score is saved locally with `UserDefaults`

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
