import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vika_admin/components/core/widgets/custom_button/parent/neutral_button.dart';
import 'package:vika_admin/components/screens/start_screen/logic/bloc/start_screen_bloc.dart';

class CreateLoadCompetitions extends StatelessWidget {
  const CreateLoadCompetitions({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        NeutralButton(
          onPressed: () => context.read<StartScreenBloc>().add(const StartScreenEvents.createEmptyCompetition()),
          text: "Создать новые соревнования"  
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 20),
          child: Text("ИЛИ"),
        ),
        NeutralButton(
          onPressed: () => context.read<StartScreenBloc>().add(const StartScreenEvents.loadCompetitionFromStorage()),
          text: "Загрузить с устройства"
        )
      ]
    )
  );
}