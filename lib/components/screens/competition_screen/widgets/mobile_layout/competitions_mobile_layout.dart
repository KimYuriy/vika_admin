import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/bloc/edit_competition/edit_competition_bloc.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/competition_model.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/edit_operation_name/edit_operation_name_row.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/judicial_access_code/judicial_access_code.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/tasks_table/tasks_table.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/team_classes/team_classes_list.dart';

class CompetitionsMobileLayout extends StatefulWidget {
  final CompetitionModel competition;

  const CompetitionsMobileLayout({
    super.key,
    required this.competition,
  });

  @override
  State<CompetitionsMobileLayout> createState() => _CompetitionsMobileLayoutState();
}

class _CompetitionsMobileLayoutState extends State<CompetitionsMobileLayout> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<EditCompetitionBloc>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: _selectedIndex == 0
      ? Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            EditOperationNameRow(
              name: widget.competition.name,
              onEditName: (value) => bloc.add(EditCompetitionEvents.changeCompetitionName(value: value))
            ),
            const Divider(),
            CheckboxListTile(
              contentPadding: const EdgeInsets.all(0),
              title: const Text("Сюжетные соревнования?"),
              value: widget.competition.hasPlot,
              onChanged: (newValue) => bloc.add(EditCompetitionEvents.changeHasPlot(newValue: newValue!))
            ),
            if (widget.competition.judicialCode != null)
              const Divider(),
            if (widget.competition.judicialCode != null)
              JudicialAccessCode(code: widget.competition.judicialCode!),
            if (widget.competition.teamClasses.length < 2)
              const Divider(),
            if (widget.competition.teamClasses.length < 2)
              CheckboxListTile(
                contentPadding: const EdgeInsets.all(0),
                title: const Text('Разрешить не вводить код доступа'),
                value: widget.competition.enterWithoutTeamAccessCode,
                onChanged: (value) {

                }
              ),
            Flexible(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: TeamClassesList(
                  teamClasses: widget.competition.teamClasses,
                  enterWithoutTeamAccessCode: widget.competition.enterWithoutTeamAccessCode,
                ),
              ),
            )
          ],
        ),
      )
      : widget.competition.teamClasses.isEmpty
        ? const Center(child: Text("Пока классы участников не добавлены, упражнения не создать"))
        : Padding(
          padding: const EdgeInsets.all(10.0),
          child: TasksTable(competition: widget.competition),
        ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.red[300],
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Название и классы'
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.task_rounded),
            label: 'Задания'
          ),
        ],
        onTap: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }
}