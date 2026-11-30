import 'package:counter_app/core/constants/app_colors.dart';
import 'package:counter_app/core/constants/app_styles.dart';
import 'package:counter_app/cubits/counter_cubit/counter_cubit.dart';
import 'package:counter_app/cubits/counter_cubit/counter_state.dart';
import 'package:counter_app/widgets/reset_button.dart';
import 'package:counter_app/widgets/team_score_column.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text('counter pointer', style: AppStyles.appBarTitle),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: BlocBuilder<CounterCubit, CounterState>(
              builder: (context, state) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TeamScoreColumn(
                      teamName: 'Team A',
                      team: Team.a,
                      points: state.teamAPoints,
                    ),
                    const SizedBox(
                      height: 300,
                      child: VerticalDivider(
                        color: AppColors.text,
                        thickness: 1,
                      ),
                    ),
                    TeamScoreColumn(
                      teamName: 'Team B',
                      team: Team.b,
                      points: state.teamBPoints,
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 15),
          const ResetButton(),
        ],
      ),
    );
  }
}
