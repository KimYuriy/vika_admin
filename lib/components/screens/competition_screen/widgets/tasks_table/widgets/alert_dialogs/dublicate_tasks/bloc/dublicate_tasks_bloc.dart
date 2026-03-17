import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/task_model.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/tasks_table/widgets/alert_dialogs/dublicate_tasks/data/team_class_min.dart';
import 'package:vika_admin/components/core/utils/general_utils.dart';

part 'dublicate_tasks_events.dart';
part 'dublicate_tasks_states.dart';
part 'dublicate_tasks_bloc.freezed.dart';

class DublicateTasksBloc extends Bloc<DublicateTasksEvents, DublicateTasksStates> {
  List<TaskModel> _allTasks = [];
  List<TeamClassMin> _allTeams = [];
  List<TeamClassMin> _newTeamClasses = [];

  DublicateTasksBloc(): super(const DublicateTasksStates.loading()) {
    on<DublicateTasksEvents>((event, emit) {
      event.when(
        setData: (tasks, teamClasses) => _setData(tasks: tasks, teamClasses: teamClasses, emit: emit),
        checkTeamClass: (id, newValue) => _checkTeamClass(id: id, newValue: newValue, emit: emit),
        addNewTeamClass: (className) => _addNewTeamClass(className: className, emit: emit),
        deleteNewTeamClass: (id) => _deleteNewTeamClass(id: id, emit: emit),
        resetData: () => _resetData()
      );
    });
  }
  
  _setData({required List<TaskModel> tasks, required List<TeamClassMin> teamClasses, required Emitter<DublicateTasksStates> emit}) {
    _allTasks = [...tasks];
    _allTeams = [...teamClasses];
    emit(DublicateTasksStates.dataUpdated(
      tasks: _allTasks,
      teamClasses: _allTeams,
      newTeamClasses: _newTeamClasses
    ));
  }
  
  _checkTeamClass({required int id, required bool newValue, required Emitter<DublicateTasksStates> emit}) {
    final updatedTeams = [..._allTeams];
    final index = updatedTeams.indexWhere((item) => item.id == id);
    updatedTeams[index] = updatedTeams[index].copyWith(isSelected: newValue);
    _allTeams = updatedTeams;
    emit(DublicateTasksStates.dataUpdated(
      tasks: _allTasks,
      teamClasses: _allTeams,
      newTeamClasses: _newTeamClasses
    ));
  }
  
  _addNewTeamClass({required String className, required Emitter<DublicateTasksStates> emit}) {
    _newTeamClasses = [..._newTeamClasses, TeamClassMin(
      id: GeneralUtils.generateID(),
      name: className
    )];
    emit(DublicateTasksStates.dataUpdated(
      tasks: _allTasks,
      teamClasses: _allTeams,
      newTeamClasses: _newTeamClasses
    ));
  }

  _deleteNewTeamClass({required int id, required Emitter<DublicateTasksStates> emit}) {
    _newTeamClasses = [..._newTeamClasses]..removeWhere((team) => team.id == id);
    emit(DublicateTasksStates.dataUpdated(
      tasks: _allTasks,
      teamClasses: _allTeams,
      newTeamClasses: _newTeamClasses
    ));
  }

  _resetData() {
  _allTasks = [];
  _allTeams = [];
  _newTeamClasses = [];
  }
}