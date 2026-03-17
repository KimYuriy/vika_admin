import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vika_admin/components/local/local_storage.dart';
import 'package:vika_admin/components/screens/start_screen/logic/data/competition_min/competition_min_model.dart';

part 'local_saved_competitions_events.dart';
part 'local_saved_competitions_states.dart';
part 'local_saved_competitions_bloc.freezed.dart';

class LocalSavedCompetitionsBloc extends Bloc<LocalSavedCompetitionsEvents, LocalSavedCompetitionsStates> {
  final LocalStorage _localStorageService;
  
  LocalSavedCompetitionsBloc({ required LocalStorage localStorageService }): _localStorageService = localStorageService, super(const LocalSavedCompetitionsStates.loading()) {
    on<LocalSavedCompetitionsEvents>((event, emit) async {
      await event.when(
        loadSavedCompetitions: () => _loadSavedCompetitions(emit: emit),
        deleteSelectedCompetitions: (id) => _deleteSelectedCompetition(id: id, emit: emit),
        deleteAllCompetitions: () => _deleteAllCompetitions(emit: emit),
      );
    });
  }
  
  _loadSavedCompetitions({required Emitter<LocalSavedCompetitionsStates> emit}) async {
    emit(const LocalSavedCompetitionsStates.loading());
    try {
      final operations = await _localStorageService.loadSavedCompetitions();
      emit(LocalSavedCompetitionsStates.competitionsLoaded(competitions: operations));
    } catch (e) {
      emit(const LocalSavedCompetitionsStates.error(message: 'не удалось загрузить данные с устройства'));
    }
  }
  
  _deleteSelectedCompetition({required int id, required Emitter<LocalSavedCompetitionsStates> emit}) async {
    emit(const LocalSavedCompetitionsStates.loading());
    try {
      await _localStorageService.deleteCompetition(id: id);
      final operations = await _localStorageService.loadSavedCompetitions();
      emit(LocalSavedCompetitionsStates.competitionsLoaded(competitions: operations));
    } catch (e) {
      emit(const LocalSavedCompetitionsStates.error(message: 'не удалось удалить выбранные данные с устройства'));
    }
  }
  
  _deleteAllCompetitions({required Emitter<LocalSavedCompetitionsStates> emit}) async {
    emit(const LocalSavedCompetitionsStates.loading());
    try {
      await _localStorageService.deleteAllCompetitions();
      final operations = await _localStorageService.loadSavedCompetitions();
      emit(LocalSavedCompetitionsStates.competitionsLoaded(competitions: operations));
    } catch (e) {
      emit(const LocalSavedCompetitionsStates.error(message: 'не удалось удалить все данные с устройства'));
    }
  }
}