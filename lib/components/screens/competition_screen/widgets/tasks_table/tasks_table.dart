import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/bloc/edit_competition/edit_competition_bloc.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/bloc/competition_screen/competition_screen_bloc.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/competition_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/task_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/stage_data/stage_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/team_class_model.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/common/warning_alert.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/tasks_table/args_data/args_data.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/tasks_table/widgets/alert_dialogs/dublicate_tasks/bloc/dublicate_tasks_bloc.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/tasks_table/widgets/alert_dialogs/dublicate_tasks/data/team_class_min.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/tasks_table/widgets/alert_dialogs/dublicate_tasks/dublicate_tasks_dialog.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/tasks_table/widgets/task_info/task_info.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/edit_tasks_screen.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/logic/bloc/edit_tasks/edit_tasks_bloc.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/graph/tasks_graph_view.dart';
import 'package:vika_admin/components/screens/emulator_screen/emulator_screen.dart';
import 'package:vika_admin/components/screens/emulator_screen/logic/bloc/emulator_screen/emulator_screen_bloc.dart';
import 'package:vika_admin/components/screens/emulator_screen/logic/data/emulator_screen_arguments.dart';

class TasksTable extends StatefulWidget {
  final CompetitionModel competition;

  const TasksTable({
    super.key,
    required this.competition
  });

  @override
  State<TasksTable> createState() => _TasksTableState();
}

class _TasksTableState extends State<TasksTable> {
  List<StageModel> _groupTasksByLocation({ required List<TaskModel> tasks }) {
    String replaceCyrillicLetter(String? input) {
      if (input == null || input.isEmpty) {
        return '';
      }
      // Регулярное выражение для проверки паттерна: одна буква, за которой следуют цифры
      final regex = RegExp(r'^[а-яА-Яa-zA-Z]\d+$');
      if (!regex.hasMatch(input)) {
        return input;
      }
      
      final firstChar = input[0];
      
      final Map<String, String> cyrillicToLatin = {
        'А': 'A', 'В': 'B', 'С': 'C', 'Е': 'E', 'Н': 'H', 'К': 'K', 'М': 'M', 'О': 'O', 'Р': 'P', 'Т': 'T', 'Х': 'X', 'а': 'a', 'с': 'c', 'е': 'e', 'к': 'k', 'о': 'o', 'р': 'p', 'х': 'x',
      };
      if (cyrillicToLatin.containsKey(firstChar)) {
        return cyrillicToLatin[firstChar]! + input.substring(1);
      }
      return input;
    }

    final Map<String, List<TaskModel>> groupedTasks = {};
    for (final task in tasks) {
      final updatedLocation = replaceCyrillicLetter(task.location);
      if (groupedTasks.containsKey(updatedLocation)) {
        groupedTasks[updatedLocation]!.add(task);
      } else {
        groupedTasks[updatedLocation] = [task];
      }
    }
    return groupedTasks.entries.map((entry) => StageModel(
      location: entry.key,
      tasksForStage: entry.value,
    )).toList();
  }

  void onEditClicked({
    required BuildContext context,
    required List<TeamClassModel> teamClasses,
    int? taskID,
  }) {
    final bloc = context.read<EditTasksBloc>();
    bloc.add(EditTasksEvents.setData(tasks: teamClasses[currentIndex].tasks));
    Navigator.pushNamed(context, EditTasksScreen.route, arguments: EditTaskScreenArguments(
      className: teamClasses[currentIndex].name,
      teamClassID: teamClasses[currentIndex].id,
      hasPlot: widget.competition.hasPlot,
      taskID: taskID
    )).then((_) {
      bloc.add(const EditTasksEvents.clearData());
      }
    );
  }

  int currentIndex = 0;
  bool _graphVisible = false;
  
