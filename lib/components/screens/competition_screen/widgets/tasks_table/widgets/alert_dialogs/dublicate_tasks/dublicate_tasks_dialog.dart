import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vika_admin/components/core/widgets/custom_button/cancel_button.dart';
import 'package:vika_admin/components/core/widgets/custom_button/parent/positive_button.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/bloc/edit_competition/edit_competition_bloc.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/tasks_table/widgets/alert_dialogs/dublicate_tasks/bloc/dublicate_tasks_bloc.dart';

class DublicateTaskDialog extends StatelessWidget {
  const DublicateTaskDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<DublicateTasksBloc>();
    return BlocBuilder<DublicateTasksBloc, DublicateTasksStates>(
      builder: (context, state) => state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        dataUpdated: (tasks, teamClasses, newTeamClasses) {
          final controller = TextEditingController();
          return AlertDialog(
            title: const Text("Выберите классы участников или создайте новый"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  contentPadding: const EdgeInsets.all(0),
                  title: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      labelText: "Название класса участников",
                      border: OutlineInputBorder()
                    ),
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      if (controller.value.text.isNotEmpty) {
                        bloc.add(DublicateTasksEvents.addNewTeamClass(className: controller.value.text));
                      }
                    },
                    icon: const Icon(Icons.add)
                  )
                ),
                ...newTeamClasses.map((tc) => ListTile(
                  contentPadding: const EdgeInsets.all(0),
                  title: Text(tc.name),
                  trailing: IconButton(
                    onPressed: () => bloc.add(DublicateTasksEvents.deleteNewTeamClass(id: tc.id)),
                    icon: const Icon(Icons.delete, color: Colors.red)
                  )
                )),
                ...List.generate(
                  teamClasses.length,
                  (index) => CheckboxListTile(
                    contentPadding: const EdgeInsets.all(0),
                    title: Text(teamClasses[index].name),
                    value: teamClasses[index].isSelected,
                    onChanged: (newValue) => bloc.add(DublicateTasksEvents.checkTeamClass(id: teamClasses[index].id, newValue: newValue!))
                  )
                )
              ],
            ),
            actions: [
              const CancelButton(),
              PositiveButton(
                onPressed: () {
                  context.read<EditCompetitionBloc>().add(EditCompetitionEvents.dublicateTasksForClasses(
                    tasks: tasks,
                    selectedTeamClasses: teamClasses.where((item) => item.isSelected).toList(),
                    newTeamClasses: newTeamClasses.map((tc) => tc.name).toList()
                  ));
                  Navigator.pop(context);
                },
                text: 'Дублировать'
              )
            ],
          );
        }
      )
    );
  }
}