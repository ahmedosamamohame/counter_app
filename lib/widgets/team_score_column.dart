import 'package:counter_app/core/constants/app_styles.dart';
import 'package:counter_app/cubits/counter_cubit/counter_cubit.dart';
import 'package:counter_app/cubits/counter_cubit/counter_state.dart';
import 'package:counter_app/widgets/point_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TeamScoreColumn extends StatelessWidget {
  const TeamScoreColumn({
    super.key,
    required this.teamName,
    required this.team,
    required this.points,
  });

  final String teamName;
  final Team team;
  final int points;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(teamName, style: AppStyles.teamName),
        Text('$points', style: AppStyles.teamScore),
        for (final value in const [1, 2, 3]) ...[
          PointButton(
            title: 'Add $value point',
            onPressed: () => context
                .read<CounterCubit>()
                .addPoints(team: team, points: value),
          ),
          if (value != 3) const SizedBox(height: 15),
        ],
      ],
    );
  }
}
