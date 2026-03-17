import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/action/action_model.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/condition_tile.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/widgets/all_conditions_required_checkbox.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';

class ConditionsSection extends StatefulWidget {
  const ConditionsSection({super.key});

  @override
  State<ConditionsSection> createState() => _ConditionsSectionState();
}

class _ConditionsSectionState extends State<ConditionsSection> {
  final SingleValueDropDownController _controller = SingleValueDropDownController();

  @override
  Widget build(BuildContext context) {
    final data = EditTaskInherited.of(context)!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          contentPadding: const EdgeInsets.all(0),
          title: DropDownTextField(
            controller: _controller,
            enableSearch: true,
            clearOption: false,
            searchDecoration: const InputDecoration(hintText: 'Вводите название условия для выбора'),
            textFieldDecoration: const InputDecoration(
              hintText: 'Условия для получения упражнения',
              border: OutlineInputBorder(),
            ),
            dropDownList: data.possibleConditions
                .map((e) => DropDownValueModel(name: e.name, value: e))
                .toList(),
            onChanged: (value) {
              if (value is DropDownValueModel) {
                final action = value.value as ActionModel;
                data.onAddCondition(data.task.id, action);
                _controller.clearDropDown();
              }
            },
          ),
        ),
        if (data.task.conditions.length > 1)
          const AllConditionsRequiredCheckbox(),
        ...data.task.conditions.map((item) => ConditionTile(condition: item, taskID: data.task.id)),
      ],
    );
  }
}
