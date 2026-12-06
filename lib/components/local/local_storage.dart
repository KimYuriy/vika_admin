import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:vika_lib/vika_lib.dart';

class LocalStorage {
  final _competitionsBoxName = "vika_admin_edited_competitions";
  late final CompetitionMediaStore media;

  Future<void> init() async {
    final String storagePath;
    if (Platform.isLinux || Platform.isMacOS || Platform.isWindows) {
      final executablePath = Platform.resolvedExecutable;
      final appDir = p.dirname(executablePath);
      storagePath = p.join(appDir, 'saved');

      final dir = Directory(storagePath);
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }
      await Hive.initFlutter(storagePath);
    } else {
      await Hive.initFlutter();
      storagePath = (await getApplicationDocumentsDirectory()).path;
    }
    media = CompetitionMediaStore(Directory(p.join(storagePath, 'files')));
    CompetitionMediaStore.instance = media;
    Hive
      ..registerAdapter(CompetitionModelAdapter())
      ..registerAdapter(TeamClassModelAdapter())
      ..registerAdapter(HiddenBriefingModelAdapter())
      ..registerAdapter(TaskModelAdapter())
      ..registerAdapter(ActionModelAdapter())
      ..registerAdapter(ConditionModelAdapter())
      ..registerAdapter(UploadedFileModelAdapter());
    await _migrateStoredMedia();
  }

  Future<void> _migrateStoredMedia() async {
    final box = await _competitionsBox;
    for (final competition in box.values.toList()) {
      final migrated = await media.materializeCompetition(competition);
      if (migrated != competition) {
        await box.put(competition.id, migrated);
      }
    }
  }

  Future<Box<CompetitionModel>> get _competitionsBox async => await Hive.openBox<CompetitionModel>(_competitionsBoxName);

  Future<List<CompetitionMinModel>> loadSavedCompetitions() async => _competitionsBox.then((box) => [...box.values].map((competitions) => CompetitionMinModel(
    id: competitions.id,
    name: competitions.name ?? ""
  )).toList());

  Future<CompetitionModel> loadCompetition({ required int id }) async => _competitionsBox.then((box) => box.get(id)!);

  Future<void> saveCompetition({ required CompetitionModel competition }) async => _competitionsBox.then((box) async => box.put(competition.id, competition));

  Future<void> deleteCompetition({ required int id }) async {
    await (await _competitionsBox).delete(id);
    await media.deleteCompetition(id);
  }

  Future<void> deleteAllCompetitions() async {
    await (await _competitionsBox).clear();
    await media.deleteAll();
  }
}