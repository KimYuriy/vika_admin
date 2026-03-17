import 'dart:math' as math;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vika_admin/components/core/utils/task_utils.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/competition_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/task_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/team_class_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/location_code_manager/location_code_manager.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/tasks_table/widgets/alert_dialogs/dublicate_tasks/data/team_class_min.dart';
import 'package:vika_admin/components/core/utils/general_utils.dart';

part 'edit_competition_events.dart';
part 'edit_competition_states.dart';
part 'edit_competition_bloc.freezed.dart';

class EditCompetitionBloc extends Bloc<EditCompetitionEvents, EditCompetitionStates> {
  late CompetitionModel _competition;
  List<int> _generatedTeamCodes = [], _generatedTeamClassedIDs = [];
  final locationManager = LocationCodeManager();

  final _accessCodeLength = 6;

  EditCompetitionBloc(): super(const EditCompetitionStates.initialState()) {
    on<EditCompetitionEvents>((event, emit) async {
      await event.when(
        setCompetitionModel: (data) => _setCompetitionModel(emit: emit, data: data),
        clearCompetitionModel: () => _clearCompetitionModel(),
        changeCompetitionName: (value) => _changeCompetitionName(value: value, emit: emit),
        changeJudicialCode: (code) => _changeJudicialCode(code: code, emit: emit),
        changeHasPlot: (newValue) => _changeHasPlot(hasPlot: newValue, emit: emit),
        changeEnterWithoutAccessCode: (value) => _changeEnterWithoutAccessCode(enterWithoutAccessCode: value, emit: emit),
        addTeamClass: (className) => _addTeamClass(className: className, emit: emit),
        deleteTeamClass: (id) => _deleteTeamClass(classID: id, emit: emit),
        clearTeamClasses: () => _clearTeamClasses(emit: emit),
        editTeamClass: (value, accessCode, id) => _editTeamClass(name: value, code: accessCode, classID: id, emit: emit),
        addMultipleTasks: (classID, tasks) => _addMultipleTasks(classID: classID, tasks: tasks, emit: emit),
        clearTasks: (classID) => _clearTasks(classID: classID, emit: emit),
        deleteTask: (classID, id) => _deleteTask(classID: classID, taskID: id, emit: emit),
        dublicateTasksForClasses: (tasks, selectedTeamClasses, newTeamClasses) => _dublicateTasksForClasses(tasks: tasks, selectedTeamClasses: selectedTeamClasses, newTeamClasses: newTeamClasses, emit: emit),
      );
    });
  }

  /// Метод загрузки данных. Срабатывает при старте приложения
  _setCompetitionModel({ required Emitter<EditCompetitionStates> emit, CompetitionModel? data }) async {
    emit(const EditCompetitionStates.loading());
    _competition = data ?? CompetitionModel(id: GeneralUtils.generateID());
    _setAllAccessCodes();
    _setAllIDs();
    _setAllPassCodes();
    emit(EditCompetitionStates.dataLoaded(competition: _competition));
  }

  _clearCompetitionModel() {
    _competition = CompetitionModel(id: GeneralUtils.generateID());
    _generatedTeamClassedIDs = [];
    _generatedTeamCodes = [];
    locationManager.clear();
  }

  _changeCompetitionName({ required String value, required Emitter<EditCompetitionStates> emit }) async {
    _competition = _competition.copyWith(name: value);
    emit(EditCompetitionStates.dataLoaded(competition: _competition));
  }

  _changeHasPlot({ required bool hasPlot, required Emitter<EditCompetitionStates> emit }) async {
    _competition = _competition.copyWith(hasPlot: hasPlot);
    if (!hasPlot) {
      final updatedTeamClasses = _competition.teamClasses.map((teamClass) {
        final updatedTasks = teamClass.tasks.map((task) => task.copyWith(
          previousTasksIDs: [],
          actions: [],
          conditions: [],
          allConditionsRequired: false
        )).toList();
        return teamClass.copyWith(tasks: updatedTasks);
      }).toList();
      _competition = _competition.copyWith(
        teamClasses: updatedTeamClasses,
        judicialCode: null
      );
    } else {
      _competition = _competition.copyWith(judicialCode: int.parse(_generateNewAccessCode(length: 6)));
    }
    emit(EditCompetitionStates.dataLoaded(competition: _competition));
  }

