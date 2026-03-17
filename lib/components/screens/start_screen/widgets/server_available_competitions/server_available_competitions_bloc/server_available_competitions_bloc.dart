import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:vika_admin/components/network/network_repo.dart';
import 'package:vika_admin/components/screens/start_screen/logic/data/competition_min/competition_min_model.dart';

part 'server_available_competitions_events.dart';
part 'server_available_competitions_states.dart';
part 'server_available_competitions_bloc.freezed.dart';

class ServerAvailableCompetitionsBloc extends Bloc<ServerAvailableCompetitonsEvents, ServerAvailableCompetitionsStates> {
  final NetworkService _networkRepo;

  ServerAvailableCompetitionsBloc({ required NetworkService networkRepo }) : _networkRepo = networkRepo, super(const ServerAvailableCompetitionsStates.loading()) {
    on<ServerAvailableCompetitonsEvents>((event, emit) async {
      await event.when(
        loadAllCompetitions: () => _loadAllCompetitions(emit: emit),
        deleteCompetition: (id) => _deleteCompetition(id: id, emit: emit),
        deleteAllCompetitions: () => _deleteAllCompetitions(emit: emit)
      );
    });
  }
  
  _loadAllCompetitions({required Emitter<ServerAvailableCompetitionsStates> emit}) async {
    emit(const ServerAvailableCompetitionsStates.loading());
    try {
      final isConnected = await InternetConnectionChecker.instance.hasConnection;
      if (!isConnected) {
        emit(const ServerAvailableCompetitionsStates.error(message: 'отсутствует интернет-соединение'));
        return;
      }
      final allCompetitions = await _networkRepo.loadAllCompetitions();
      log(allCompetitions.toString());
      emit(ServerAvailableCompetitionsStates.competitionsLoaded(competitions: allCompetitions));
    } catch (e) {
      log(e.toString(), name: 'ServerAvailableCompetitionsBloc:_loadAllCompetitions');
      emit(const ServerAvailableCompetitionsStates.error(message: 'не удалось загрузить доступные соревнования'));
    }
  }
  
  _deleteCompetition({required int id, required Emitter<ServerAvailableCompetitionsStates> emit}) async {
    emit(const ServerAvailableCompetitionsStates.loading());
    try {
      final isConnected = await InternetConnectionChecker.instance.hasConnection;
      if (!isConnected) {
        emit(const ServerAvailableCompetitionsStates.error(message: 'отсутствует интернет-соединение'));
        return;
      }
      await _networkRepo.deleteCompetition(id: id);
      await _loadAllCompetitions(emit: emit);
    } catch (e) {
      emit(const ServerAvailableCompetitionsStates.error(message: 'не удалось удалить соревнование'));
    }
  }
  
  _deleteAllCompetitions({required Emitter<ServerAvailableCompetitionsStates> emit}) async {
    emit(const ServerAvailableCompetitionsStates.loading());
    try {
      final isConnected = await InternetConnectionChecker.instance.hasConnection;
      if (!isConnected) {
        emit(const ServerAvailableCompetitionsStates.error(message: 'отсутствует интернет-соединение'));
        return;
      }
      await _networkRepo.deleteAllCompetitions();
      await _loadAllCompetitions(emit: emit);
    } catch (e) {
      emit(const ServerAvailableCompetitionsStates.error(message: 'не удалось удалить все соревнования'));
    }
  }
}