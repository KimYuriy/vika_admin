import 'dart:math';

import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/prev_task/prev_task_model.dart';
import 'package:vika_lib/vika_lib.dart';

class TaskUtils {
  static List<PreviousTaskModel> getPossiblePreviousTasks({required List<TaskModel> allTasks, required int taskID}) {
    return [...allTasks]
        .where((item) => item.id != taskID && item.name != null && item.serialNumber != null)
        .map((item) => PreviousTaskModel(
          id: item.id,
          name: item.name!,
          serialNumber: item.serialNumber!
        ))
        .toList();
  }

  static List<PreviousTaskModel> getSelectedPreviousTasks({required List<TaskModel> allTasks, required List<int> previousTasksIDs}) {
    return allTasks
        .where((item) => previousTasksIDs.contains(item.id))
        .map((item) => PreviousTaskModel(
          id: item.id,
          name: item.name!,
          serialNumber: item.serialNumber!
        ))
        .toList();
  }

  static List<ActionModel> getPossibleConditions({required List<TaskModel> allTasks, required List<int> previousTasksIDs}) {
    final List<ActionModel> allActions = [];

    void processTask({required int id}) {
      final task = allTasks.where((task) => task.id == id).firstOrNull;
      if (task == null) return;
      final actions = task.actions.map((item) => ActionModel(id: item.id, name: item.name)).toList();
      allActions.addAll(actions);
      for (final pid in task.previousTasksIDs) {
        processTask(id: pid);
      }
    }

    for (final id in previousTasksIDs) {
      processTask(id: id);
    }

    return allActions.toSet().toList();
  }

  static List<TaskModel> sortBySerialNumber({required List<TaskModel> allTasks}) {
    // Вспомогательная функция: парсит serialNumber в список целых чисел
    List<int> parse(String? serial) {
      if (serial == null || serial.trim().isEmpty) return [999999];

      // Заменяем запятые на точки и разбиваем
      final parts = serial.replaceAll(',', '.').split('.');

      final result = <int>[];
      for (final part in parts) {
        if (part.isEmpty) continue;
        final num = int.tryParse(part);
        if (num == null || num < 0) return [999999]; // Невалидное значение — в конец
        result.add(num);
      }
      return result.isEmpty ? [999999] : result;
    }

    // Сравнение двух списков номеров
    int compare(List<int> a, List<int> b) {
      final len = max(a.length, b.length);
      for (int i = 0; i < len; i++) {
        final partA = i < a.length ? a[i] : 0;
        final partB = i < b.length ? b[i] : 0;
        if (partA != partB) {
          return partA.compareTo(partB);
        }
      }
      return 0;
    }

    // Создаём копию списка и сортируем
    return List<TaskModel>.from(allTasks)
      ..sort((a, b) {
        final aKey = parse(a.serialNumber);
        final bKey = parse(b.serialNumber);
        return compare(aKey, bKey);
      });
  }
}
