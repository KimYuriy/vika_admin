import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/prev_task/prev_task_model.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/previous_task_tile.dart';

class PreviousTasksSection extends StatefulWidget {
  final List<PreviousTaskModel> selectedPrevTasks;

  const PreviousTasksSection({
    super.key,
    required this.selectedPrevTasks,
  });

  @override
  State<PreviousTasksSection> createState() => _PreviousTasksSectionState();
}

class _PreviousTasksSectionState extends State<PreviousTasksSection> {
  final SingleValueDropDownController _controller = SingleValueDropDownController();

  @override
  Widget build(BuildContext context) {
    final data = EditTaskInherited.of(context)!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        DropDownTextField(
          controller: _controller,
          enableSearch: true,
          clearOption: false,
          searchDecoration: const InputDecoration(hintText: 'Вводите название упражения для выбора'),
          textFieldDecoration: const InputDecoration(
            hintText: 'Предыдущие упражнения',
            border: OutlineInputBorder(),
          ),
          dropDownList: data.possiblePreviousTasks
              .map((item) => DropDownValueModel(name: '${item.serialNumber}: ${item.name}', value: item.id))
              .toList(),
          onChanged: (value) {
            if (value is DropDownValueModel) {
              final taskID = value.value as int;
              data.onAddPreviousTask(data.task.id, taskID);
              _controller.clearDropDown();
            }
          },
        ),
        ...widget
            .selectedPrevTasks
            .map((item) => PreviousTaskTile(taskID: data.task.id, previousTask: item)),
      ],
    );
  }
}
