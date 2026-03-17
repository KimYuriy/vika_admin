import 'package:flutter/material.dart';

class EditOperationNameRow extends StatefulWidget {
  final String name;
  final void Function(String value) onEditName;
  const EditOperationNameRow({
    super.key,
    required this.name,
    required this.onEditName
  });

  @override
  State<EditOperationNameRow> createState() => _EditOperationNameRowState();
}

class _EditOperationNameRowState extends State<EditOperationNameRow> {
  bool _isEditing = false;

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController(text: widget.name);
    return ListTile(
      contentPadding: const EdgeInsets.all(0),
      leading: _isEditing
      ? IconButton(
        tooltip: 'Отмена',
        onPressed: () => setState(() => _isEditing = false),
        icon: const Icon(Icons.cancel_outlined)
      )
      : null,
      title: _isEditing
      ? TextField(
        autofocus: true,
        controller: nameController,
        decoration: const InputDecoration(
          labelText: "Название соревнований",
          border: OutlineInputBorder()
        ),
      )
      : Text(
        widget.name.isNotEmpty? widget.name : "Название соревнований не указано",
        style: const TextStyle(
          fontSize: 20
        ),
      ),
      trailing: _isEditing
      ? IconButton(
        tooltip: 'Сохранить',
        onPressed: () {
          widget.onEditName(nameController.value.text);
          setState(() => _isEditing = false);
        },
        icon: const Icon(Icons.done)
      )
      : IconButton(
        tooltip: 'Редактировать',
        onPressed: () => setState(() => _isEditing = true),
        icon: const Icon(Icons.edit)
      )
    );
  }
}