import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/start_screen/logic/data/competition_min/competition_min_model.dart';

class AvailableOperation extends StatelessWidget {
  final CompetitionMinModel opsMinData;
  final void Function() onDeletePressed, onEditPressed;

  const AvailableOperation({
    super.key,
    required this.opsMinData,
    required this.onDeletePressed,
    required this.onEditPressed
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.all(0),
      title: Text(opsMinData.name),
      onTap: onEditPressed,
      trailing: IconButton(
        tooltip: 'Удалить',
        onPressed: onDeletePressed,
        icon: const Icon(Icons.delete, color: Colors.red)
      )
    );
  }
}