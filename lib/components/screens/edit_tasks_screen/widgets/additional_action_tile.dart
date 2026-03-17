import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/action/action_model.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';

class AdditionalActionTile extends StatefulWidget {
  final ActionModel action;
  final int taskID;

  const AdditionalActionTile({
    super.key,
    required this.action,
    required this.taskID
  });

  @override
  State<AdditionalActionTile> createState() => _AdditionalActionTileState();
}

class _AdditionalActionTileState extends State<AdditionalActionTile> {
  bool _isEditing = false;
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final data = EditTaskInherited.of(context)!;
    return ListTile(
      contentPadding: const EdgeInsets.all(0),
      leading: IconButton(
        tooltip: _isEditing ? 'Сохранить' : 'Редактировать',
        onPressed: _isEditing
        ? () {
          data.onEditAction(widget.taskID, widget.action.id, _controller.value.text);
          setState(() => _isEditing = false);
        }
        : () {
          _controller.text = widget.action.name;
          setState(() => _isEditing = true);
        },
        icon: Icon(_isEditing ? Icons.done : Icons.edit)
      ),
      title: _isEditing
      ? TextFormField(
        controller: _controller,
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          labelText: 'Доп. действие'
        ),
      )
      : Text(widget.action.name),
      trailing: IconButton(
        tooltip: 'Удалить',
        onPressed: () => data.onDeleteAction(widget.taskID, widget.action.id),
        icon: const Icon(Icons.delete, color: Colors.red)
      ),
    );
  }
}