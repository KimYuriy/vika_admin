import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/bloc/edit_competition/edit_competition_bloc.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/competition_model.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/edit_operation_name/edit_operation_name_row.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/judicial_access_code/judicial_access_code.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/tasks_table/tasks_table.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/team_classes/team_classes_list.dart';

class CompetitionsDesktopLayout extends StatelessWidget {
  final CompetitionModel competition;

  const CompetitionsDesktopLayout({
    super.key,
    required this.competition,
  });

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<EditCompetitionBloc>();
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Flexible(
            flex: 1,
            child: Column(
              children: [
                EditOperationNameRow(
                  name: competition.name,
                  onEditName: (value) => bloc.add(EditCompetitionEvents.changeCompetitionName(value: value))
                ),
                const Divider(),
                CheckboxListTile(
                  contentPadding: const EdgeInsets.all(0),
                  title: const Text("Есть сюжет?"),
                  value: competition.hasPlot,
                  onChanged: (newValue) => bloc.add(EditCompetitionEvents.changeHasPlot(newValue: newValue!))
                ),
                const Divider(),
                if (competition.judicialCode != null)
                  JudicialAccessCode(code: competition.judicialCode!),
                if (competition.judicialCode != null)
                  const Divider(),
                Flexible(
                  flex: 1,
                  child: TeamClassesList(
                    teamClasses: competition.teamClasses,
                    enterWithoutTeamAccessCode: competition.enterWithoutTeamAccessCode,
                  )
                )
              ]
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 5),
            child: Divider(),
          ),
          Flexible(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: competition.teamClasses.isEmpty
              ? const Center(child: Text("Добавьте классы участников, чтобы добавить упражнения"))
              : TasksTable(competition: competition)
            )
          ),
        ]
      )
    );
  }
}