  /// Метод добавления класса команд в массив
  _addTeamClass({ required String className, required Emitter<EditCompetitionStates> emit }) async {
    final updatedTeamClasses = [..._competition.teamClasses, TeamClassModel(
      id: GeneralUtils.generateID(),
      name: className,
      accessCode: _generateNewAccessCode(length: _accessCodeLength),
      tasks: []
    )];
    _competition = _competition.copyWith(teamClasses: updatedTeamClasses);

    if (_competition.hasPlot && _competition.judicialCode == null) {
      _competition = _competition.copyWith(judicialCode: int.parse(_generateNewAccessCode(length: 6)));
    }

    emit(EditCompetitionStates.dataLoaded(competition: _competition));
  }

  /// Метод удаления класса команд из массива
  _deleteTeamClass({ required int classID, required Emitter<EditCompetitionStates> emit }) async {
    final teamClass = _competition.teamClasses.firstWhere((item) => item.id == classID);
    
    _generatedTeamClassedIDs.remove(teamClass.id);
    _generatedTeamCodes.remove(int.parse(teamClass.accessCode));
    _competition = _competition.copyWith(
      teamClasses: [..._competition.teamClasses]..remove(teamClass),
    );
    emit(EditCompetitionStates.dataLoaded(competition: _competition));
  }

  /// Метод очистки добавленных классов
  _clearTeamClasses({ required Emitter<EditCompetitionStates> emit }) async {
    _competition = _competition.copyWith(teamClasses: []);
    _generatedTeamCodes.clear();
    _generatedTeamClassedIDs.clear();
    emit(EditCompetitionStates.dataLoaded(competition: _competition));
  }

  /// Метод изменения названия класса команд
  _editTeamClass({ required int classID, required String name, required String code, required Emitter<EditCompetitionStates> emit }) async {
    final updatedTeams = [..._competition.teamClasses];
    final index = updatedTeams.indexWhere((item) => item.id == classID);
    updatedTeams[index] = updatedTeams[index].copyWith(
      name: name,
      accessCode: code
    );
    _competition = _competition.copyWith(teamClasses: updatedTeams);
    emit(EditCompetitionStates.dataLoaded(competition: _competition));
  }

  _addMultipleTasks({required int classID, required List<TaskModel> tasks, required Emitter<EditCompetitionStates> emit}) {
    final updatedTasks = tasks
      .map((task) => task.copyWith(
        passCode: (task.passCode == null || task.passCode!.isEmpty) ? locationManager.getOrGenerateCode(location: task.location) : task.passCode,
      ))
      .toList();
    final updatedTeams = [..._competition.teamClasses];
    final index = updatedTeams.indexWhere((item) => item.id == classID);
    updatedTeams[index] = updatedTeams[index].copyWith(tasks: TaskUtils.sortBySerialNumber(allTasks: updatedTasks));
    _competition = _competition.copyWith(teamClasses: updatedTeams);
    emit(EditCompetitionStates.dataLoaded(competition: _competition));
  }

  /// Метод очистки всех заданий у выбранного класса
  _clearTasks({required int classID, required Emitter<EditCompetitionStates> emit }) async {
    final updatedTeams = [..._competition.teamClasses];
    final index = updatedTeams.indexWhere((item) => item.id == classID);
    updatedTeams[index] = updatedTeams[index].copyWith(tasks: []);
    _competition = _competition.copyWith(teamClasses: updatedTeams);
    emit(EditCompetitionStates.dataLoaded(competition: _competition));
  }

  _deleteTask({required int classID, required int taskID, required Emitter<EditCompetitionStates> emit }) async {
    final updatedTeams = [..._competition.teamClasses];
    final teamIndex = updatedTeams.indexWhere((item) => item.id == classID);
    final updatedTasks = [...updatedTeams[teamIndex].tasks];
    final taskIndex = updatedTasks.indexWhere((item) => item.id == taskID);
    final unusedActionsIDs = updatedTasks[taskIndex].actions.map((action) => action.id).toList();
    updatedTeams[teamIndex] = updatedTeams[teamIndex].copyWith(tasks: TaskUtils.sortBySerialNumber(allTasks: updatedTasks..removeWhere((item) => item.id == taskID)));
    _competition = _competition.copyWith(teamClasses: updatedTeams);

    _deleteUnusedConditions(classID: classID, unusedActionsIDs: unusedActionsIDs);
    _removeTaskIdFromPrevTasks(classID: classID, id: taskID);

    emit(EditCompetitionStates.dataLoaded(competition: _competition));
  }

