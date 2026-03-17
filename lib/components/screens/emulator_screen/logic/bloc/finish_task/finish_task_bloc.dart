import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/condition/condition_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/task_model.dart';

part 'finish_task_events.dart';
part 'finish_task_states.dart';
part 'finish_task_bloc.freezed.dart';

class FinishTaskBloc extends Bloc<FinishTaskEvents, FinishTaskStates> {
  List<ConditionModel> actions = [];
  late TaskModel task;

  FinishTaskBloc(): super(const FinishTaskStates.loading()) {
    on<FinishTaskEvents>((event, emit) async {
      await event.when(
        setCurrentTask: (currentTask, passedActions) => _setCurrentTask(currentTask: currentTask, passedActions: passedActions, emit: emit),
        clickAction: (id, newValue) => _clickAction(id: id, newValue: newValue, emit: emit),
        checkPassCode: (passCode) => _checkPassCode(passCode: passCode, emit: emit)
      );
    });
  }
  
  _setCurrentTask({ required TaskModel currentTask, List<ConditionModel>? passedActions, required Emitter<FinishTaskStates> emit }) {
    task = currentTask;
    actions = passedActions ?? task.actions.map((action) => ConditionModel(
      id: action.id,
      name: action.name
    )).toList();
    emit(FinishTaskStates.dataUpdated(passedActions: actions, currentTask: task));
  }
  
  _clickAction({required int id, required bool newValue, required Emitter<FinishTaskStates> emit}) {
    final updatedPassedActions = [...actions];
    final index = updatedPassedActions.indexWhere((item) => item.id == id);
    updatedPassedActions[index] = updatedPassedActions[index].copyWith(passed: newValue);
    actions = updatedPassedActions;
    emit(FinishTaskStates.dataUpdated(passedActions: updatedPassedActions, currentTask: task));
  }
  
  _checkPassCode({required String passCode, required Emitter<FinishTaskStates> emit}) {
    emit(passCode == task.passCode
      ? FinishTaskStates.passCodeChecked(currentTask: task, passedActions: actions)
      : FinishTaskStates.passCodeFailed(currentTask: task, passedActions: actions)
    );
  }
}