import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pdf/widgets.dart';
import 'package:vika_admin/components/core/enum/file_type_enum.dart';
import 'package:vika_admin/components/local/local_storage.dart';
import 'package:vika_admin/components/network/network_repo.dart';
import 'package:vika_admin/components/network/server_media/server_media_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/competition_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/task_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/team_class_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/pdf/pdf_generator.dart';

part 'competition_screen_states.dart';
part 'competition_screen_events.dart';
part 'competition_screen_bloc.freezed.dart';

class OperationScreenBloc extends Bloc<CompetitionScreenEvents, CompetitionScreenStates> {
  final NetworkService _networkService;
  final LocalStorage _localStorageService;
  final pdfGenerator = PdfGenerator();

  OperationScreenBloc({
    required NetworkService networkService,
    required LocalStorage localStorageService
  }): _networkService = networkService, _localStorageService = localStorageService, super(const CompetitionScreenStates.loading()) {
    on<CompetitionScreenEvents>((event, emit) async {
      await event.when(
        exportCompetition: (competition) => _exportCompetition(competition: competition, emit: emit),
        uploadCompetition: (competition, saveToStorage) => _uploadCompetition(competition: competition, saveToStorage: saveToStorage, emit: emit),
        saveCompetitionLocally: (competition) => _saveCompetitionLocally(competition: competition, emit: emit),
        createTaskPDF: (task, isMain, teamClassName, competitionName) => _createTaskPDF(task: task, isMain: isMain, teamClassName: teamClassName, competitionName: competitionName, emit: emit),
        createTeamClassPDF: (allTasks, teamClassName, competitionName) => _createTeamClassPDF(tasks: allTasks, className: teamClassName, competitionName: competitionName, emit: emit)
      );
    });
  }

  _exportCompetition({ required CompetitionModel competition, required Emitter<CompetitionScreenStates> emit, bool shouldEmit = true }) async {
    if (shouldEmit) {
      emit(const CompetitionScreenStates.exporting());
    }
    final opsName = removeSymbols(input: competition.name.split(' ').join('_'));
    final year = DateTime.now().year;
    final contentBytes = utf8.encode(jsonEncode(competition.toJson()));
    final compressedOperation = gzip.encode(contentBytes);
    final filePath = await FilePicker.platform.saveFile(
      dialogTitle: 'Выберите место для сохранения файла',
      fileName: '${opsName}_$year.txt',
    );
    if (filePath == null) {
      log("Путь для сохранения соревнования не выбран", name: "OperationScreenBloc:__saveOperationLocally");
      emit(const CompetitionScreenStates.errorExporting());
    }
    final file = File(filePath!);
    await file.writeAsBytes(compressedOperation);
    if (shouldEmit) {
      emit(CompetitionScreenStates.competitionExported(filePath: filePath));
    }
  }

  _uploadCompetition({ required CompetitionModel competition, required bool saveToStorage, required Emitter<CompetitionScreenStates> emit }) async {
    List<ServerMediaModel> serverImages = [];
    List<ServerMediaModel> serverAudios = [];
    
    List<TeamClassModel> updateTeamClasses({ required List<TeamClassModel> oldTeamClasses }) {
      List<TeamClassModel> updatedTeamClasses = oldTeamClasses.map((teamClass) {
        List<TaskModel> updatedRelatedTasks = teamClass.tasks.map((task) {
          serverImages.addAll(task.images.map(((image) => ServerMediaModel(taskID: task.id, mediafile: image))));
          serverAudios.addAll(task.audios.map((audio) => ServerMediaModel(taskID: task.id, mediafile: audio)));
          return task.copyWith(images: [], audios: []);
        }).toList();
        return teamClass.copyWith(tasks: updatedRelatedTasks);
      }).toList();
      return updatedTeamClasses;
    }

    emit(const CompetitionScreenStates.uploading());
    try {
      if (saveToStorage) {
        await _exportCompetition(competition: competition, emit: emit, shouldEmit: false);
      }
      if (await _networkService.isCompetitionSaved(id: competition.id)) {
        await _networkService.deleteCompetition(id: competition.id);
      }
      final updatedCompetition = competition.copyWith(teamClasses: updateTeamClasses(oldTeamClasses: competition.teamClasses));
      await _networkService.uploadCompetition(competition: updatedCompetition);
      
      for (final image in serverImages) {
        await _networkService.uploadMedia(
          competitionID: competition.id,
          serverMedia: image,
          fileType: FileTypeEnum.images
        );
      }
      for (final audio in serverAudios) {
        await _networkService.uploadMedia(
          competitionID: competition.id,
          serverMedia: audio,
          fileType: FileTypeEnum.audios
        );
      }
      emit(const CompetitionScreenStates.competitionUploaded());
    } catch (e) {
      log(e.toString(), name: "CompetitionScreenBloc:_uploadCompetition");
      emit(const CompetitionScreenStates.errorUploading());
    }
  }

  _saveCompetitionLocally({required competition, required Emitter<CompetitionScreenStates> emit}) async {
    emit(const CompetitionScreenStates.saving());
    await _localStorageService.saveCompetition(competition: competition);
    emit(const CompetitionScreenStates.savedSuccessfully());
  }
  
  Future<void> _createTaskPDF({ required TaskModel task, required String competitionName, required bool isMain, required String teamClassName, required Emitter<CompetitionScreenStates> emit }) async {
    emit(const CompetitionScreenStates.exportingToPDF());
    final pdf = await pdfGenerator.generateTaskPDF(
      task: task,
      isMain: isMain,
      teamClassName: teamClassName,
      competitionName: competitionName
    );
    await _savePDF(fileName: '${teamClassName}_${task.name}-${task.serialNumber} (${isMain? "Основной" : "Альтернативный"}).pdf', pdf: pdf, emit: emit);
  }

  Future<void> _savePDF({ required String fileName, required Document pdf, required Emitter<CompetitionScreenStates> emit }) async {
    try {
      final selectedDirectory = await FilePicker.platform.getDirectoryPath();
      if (selectedDirectory == null) {
        emit(const CompetitionScreenStates.errorExportingToPDF());
        return;
      }
      final bytes = await pdf.save();
      final filePath = '$selectedDirectory/$fileName';
      final file = File(filePath);
      await file.writeAsBytes(bytes);
      emit(const CompetitionScreenStates.successfullyExportedToPDF());
    } catch (e) {
      emit(const CompetitionScreenStates.errorExportingToPDF());
    }
  }
  
  _createTeamClassPDF({required List<TaskModel> tasks, required String competitionName, required String className, required Emitter<CompetitionScreenStates> emit}) async {
    emit(const CompetitionScreenStates.exportingToPDF());
    final pdf = await pdfGenerator.generateTeamClassPDF(tasks: tasks, teamClassName: className, competitionName: competitionName);
    await _savePDF(fileName: '${removeSymbols(input: competitionName.split(' ').join('_'))}_${className}_все_задания.pdf', pdf: pdf, emit: emit);
  }

  String removeSymbols({ required String input }) {
    final symbols = ['"', '\'', '«', '»', ':', '.', '-'];
    var result = StringBuffer();      
    for (var char in input.runes) {
      if (!symbols.contains(String.fromCharCodes([char]))) {
        result.write(String.fromCharCodes([char]));
      }
    }
    return result.toString();
  }
}