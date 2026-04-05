import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/additional_action_tile.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';

class AdditionalActionsSection extends StatefulWidget {
  const AdditionalActionsSection({super.key});

  @override
  State<AdditionalActionsSection> createState() => _AdditionalActionsSectionState();
}

class _AdditionalActionsSectionState extends State<AdditionalActionsSection> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final data = EditTaskInherited.of(context)!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(
          contentPadding: const EdgeInsets.all(0),
          title: TextFormField(
            controller: _controller,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Дополнительные действия',
            ),
          ),
          trailing: IconButton(
            onPressed: () {
              data.onAddAction(data.task.id, _controller.value.text);
              _controller.clear();
            },
            icon: const Icon(Icons.add),
          ),
        ),
        ...data.task.actions.map((item) => AdditionalActionTile(action: item, taskID: data.task.id)),
      ],
    );
  }
}
