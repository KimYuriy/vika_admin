import 'dart:developer';

import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/action/action_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/prev_task/prev_task_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/task_model.dart';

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
    
    for (final action in allActions) {
      log(action.name);
    }

    return allActions.toSet().toList();
  }

  static List<TaskModel> sortBySerialNumber({required List<TaskModel> allTasks}) {
    final sortedTasks = [...allTasks];

    bool isEndOrInvalid(TaskModel t) {
      final serial = t.serialNumber;
      final isEmptySerial = serial == null || serial.trim().isEmpty;
      final isEnding = (t.isEnding == true);
      return isEmptySerial || isEnding;
    }

    double parseSerial(TaskModel t) {
      final s = t.serialNumber?.trim() ?? '';
      return double.tryParse(s) ?? double.maxFinite;
    }

    sortedTasks.sort((a, b) {
      final aEnd = isEndOrInvalid(a);
      final bEnd = isEndOrInvalid(b);

      if (aEnd && !bEnd) return 1;  // a goes after b
      if (!aEnd && bEnd) return -1; // a goes before b

      if (!aEnd && !bEnd) {
        // Both valid -> sort by numeric serialNumber
        final aNum = parseSerial(a);
        final bNum = parseSerial(b);
        return aNum.compareTo(bNum);
      }

      // Both should go to the end. Provide a deterministic tie-breaker.
      final aNum = parseSerial(a);
      final bNum = parseSerial(b);
      final byNum = aNum.compareTo(bNum);
      if (byNum != 0) return byNum;
      return a.id.compareTo(b.id);
    });

    return sortedTasks;
  }

  //   static List<TaskModel> sortBySerialNumber({required List<TaskModel> allTasks}) {
  //   final sortedTasks = [...allTasks];
  //   sortedTasks.sort((a, b) {
  //     final aNum = double.tryParse(a.serialNumber ?? '') ?? 0;
  //     final bNum = double.tryParse(b.serialNumber ?? '') ?? 0;
  //     return aNum.compareTo(bNum);
  //   });
  //   return sortedTasks;
  // }
}
