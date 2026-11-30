import 'package:counter_app/cubits/counter_cubit/counter_cubit.dart';
import 'package:counter_app/widgets/point_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResetButton extends StatelessWidget {
  const ResetButton({super.key});

  @override
  Widget build(BuildContext context) {
    return PointButton(
      title: 'Reset',
      onPressed: () => context.read<CounterCubit>().reset(),
    );
  }
}
