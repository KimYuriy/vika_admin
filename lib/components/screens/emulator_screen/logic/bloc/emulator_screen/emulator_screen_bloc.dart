import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/condition/condition_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/task_model.dart';

part 'emulator_screen_events.dart';
part 'emulator_screen_states.dart';
part 'emulator_screen_bloc.freezed.dart';

class EmulatorScreenBloc extends Bloc<EmulatorScreenEvents, EmulatorScreenStates> {
  late List<TaskModel> _tasks;
  final List<ConditionModel> _passedActions = [];

  EmulatorScreenBloc(): super(const EmulatorScreenStates.loading()) {
    on<EmulatorScreenEvents>((event, emit) async {
      await event.when(
        setCompetition: (tasks) => _setCompetition(tasks: tasks, emit: emit),
        loadTask: (newTask) => _loadTask(newTask: newTask, emit: emit),
        finishCurrentTask: (currentTask, passedActions) => _finishTask(currentTask: currentTask, passedActions: passedActions, emit: emit),
      );
    });
  }
  
  _setCompetition({required List<TaskModel> tasks, required Emitter<EmulatorScreenStates> emit}) {
    emit(const EmulatorScreenStates.searchingNext());
    _passedActions.clear();
    _tasks = tasks;
    final task = _tasks.firstWhere((task) => task.previousTasksIDs.isEmpty);
    emit(EmulatorScreenStates.loaded(task: task));
  }
  
  _loadTask({required TaskModel newTask, required Emitter<EmulatorScreenStates> emit}) {
    emit(EmulatorScreenStates.loaded(task: newTask));
  }
  
  _finishTask({required TaskModel currentTask, required List<ConditionModel> passedActions, required Emitter<EmulatorScreenStates> emit}) {
    final newTask = findNextTask(currentTask: currentTask, newPassedActions: passedActions);
    emit(newTask != null ? EmulatorScreenStates.loaded(task: newTask) : EmulatorScreenStates.errorLoading(task: currentTask));
  }

  TaskModel? findNextTask({ required TaskModel currentTask, required List<ConditionModel> newPassedActions }) {
    TaskModel? getBestMatchingTaskForAllCondsRequiredTrue(List<TaskModel> tasks, List<ConditionModel> passedActions) {
      for (final task in tasks) {
        if (task.conditions.isEmpty) {
          continue;
        }
        if (task.conditions.every((condition) => passedActions.any((action) => action.name == condition.name && action.passed == condition.passed))) {
          return task;
        }
      }
      return null;
    }

    TaskModel? getBestMatchingTask(List<TaskModel> tasks, List<ConditionModel> passedActions) {
      TaskModel? bestMatch;
      int maxMatches = 0;
      for (final task in tasks) {
        if (task.conditions.isEmpty) {
          continue;
        }
        int matchesCount = 0;
        for (final condition in task.conditions) {
          if (passedActions.any((action) => action.name == condition.name && action.passed == condition.passed)) {
            matchesCount++;
          }
        }
        if (matchesCount > maxMatches) {
          maxMatches = matchesCount;
          bestMatch = task;
        }
      }
      return bestMatch;
    }

    TaskModel? foundTask;

    final filteredTasks = _tasks.where((task) {
      if (task.previousTasksIDs.isEmpty) return false;
      return task.previousTasksIDs.contains(currentTask.id);
    }).toList();

    _passedActions.addAll(newPassedActions);

    if (filteredTasks.length == 1) {
      foundTask = filteredTasks.first;
      return foundTask;
    }

    final tasksWithAllCondsRequiredTrue = filteredTasks.where((task) => task.allConditionsRequired).toList();
    final tasksWithAllCondsRequiredFalse = filteredTasks.where((task) => !task.allConditionsRequired).toList();

    foundTask = getBestMatchingTaskForAllCondsRequiredTrue(tasksWithAllCondsRequiredTrue, _passedActions);

    foundTask ??= getBestMatchingTask(tasksWithAllCondsRequiredFalse, _passedActions);

    foundTask ??= getBestMatchingTask(filteredTasks, _passedActions);

    if (foundTask == null) {
      final emptyCondTasks = filteredTasks.where((nTask) => nTask.conditions.isEmpty).toList();
      foundTask = emptyCondTasks.isNotEmpty
        ? emptyCondTasks.first
        : filteredTasks.first;
    }
    return foundTask;
  }
}