  _dublicateTasksForClasses({required List<TaskModel> tasks, required List<TeamClassMin> selectedTeamClasses, required List<String> newTeamClasses, required Emitter<EditCompetitionStates> emit}) async {
    for (final selectedClass in selectedTeamClasses) {
      var existingClass = _competition.teamClasses.firstWhere((teamClass) => teamClass.id == selectedClass.id);
      existingClass = existingClass.copyWith(tasks: [...tasks]);
      _competition = _competition.copyWith(
        teamClasses: _competition.teamClasses.map((teamClass) => teamClass.id == existingClass.id ? existingClass : teamClass).toList(),
      );
    }

    if (newTeamClasses.isNotEmpty) {
      final newClasses = newTeamClasses.map((className) => TeamClassModel(
        id: GeneralUtils.generateID(),
        name: className,
        accessCode: _generateNewAccessCode(length: _accessCodeLength),
        tasks: [...tasks],
      )).toList();
      _competition = _competition.copyWith(
        teamClasses: [..._competition.teamClasses, ...newClasses],
      );
    }
    emit(EditCompetitionStates.dataLoaded(competition: _competition));
  }

  /// Метод генерации кода доступа
  String _generateNewAccessCode({ required int length }) {
    int newCode;
    do {
      newCode = math.Random().nextInt(length * 100000) + 100000;
    } while (_generatedTeamCodes.contains(newCode));
    _generatedTeamCodes.add(newCode);
    return newCode.toString();
  }

  /// Метод подгрузки ID всех классов команд из операции
  void _setAllIDs() {
    for (final teamClass in _competition.teamClasses) {
      _generatedTeamClassedIDs.add(teamClass.id);
    }
  }

  /// Метод подгрузки кодов доступа всех классов команд из операции
  void _setAllAccessCodes() {
    for (final teamClass in _competition.teamClasses) {
      _generatedTeamCodes.add(int.parse(teamClass.accessCode));
    }
  }

  void _setAllPassCodes() {
    for (final teamClass in _competition.teamClasses) {
      for (final task in teamClass.tasks) {
        locationManager.addLocation(location: task.location, code: task.passCode);
      }
    }
  }
  
  /// Метод удаления неиспользуемых условий, соответствующих неиспользуемым действиям в предыдущих задачах
  void _deleteUnusedConditions({required int classID, required List<int> unusedActionsIDs }) {
    final updatedTeams = [..._competition.teamClasses];
    final teamIndex = updatedTeams.indexWhere((item) => item.id == classID);
    final updatedTasks = [...updatedTeams[teamIndex].tasks];

    for (final actionID in unusedActionsIDs) {
      for (int i = 0; i < updatedTasks.length; i++) {
        final conditions = [...updatedTasks[i].conditions];
        final conditionsIDs = conditions.map((item) => item.id);
        if (conditionsIDs.contains(actionID)) {
          updatedTasks[i] = updatedTasks[i].copyWith(conditions: conditions..removeWhere((item) => item.id == actionID));
        }
      }
    }

    updatedTeams[teamIndex] = updatedTeams[teamIndex].copyWith(tasks: updatedTasks);
    _competition = _competition.copyWith(teamClasses: updatedTeams);
  }

  /// Метод удаления ID удалённой задачи из массива предыдущих задач в других задачах
  void _removeTaskIdFromPrevTasks({required int classID,  required int id }) {
    final updatedTeams = [..._competition.teamClasses];
    final teamIndex = updatedTeams.indexWhere((item) => item.id == classID);
    final updatedTasks = [...updatedTeams[teamIndex].tasks];

    for (int i = 0; i < updatedTasks.length; i++) {
      if (updatedTasks[i].previousTasksIDs.isEmpty) {
        continue;
      }
      final ids = [...updatedTasks[i].previousTasksIDs];
      if (ids.contains(id)) {
        updatedTasks[i] = updatedTasks[i].copyWith(previousTasksIDs: ids..remove(id));
      }
    }
    updatedTeams[teamIndex] = updatedTeams[teamIndex].copyWith(tasks: updatedTasks);
    _competition = _competition.copyWith(teamClasses: updatedTeams);
  }
  
  _changeJudicialCode({required int code, required Emitter<EditCompetitionStates> emit}) {
    _competition = _competition.copyWith(judicialCode: code);
    emit(EditCompetitionStates.dataLoaded(competition: _competition));
  }

  _changeEnterWithoutAccessCode({required enterWithoutAccessCode, required Emitter<EditCompetitionStates> emit}) {
    _competition = _competition.copyWith(enterWithoutTeamAccessCode: enterWithoutAccessCode);
    emit(EditCompetitionStates.dataLoaded(competition: _competition));
  }
}