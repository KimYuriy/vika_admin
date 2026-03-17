import 'dart:io';
import 'package:path/path.dart' as p;

import 'package:hive_flutter/hive_flutter.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/competition_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/action/action_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/condition/condition_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/task_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/uploaded_file/uploaded_file_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/team_class_model.dart';
import 'package:vika_admin/components/screens/start_screen/logic/data/competition_min/competition_min_model.dart';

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
      ..registerAdapter(CompetitionModelAdapter1())
      ..registerAdapter(TeamClassModelAdapter2())
      ..registerAdapter(TaskModelAdapter3())
      ..registerAdapter(ActionModelAdapter4())
      ..registerAdapter(ConditionModelAdapter5())
      ..registerAdapter(UploadedFileModelAdapter6());
  }

  Future<Box<CompetitionModel>> get _competitionsBox async => await Hive.openBox<CompetitionModel>(_competitionsBoxName);

  Future<List<CompetitionMinModel>> loadSavedCompetitions() async => _competitionsBox.then((box) => [...box.values].map((competitions) => CompetitionMinModel(
    id: competitions.id,
    name: competitions.name
  )).toList());

  Future<CompetitionModel> loadCompetition({ required int id }) async => _competitionsBox.then((box) => box.get(id)!);

  Future<void> saveCompetition({ required CompetitionModel competition }) async => _competitionsBox.then((box) async => box.put(competition.id, competition));

  Future<void> deleteCompetition({ required int id }) async => _competitionsBox.then((box) async => await box.delete(id));

  Future<void> deleteAllCompetitions() async => _competitionsBox.then((box) async => await box.clear());
}