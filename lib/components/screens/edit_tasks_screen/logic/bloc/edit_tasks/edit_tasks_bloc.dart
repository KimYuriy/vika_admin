import 'dart:developer';
import 'dart:io';
import 'package:path/path.dart' as path;

import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vika_admin/components/core/utils/task_utils.dart';
import 'package:vika_admin/components/core/utils/general_utils.dart';
import 'package:vika_lib/vika_lib.dart';

part 'edit_tasks_events.dart';
part 'edit_tasks_states.dart';
part 'edit_tasks_bloc.freezed.dart';

class EditTasksBloc extends Bloc<EditTasksEvents, EditTasksStates> {
  
  List<TaskModel> tasks = [];
  int? competitionId;

  EditTasksBloc(): super(const EditTasksStates.loading()) {
    on<EditTasksEvents>((event, emit) async {
      await event.when(
        setData: (tasks) => _setData(newTasks: tasks, emit:  emit),

        addTask: () => _addTask(emit: emit),
        deleteTask: (id) => _deleteTask(id: id, emit: emit),

        changeTaskName: (id, name) => _changeTaskName(id: id, name: name),
        changeSerialNumber: (id, number) => _changeSerialNumber(id: id, number: number),
        changeIsEnding: (id, isEnding) => _changeIsEnding(id: id, isEnding: isEnding, emit: emit),
        changeMainBriefing: (id, briefing) => _changeMainBriefing(id: id, briefing: briefing),
        changeAlternativeBriefing: (id, briefing) => _changeAlternativeBriefing(id: id, briefing: briefing),
        changeFormalBriefing: (id, briefing) => _changeFormalBriefing(id: id, briefing: briefing),
        addHiddenBriefing: (id) => _addHiddenBriefing(id: id, emit: emit),
        deleteHiddenBriefing: (id) => _deleteHiddenBriefing(id: id, emit: emit),
        changeHiddenBriefingText: (id, text) => _changeHiddenBriefingText(id: id, text: text),
        addHiddenImages: (id) => _addHiddenImages(id: id, emit: emit),
        deleteHiddenImage: (taskID, imageID) => _deleteHiddenImage(taskID: taskID, imageID: imageID, emit: emit),
        addHiddenAudios: (id) => _addHiddenAudios(id: id, emit: emit),
        changeHiddenAudioName: (taskID, audioID, name) => _changeHiddenAudioName(taskID: taskID, audioID: audioID, name: name, emit: emit),
        deleteHiddenAudio: (taskID, audioID) => _deleteHiddenAudio(taskID: taskID, audioID: audioID, emit: emit),
        changeEnemyInfo: (id, info) => _changeEnemyInfo(id: id, info: info),
        changeLocation: (id, location) => _changeLocation(id: id, location: location),
        changePassCode: (id, code) => _changePassCode(id: id, code: code),
        allowPassWithoutCode: (id, allow) => _allowPassWithoutCode(id: id, allow: allow, emit: emit),

        addImages: (id) => _addImages(id: id, emit: emit),
        deleteImage: (taskID, imageID) => _deleteImage(taskID: taskID, imageID: imageID, emit: emit),

        addAudios: (id) => _addAudios(id: id, emit: emit),
        deleteAudio: (taskID, audioID) => _deleteAudio(taskID: taskID, audioID: audioID, emit: emit),
        changeAudioName: (taskID, audioID, name) => _changeAudioName(taskID: taskID, audioID: audioID, name: name, emit: emit),

        addPreviousTask: (taskID, prevTaskID) => _addPreviousTask(taskID: taskID, prevTaskID: prevTaskID, emit: emit),
        deletePreviousTask: (taskID, prevTaskID) => _deletePreviousTask(taskID: taskID, prevTaskID: prevTaskID, emit: emit),

        addAction: (id, action) => _addAction(id: id, action: action, emit: emit),
        editAction: (taskID, actionID, action) => _editAction(taskID: taskID, actionID: actionID, action: action, emit: emit),
        deleteAction: (taskID, actionID) => _deleteAction(taskID: taskID, actionID: actionID, emit: emit),

        addConditionFromAction: (id, action) => _addConditionFromAction(id: id, action: action, emit: emit),
        markCondition: (taskID, conditionID, marked) => _markCondition(taskID: taskID, conditionID: conditionID, marked: marked, emit: emit),
        deleteCondition: (taskID, conditionID) => _deleteCondition(taskID: taskID, conditionID: conditionID, emit: emit),
        checkAllConditionsRequired: (id, marked) => _checkAllConditionsRequired(id: id, marked: marked, emit: emit),

        emitCurrentData: (saving) async => emit(EditTasksStates.loaded(tasks: TaskUtils.sortBySerialNumber(allTasks: tasks), saving: saving)),

        clearData: () => _clearData(),
      );
    });
  }
  