  @override
  Widget build(BuildContext context) {
    final teamClasses = widget.competition.teamClasses;
    if (currentIndex > teamClasses.length - 1) {
      currentIndex = teamClasses.length - 1;
    }
    final stages = _groupTasksByLocation(tasks: teamClasses[currentIndex].tasks);

    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.all(0),
          leading: const Text(
            'Задания для класса',
            style: TextStyle(fontSize: 20),
          ),
          title: DropdownButton(
            value: teamClasses[currentIndex].id,
            items: teamClasses.map((e) => DropdownMenuItem(
              value: e.id,
              child: Text(e.name),
            )).toList(),
            onChanged: teamClasses.length > 1
            ? (newID) {
              final index = teamClasses.indexWhere((teamClass) => teamClass.id == newID);
              setState(() => currentIndex = index);
            }
            : null
          ),
          trailing: PopupMenuButton(
                tooltip: "Открыть меню",
                elevation: 8,
                itemBuilder: (context) => [
                  PopupMenuItem(
                    onTap: () {
                      onEditClicked(
                        context: context,
                        teamClasses: teamClasses
                      );
                      // final bloc = context.read<EditTasksBloc>();
                      // bloc.add(EditTasksEvents.setData(tasks: teamClasses[currentIndex].tasks));
                      // Navigator.pushNamed(context, EditTasksScreen.route, arguments: EditTaskScreenArguments(
                      //   className: teamClasses[currentIndex].name,
                      //   teamClassID: teamClasses[currentIndex].id,
                      //   hasPlot: widget.competition.hasPlot
                      // )).then((_) {
                      //   bloc.add(const EditTasksEvents.clearData());
                      //   }
                      // );
                    },
                    child: const ListTile(
                      leading: Icon(Icons.edit_note),
                      title: Text("Редактировать задания")
                    )
                  ),
                  if (teamClasses[currentIndex].tasks.isNotEmpty)
                    PopupMenuItem(
                      onTap: () {
                        context.read<DublicateTasksBloc>().add(DublicateTasksEvents.setData(
                          tasks: teamClasses[currentIndex].tasks,
                          teamClasses: teamClasses
                            .where((team) => team.id != teamClasses[currentIndex].id)
                            .map((team) => TeamClassMin(id: team.id, name: team.name))
                            .toList()
                        ));
                        showDialog(
                          context: context,
                          builder: (context) => const DublicateTaskDialog()
                        ).whenComplete(() => context.read<DublicateTasksBloc>().add(const DublicateTasksEvents.resetData()));
                      },
                      child: const ListTile(
                        leading: Icon(Icons.copy_outlined),
                        title: Text("Дублировать задания")
                      )
                    ),
                  if (widget.competition.hasPlot && teamClasses[currentIndex].tasks.isNotEmpty)
                    PopupMenuItem(
                      onTap: () {
                        context.read<EmulatorScreenBloc>().add(EmulatorScreenEvents.setCompetition(tasks: teamClasses[currentIndex].tasks));
                        Navigator.pushNamed(
                          context,
                          EmulatorScreen.route,
                          arguments: EmulatorScreenArguments(
                            className: teamClasses[currentIndex].name,
                            tasks: teamClasses[currentIndex].tasks
                          )
                        );
                      },
                      child: const ListTile(
                          leading: Icon(Icons.phone_android_sharp),
                          title: Text("Запустить эмулятор")
                      )
                    ),
                  if (teamClasses[currentIndex].tasks.isNotEmpty)
                    PopupMenuItem(
                      onTap: () {
                        context.read<OperationScreenBloc>().add(CompetitionScreenEvents.createTeamClassPDF(
                          allTasks: teamClasses[currentIndex].tasks,
                          teamClassName: teamClasses[currentIndex].name,
                          competitionName: widget.competition.name
                        ));
                      },
                      child: const ListTile(
                        leading: Icon(Icons.file_open_outlined),
                        title: Text("Экспортировать в .pdf")
                       )
                    ),
                  if (teamClasses[currentIndex].tasks.isNotEmpty)
                    PopupMenuItem(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => warningAlertDialog(
                            context: context,
                            titleText: "Вы действительно хотите удалить все задания для класса \"${teamClasses[currentIndex].name}\"?",
                            onSubmit: () => context.read<EditCompetitionBloc>().add(EditCompetitionEvents.clearTasks(classID: teamClasses[currentIndex].id))
                          ),
                        );
                      },
                      child: const ListTile(
                        leading: Icon(Icons.delete_forever),
                        title: Text("Очистить")
                      )
                    ),
                ],
              ),
        ),
        if (widget.competition.hasPlot)
          SwitchListTile(
            contentPadding: const EdgeInsets.all(0),
            title: const Text('Граф упражнений'),
            value: _graphVisible,
            onChanged: (value) => setState(() => _graphVisible = !_graphVisible)
          ),
        Expanded(
          child: _graphVisible
          ? TasksGraphView(
            tasks: stages
              .expand((item) => item.tasksForStage)
              .toList(),
          )
          : ListView.separated(
            separatorBuilder: (_, __) => const Divider(thickness: 2),
            itemCount: stages.length,
            itemBuilder: (_, index) => ListTile(
              minLeadingWidth: 50,
              leading: Text(
                stages[index].location.isNotEmpty ? stages[index].location : 'ФИНАЛ',
                style: const TextStyle(fontSize: 15),
              ),
              title: ListView.separated(
                shrinkWrap: true,
                itemBuilder: (_, index2) => TaskInfo(
                  task: stages[index].tasksForStage[index2],
                  allTasks: teamClasses[currentIndex].tasks,
                  teamClassName: teamClasses[currentIndex].name,
                  hasPlot: widget.competition.hasPlot,
                  competitionName: widget.competition.name,
                  onEditClicked: (id) {
                    onEditClicked(
                      context: context,
                      teamClasses: teamClasses,
                      taskID: id
                    );
                  },
                ),
                separatorBuilder: (_, __) => const Divider(),
                itemCount: stages[index].tasksForStage.length
              )
            )
          ),
        )
      ],
    );
  }
}