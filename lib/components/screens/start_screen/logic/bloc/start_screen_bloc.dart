import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vika_admin/components/core/enum/file_type_enum.dart';
import 'package:vika_admin/components/network/network_repo.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/competition_model.dart';
import 'package:vika_admin/components/local/local_storage.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/uploaded_file/uploaded_file_model.dart';

part 'start_screen_events.dart';
part 'start_screen_states.dart';
part 'start_screen_bloc.freezed.dart';

class StartScreenBloc extends Bloc<StartScreenEvents, StartScreenStates> {
  final LocalStorage _localStorageService;
  final NetworkService _networkService;

  StartScreenBloc({
    required LocalStorage localStorageService,
    required NetworkService networkService
  }) : _networkService = networkService, _localStorageService = localStorageService, super(const StartScreenStates.initialState()) {
    on<StartScreenEvents>((event, emit) async {
      await event.when(
        loadCompetitionFromStorage: () => _loadCompetitionFromFile(emit: emit),
        downloadCompetition: (id) => _downloadCompetition(id: id, emit: emit),
        loadCompetitionFromAppMemory: (id) => _loadCompetitionFromAppMemory(id: id, emit: emit),
        createEmptyCompetition: () async {
          emit(const StartScreenStates.loading());
          emit(const StartScreenStates.competitionLoaded(competition: null));
        }
      );
    });
  }

  Future<void> _downloadCompetition({required int id, required Emitter<StartScreenStates> emit}) async {
    try {
      emit(const StartScreenStates.downloadingCompetition());
      final competition = await _networkService.downloadCompetition(id: id);

      final updatedTeamClasses = await Future.wait(competition.teamClasses.map((teamClass) async {
        final updatedTasks = await Future.wait(teamClass.tasks.map((oldTask) async {
          final downloadedImages = await _networkService.downloadMedia(
            competitionID: competition.id,
            taskID: oldTask.id,
            fileType: FileTypeEnum.images
          );
          final downloadedAudios = await _networkService.downloadMedia(
            competitionID: competition.id,
            taskID: oldTask.id,
            fileType: FileTypeEnum.audios
          );
          return oldTask.copyWith(
            images: downloadedImages.map((image) => UploadedFileModel(
              id: image.uploadedFileId,
              name: image.name,
              stringifiedUint8ListFile: image.content
            )).toList(),
            audios: downloadedAudios.map((audio) => UploadedFileModel(
              id: audio.uploadedFileId,
              name: audio.name,
              stringifiedUint8ListFile: audio.content
            )).toList()
          );
        }).toList());
        return teamClass.copyWith(tasks: updatedTasks);
      }).toList());

      emit(StartScreenStates.competitionLoaded(competition: competition.copyWith(teamClasses: updatedTeamClasses)));
    } catch (e) {
      log("Ошибка скачивания соревнований: $e", name: "StartScreenBloc:_downloadCompetition");
      emit(const StartScreenStates.errorLoadingCompetition());
    }
  }

  Future<void> _loadCompetitionFromFile({required Emitter<StartScreenStates> emit}) async {
    try {
      final result = await FilePicker.platform.pickFiles();
      if (result != null) {
        final filePath = result.files.single.path;
        if (filePath != null) {
          emit(const StartScreenStates.readingFile());

          final fileStream = File(filePath).openRead();
          final decompressedStream = fileStream.transform(gzip.decoder);
          final buffer = BytesBuilder();
          await for (final chunk in decompressedStream) {
            buffer.add(chunk);
          }
          final contentBytes = buffer.takeBytes();
          final content = utf8.decode(contentBytes);
          final operation = CompetitionModel.fromJson(jsonDecode(content));
          emit(StartScreenStates.competitionLoaded(competition: operation));
        } else {
          log('Файл не выбран', name: "StartScreenBloc:_loadCompetitionFromStorage");
          emit(const StartScreenStates.errorLoadingCompetition());
        }
      } else {
        log('Выбор файла отменён пользователем', name: "StartScreenBloc:_loadCompetitionFromStorage");
      }
    } catch (e) {
      log('Ошибка при чтении файла: $e', name: "StartScreenBloc:_loadCompetitionFromStorage");
      emit(const StartScreenStates.errorLoadingCompetition());
    }
  }
  
  Future<void> _loadCompetitionFromAppMemory({required id, required Emitter<StartScreenStates> emit}) async {
    try {
      emit(const StartScreenStates.loadingFromAppMemory());
      final operation = await _localStorageService.loadCompetition(id: id);
      emit(StartScreenStates.competitionLoaded(competition: operation));
    } catch (e) {
      log("Ошибка загрузки соревнований из памяти устройства: $e", name: "StartScreenBloc:_loadCompetitionFromAppMemory");
      emit(const StartScreenStates.errorLoadingFromAppMemory());
    }
  }  
}