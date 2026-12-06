import 'dart:developer';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vika_admin/components/local/local_storage.dart';
import 'package:vika_lib/vika_lib.dart';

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
      final competition = await _networkService.downloadCompetition(
        id: id,
        media: CompetitionMediaStore.instance,
      );
      emit(StartScreenStates.competitionLoaded(competition: competition));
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

          final bytes = await File(filePath).readAsBytes();
          final operation = await CompetitionMediaStore.instance.importCompetition(bytes);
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