  _setData({required List<TaskModel> newTasks, required Emitter<EditTasksStates> emit}) {
    tasks = [...newTasks];
    if (tasks.isEmpty) {
      tasks = [TaskModel(id: GeneralUtils.generateID())];
    }
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: tasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }
  
  _addTask({required Emitter<EditTasksStates> emit}) {
    final updatedTasks = [...tasks, TaskModel(id: GeneralUtils.generateID())];
    tasks = [...updatedTasks];
    emit(EditTasksStates.loaded(tasks: tasks));
  }
  
  _deleteTask({required int id, required Emitter<EditTasksStates> emit}) async {
    for (final task in tasks.where((item) => item.id == id)) {
      await CompetitionMediaStore.instance.deleteTaskFiles(task);
    }
    final updatedTasks = [...tasks]..removeWhere((item) => item.id == id);
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }
  
  _changeTaskName({required int id, required String name}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == id);
    updatedTasks[index] = updatedTasks[index].copyWith(name: name);
    tasks = [...updatedTasks];
  }
  
  _changeSerialNumber({required int id, required String number}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == id);
    updatedTasks[index] = updatedTasks[index].copyWith(serialNumber: number);
    tasks = [...updatedTasks];
  }
  
  _changeIsEnding({required int id, required bool isEnding, required Emitter<EditTasksStates> emit}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == id);
    updatedTasks[index] = updatedTasks[index].copyWith(isEnding: isEnding);
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }
  
  _changeMainBriefing({required int id, required String briefing}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == id);
    updatedTasks[index] = updatedTasks[index].copyWith(mainBriefing: briefing);
    tasks = [...updatedTasks];
  }
  
  _changeAlternativeBriefing({required int id, required String briefing}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == id);
    updatedTasks[index] = updatedTasks[index].copyWith(alternativeBriefing: briefing);
    tasks = [...updatedTasks];
  }
  
  _changeFormalBriefing({required int id, required String briefing}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == id);
    updatedTasks[index] = updatedTasks[index].copyWith(formalBriefing: briefing);
    tasks = [...updatedTasks];
  }

  _addHiddenBriefing({required int id, required Emitter<EditTasksStates> emit}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == id);
    updatedTasks[index] = updatedTasks[index].copyWith(hiddenBriefing: const HiddenBriefingModel());
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }

  _deleteHiddenBriefing({required int id, required Emitter<EditTasksStates> emit}) async {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == id);
    final hidden = updatedTasks[index].hiddenBriefing;
    if (hidden != null) {
      for (final file in [...hidden.images, ...hidden.audios]) {
        await CompetitionMediaStore.instance.deleteFile(file);
      }
    }
    updatedTasks[index] = updatedTasks[index].copyWith(hiddenBriefing: null);
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }

  _changeHiddenBriefingText({required int id, required String text}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == id);
    final hidden = updatedTasks[index].hiddenBriefing;
    if (hidden == null) {
      return;
    }
    updatedTasks[index] = updatedTasks[index].copyWith(hiddenBriefing: hidden.copyWith(text: text));
    tasks = [...updatedTasks];
  }

  _addHiddenImages({required int id, required Emitter<EditTasksStates> emit}) async {
    try {
      const maxImageSize = 2;

      final updatedTasks = [...tasks];
      final index = updatedTasks.indexWhere((item) => item.id == id);
      final hidden = updatedTasks[index].hiddenBriefing;
      if (hidden == null) {
        return;
      }

      final result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: true
      );
      if (result == null || result.files.isEmpty) {
        return;
      }
      List<UploadedFileModel> uploadedImages = [];
      for (final imagePath in result.paths) {
        final imageFile = File(imagePath!);
        if (imageFile.lengthSync() > maxImageSize * 1024 * 1024) {
          continue;
        }
        uploadedImages.add(await _storePickedFile(imageFile, path.basename(imagePath)));
      }
      if (uploadedImages.isNotEmpty) {
        updatedTasks[index] = updatedTasks[index].copyWith(
          hiddenBriefing: hidden.copyWith(images: [...hidden.images, ...uploadedImages])
        );
      }
      tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
      emit(EditTasksStates.loaded(tasks: tasks));
    } catch (e) {
      log("Ошибка чтения файла: $e", name: "EditTasksBloc:_addHiddenImages");
    }
  }

  _deleteHiddenImage({required int taskID, required int imageID, required Emitter<EditTasksStates> emit}) async {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == taskID);
    final hidden = updatedTasks[index].hiddenBriefing;
    if (hidden == null) {
      return;
    }
    for (final file in hidden.images.where((item) => item.id == imageID)) {
      await CompetitionMediaStore.instance.deleteFile(file);
    }
    final images = [...hidden.images]..removeWhere((item) => item.id == imageID);
    updatedTasks[index] = updatedTasks[index].copyWith(hiddenBriefing: hidden.copyWith(images: images));
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }

  _addHiddenAudios({required int id, required Emitter<EditTasksStates> emit}) async {
    try {
      const maxAudioSize = 1;

      final updatedTasks = [...tasks];
      final index = updatedTasks.indexWhere((item) => item.id == id);
      final hidden = updatedTasks[index].hiddenBriefing;
      if (hidden == null) {
        return;
      }

      final result = await FilePicker.platform.pickFiles(
        type: FileType.audio,
        allowMultiple: true
      );
      if (result == null || result.files.isEmpty) {
        return;
      }

      List<UploadedFileModel> audios = [];
      for (final audioPath in result.paths) {
        final audioFile = File(audioPath!);
        if (audioFile.lengthSync() > maxAudioSize * 1024 * 1024) {
          continue;
        }
        audios.add(await _storePickedFile(audioFile, path.basename(audioPath)));
      }
      if (audios.isNotEmpty) {
        updatedTasks[index] = updatedTasks[index].copyWith(
          hiddenBriefing: hidden.copyWith(audios: [...hidden.audios, ...audios])
        );
      }
      tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
      emit(EditTasksStates.loaded(tasks: tasks));
    } catch (e) {
      log("Ошибка чтения файла: $e", name: "EditTasksBloc:_addHiddenAudios");
    }
  }

  _deleteHiddenAudio({required int taskID, required int audioID, required Emitter<EditTasksStates> emit}) async {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == taskID);
    final hidden = updatedTasks[index].hiddenBriefing;
    if (hidden == null) {
      return;
    }
    for (final file in hidden.audios.where((item) => item.id == audioID)) {
      await CompetitionMediaStore.instance.deleteFile(file);
    }
    final updatedAudios = [...hidden.audios]..removeWhere((item) => item.id == audioID);
    updatedTasks[index] = updatedTasks[index].copyWith(hiddenBriefing: hidden.copyWith(audios: updatedAudios));
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }

  _changeHiddenAudioName({required int taskID, required int audioID, required String name, required Emitter<EditTasksStates> emit}) {
    final updatedTasks = [...tasks];
    final taskIndex = updatedTasks.indexWhere((item) => item.id == taskID);
    final hidden = updatedTasks[taskIndex].hiddenBriefing;
    if (hidden == null) {
      return;
    }
    final updatedAudios = [...hidden.audios];
    final audioIndex = updatedAudios.indexWhere((item) => item.id == audioID);
    updatedAudios[audioIndex] = updatedAudios[audioIndex].copyWith(name: name);
    updatedTasks[taskIndex] = updatedTasks[taskIndex].copyWith(hiddenBriefing: hidden.copyWith(audios: updatedAudios));
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }
  
  _changeEnemyInfo({required int id, required String info}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == id);
    updatedTasks[index] = updatedTasks[index].copyWith(enemyInfo: info);
    tasks = [...updatedTasks];
  }
  
  _changeLocation({required int id, required String location}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == id);
    updatedTasks[index] = updatedTasks[index].copyWith(location: location);
    tasks = [...updatedTasks];
  }
  
  _changePassCode({required int id, required String code}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == id);
    updatedTasks[index] = updatedTasks[index].copyWith(passCode: code);
    tasks = [...updatedTasks];
  }
  
  _allowPassWithoutCode({required int id, required bool allow, required Emitter<EditTasksStates> emit}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == id);
    updatedTasks[index] = updatedTasks[index].copyWith(allowPassWithoutCode: allow);
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }
  
  _addImages({required int id, required Emitter<EditTasksStates> emit}) async {
    try {
      const maxImageSize = 2;

      final updatedTasks = [...tasks];
      final index = updatedTasks.indexWhere((item) => item.id == id);

      final result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: true
      );
      if (result == null || result.files.isEmpty) {
        return;
      }
      List<UploadedFileModel> uploadedImages = [];
      for (final imagePath in result.paths) {
        final imageFile = File(imagePath!);
        if (imageFile.lengthSync() > maxImageSize * 1024 * 1024) {
          continue;
        }
        uploadedImages.add(await _storePickedFile(imageFile, path.basename(imagePath)));
      }
      if (uploadedImages.isNotEmpty) {
        updatedTasks[index] = updatedTasks[index].copyWith(
          images: [...updatedTasks[index].images, ...uploadedImages]
        );
      }
      tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
      emit(EditTasksStates.loaded(tasks: tasks));
    } catch (e) {
      log("Ошибка чтения файла: $e", name: "EditTasksBloc:_addImages");
    }
  }
  
  _deleteImage({required int taskID, required int imageID, required Emitter<EditTasksStates> emit}) async {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == taskID);
    for (final file in updatedTasks[index].images.where((item) => item.id == imageID)) {
      await CompetitionMediaStore.instance.deleteFile(file);
    }
    final images = [...updatedTasks[index].images]..removeWhere((item) => item.id == imageID);
    updatedTasks[index] = updatedTasks[index].copyWith(images: images);
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }
  
  _addAudios({required int id, required Emitter<EditTasksStates> emit}) async {
    try {
      const maxAudioSize = 1;

      final updatedTasks = [...tasks];
      final index = updatedTasks.indexWhere((item) => item.id == id);

      final result = await FilePicker.platform.pickFiles(
        type: FileType.audio,
        allowMultiple: true
      );
      if (result == null || result.files.isEmpty) {
        return;
      }

      List<UploadedFileModel> audios = [];
      for (final audioPath in result.paths) {
        final audioFile = File(audioPath!);
        if (audioFile.lengthSync() > maxAudioSize * 1024 * 1024) {
          continue;
        }
        audios.add(await _storePickedFile(audioFile, path.basename(audioPath)));
      }
      if (audios.isNotEmpty) {
        updatedTasks[index] = updatedTasks[index].copyWith(
          audios: [...updatedTasks[index].audios, ...audios]
        );
      }
      tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
      emit(EditTasksStates.loaded(tasks: tasks));
    } catch (e) {
      log("Ошибка чтения файла: $e", name: "EditTasksBloc:_addAudios");
    }
  }
  
  _deleteAudio({required int taskID, required int audioID, required Emitter<EditTasksStates> emit}) async {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == taskID);
    for (final file in updatedTasks[index].audios.where((item) => item.id == audioID)) {
      await CompetitionMediaStore.instance.deleteFile(file);
    }
    final updatedAudios = [...updatedTasks[index].audios]..removeWhere((item) => item.id == audioID);
    updatedTasks[index] = updatedTasks[index].copyWith(audios: updatedAudios);
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }

  _changeAudioName({required int taskID, required int audioID, required String name, required Emitter<EditTasksStates> emit}) {
    final updatedTasks = [...tasks];
    final taskIndex = updatedTasks.indexWhere((item) => item.id == taskID);
    final updatedAudios = [...updatedTasks[taskIndex].audios];
    final audioIndex = updatedAudios.indexWhere((item) => item.id == audioID);
    updatedAudios[audioIndex] = updatedAudios[audioIndex].copyWith(name: name);
    updatedTasks[taskIndex] = updatedTasks[taskIndex].copyWith(audios: updatedAudios);
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }

  _addPreviousTask({required int taskID, required int prevTaskID, required Emitter<EditTasksStates> emit}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == taskID);
    final updatedIDs = [...updatedTasks[index].previousTasksIDs, prevTaskID];
    updatedTasks[index] = updatedTasks[index].copyWith(previousTasksIDs: updatedIDs);
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }
  
  _deletePreviousTask({required int taskID, required int prevTaskID, required Emitter<EditTasksStates> emit}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == taskID);
    final updatedIDs = [...updatedTasks[index].previousTasksIDs]..remove(prevTaskID);
    updatedTasks[index] = updatedTasks[index].copyWith(previousTasksIDs: updatedIDs);
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }
  
  _addAction({required int id, required String action, required Emitter<EditTasksStates> emit}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == id);
    final updatedActions = [...updatedTasks[index].actions];
    updatedActions.add(ActionModel(id: GeneralUtils.generateID(), name: action));
    updatedTasks[index] = updatedTasks[index].copyWith(actions: updatedActions);
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }
  
  _editAction({required int taskID, required int actionID, required String action, required Emitter<EditTasksStates> emit}) {
    var updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == taskID);
    final updatedActions = [...updatedTasks[index].actions];
    final actionIndex = updatedActions.indexWhere((item) => item.id == actionID);
    updatedActions[actionIndex] = updatedActions[actionIndex].copyWith(name: action);
    updatedTasks[index] = updatedTasks[index].copyWith(actions: updatedActions);
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];

    final tasksWithThisCondition = tasks.where((item) => item.conditions.any((cond) => cond.id == actionID)).toList();
    for (int i = 0; i < tasksWithThisCondition.length; i++) {
      final task = tasksWithThisCondition[i];
      final conditions = [...task.conditions];
      final condIndex = conditions.indexWhere((item) => item.id == actionID);
      conditions[condIndex] = conditions[condIndex].copyWith(name: action);
      tasksWithThisCondition[i] = task.copyWith(conditions: conditions);
    }

    updatedTasks = [...tasks];
    for (final task in tasksWithThisCondition) {
      final taskIndex = updatedTasks.indexWhere((item) => item.id == task.id);
      updatedTasks[taskIndex] = task;
    }

    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }
  
  _deleteAction({required int taskID, required int actionID, required Emitter<EditTasksStates> emit}) {
    var updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == taskID);
    final updatedActions = [...updatedTasks[index].actions]..removeWhere((item) => item.id == actionID);
    updatedTasks[index] = updatedTasks[index].copyWith(actions: updatedActions);
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];

    final tasksWithThisCondition = tasks.where((item) => item.conditions.any((cond) => cond.id == actionID)).toList();
    for (int i = 0; i < tasksWithThisCondition.length; i++) {
      final task = tasksWithThisCondition[i];
      final conditions = [...task.conditions]..removeWhere((item) => item.id == actionID);
      tasksWithThisCondition[i] = task.copyWith(conditions: conditions);
    }

    updatedTasks = [...tasks];
    for (final task in tasksWithThisCondition) {
      final taskIndex = updatedTasks.indexWhere((item) => item.id == task.id);
      updatedTasks[taskIndex] = task;
    }

    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }

  _addConditionFromAction({required int id, required ActionModel action, required Emitter<EditTasksStates> emit}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == id);
    final updatedConditions = [...updatedTasks[index].conditions, ConditionModel(id: action.id, name: action.name)];
    updatedTasks[index] = updatedTasks[index].copyWith(conditions: updatedConditions);
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }

  _markCondition({required int taskID, required int conditionID, required bool marked, required Emitter<EditTasksStates> emit}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == taskID);
    final updatedConditions = [...updatedTasks[index].conditions];
    final conditionIndex = updatedConditions.indexWhere((item) => item.id == conditionID);
    updatedConditions[conditionIndex] = updatedConditions[conditionIndex].copyWith(passed: marked);
    updatedTasks[index] = updatedTasks[index].copyWith(conditions: updatedConditions);
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }
  
  _deleteCondition({required int taskID, required int conditionID, required Emitter<EditTasksStates> emit}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == taskID);
    final updatedConditions = [...updatedTasks[index].conditions]..removeWhere((item) => item.id == conditionID);
    updatedTasks[index] = updatedTasks[index].copyWith(conditions: updatedConditions);
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }
  
  _checkAllConditionsRequired({required int id, required bool marked, required Emitter<EditTasksStates> emit}) {
    final updatedTasks = [...tasks];
    final index = updatedTasks.indexWhere((item) => item.id == id);
    updatedTasks[index] = updatedTasks[index].copyWith(allConditionsRequired: marked);
    tasks = [...TaskUtils.sortBySerialNumber(allTasks: updatedTasks)];
    emit(EditTasksStates.loaded(tasks: tasks));
  }
  
  _clearData() {
    tasks = [];
    competitionId = null;
  }

  Future<UploadedFileModel> _storePickedFile(File file, String name) {
    final id = competitionId;
    if (id == null) {
      throw StateError('Соревнование не выбрано');
    }
    return CompetitionMediaStore.instance.save(
      competitionId: id,
      fileId: GeneralUtils.generateID(),
      name: name,
      bytes: file.readAsBytesSync(),
    );
  }
}