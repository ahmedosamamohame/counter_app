import 'package:counter_app/cubits/counter_cubit/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(const CounterState());

  void addPoints({required Team team, required int points}) {
    if (team == Team.a) {
      emit(state.copyWith(teamAPoints: state.teamAPoints + points));
    } else {
      emit(state.copyWith(teamBPoints: state.teamBPoints + points));
    }
  }

  void reset() {
    emit(const CounterState());
  }
}
