import 'dart:io';
import 'package:path/path.dart' as p;

import 'package:hive_flutter/hive_flutter.dart';
import 'package:vika_lib/vika_lib.dart';

class LocalStorage {
  final _competitionsBoxName = "vika_admin_edited_competitions";

  Future<void> init() async {
    if (Platform.isLinux || Platform.isMacOS || Platform.isWindows) {
      final executablePath = Platform.resolvedExecutable;
      final appDir = p.dirname(executablePath);
      final storagePath = p.join(appDir, 'saved');

      final dir = Directory(storagePath);
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }
      await Hive.initFlutter(storagePath);
    } else {
      await Hive.initFlutter();
    }
    Hive
      ..registerAdapter(CompetitionModelAdapter())
      ..registerAdapter(TeamClassModelAdapter())
      ..registerAdapter(HiddenBriefingModelAdapter())
      ..registerAdapter(TaskModelAdapter())
      ..registerAdapter(ActionModelAdapter())
      ..registerAdapter(ConditionModelAdapter())
      ..registerAdapter(UploadedFileModelAdapter());
  }

  Future<Box<CompetitionModel>> get _competitionsBox async => await Hive.openBox<CompetitionModel>(_competitionsBoxName);

  Future<List<CompetitionMinModel>> loadSavedCompetitions() async => _competitionsBox.then((box) => [...box.values].map((competitions) => CompetitionMinModel(
    id: competitions.id,
    name: competitions.name ?? ""
  )).toList());

  Future<CompetitionModel> loadCompetition({ required int id }) async => _competitionsBox.then((box) => box.get(id)!);

  Future<void> saveCompetition({ required CompetitionModel competition }) async => _competitionsBox.then((box) async => box.put(competition.id, competition));

  Future<void> deleteCompetition({ required int id }) async => _competitionsBox.then((box) async => await box.delete(id));

  Future<void> deleteAllCompetitions() async => _competitionsBox.then((box) async => await box.clear());
}