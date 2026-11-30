# Counter App

A simple Flutter app for tracking points between two teams, built with Cubit (`flutter_bloc`) state management.

## Features

- Add 1, 2, or 3 points to Team A or Team B
- Live score updates
- Reset button to clear both scores

## Tech Stack

- Flutter
- flutter_bloc (Cubit)

## Project Structure

```
lib/
├── main.dart
├── core/
│   └── constants/
│       ├── app_colors.dart
│       └── app_styles.dart
├── cubits/
│   └── counter_cubit/
│       ├── counter_cubit.dart
│       └── counter_state.dart
├── views/
│   └── home_view.dart
└── widgets/
    ├── point_button.dart
    ├── reset_button.dart
    └── team_score_column.dart
```

- `core/constants`: shared colors and text styles
- `cubits/counter_cubit`: the state and the Cubit that holds the app logic
- `views`: the app screen
- `widgets`: reusable UI pieces

## How It Works

- `CounterState` holds the points of both teams.
- `CounterCubit` has two methods: `addPoints` to add points to a team and `reset` to clear the scores. Each one emits a new state.
- `HomeView` uses `BlocBuilder` to read the state and rebuild the UI when it changes.

## Getting Started

```bash
git clone https://github.com/ahmedosamamohame/counter_app.git
cd counter_app
flutter pub get
flutter run
```

## Author

Ahmed Elshakoushy
