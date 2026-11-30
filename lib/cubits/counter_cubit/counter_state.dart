enum Team { a, b }

class CounterState {
  final int teamAPoints;
  final int teamBPoints;

  const CounterState({this.teamAPoints = 0, this.teamBPoints = 0});

  CounterState copyWith({int? teamAPoints, int? teamBPoints}) {
    return CounterState(
      teamAPoints: teamAPoints ?? this.teamAPoints,
      teamBPoints: teamBPoints ?? this.teamBPoints,
    );
  }
}
