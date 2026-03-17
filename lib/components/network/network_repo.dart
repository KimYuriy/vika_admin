import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:vika_admin/components/core/enum/file_type_enum.dart';
import 'package:vika_admin/components/network/download_media/download_media_model.dart';
import 'package:vika_admin/components/network/server_media/server_media_model.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/competition_model.dart';
import 'package:vika_admin/components/screens/start_screen/logic/data/competition_min/competition_min_model.dart';

class NetworkService {
  final _dio = Dio(BaseOptions(
    baseUrl: "http://188.120.243.135/api",
    receiveTimeout: const Duration(hours: 5),
    sendTimeout: const Duration(hours: 5)
  ));


  /// Метод загрузки соревнований на сервер
  /// 
  /// [operation] - соревнования, которые загружаются на сервер
  Future<void> uploadCompetition({ required CompetitionModel competition }) async {
    try {
      final formData = {
        'id': competition.id,
        'name': competition.name,
        'operation': jsonEncode(competition.toJson())
      };
      await _dio.post("/upload/operation", data: formData);
    } on DioException catch (e) {
      throw Exception("Ошибка отправки соревнований: $e");
    }
  }

  /// Метод загрузки медиафайла на сервер
  /// 
  /// * [competitionID] - ID операции, которой они принадлежат
  /// * [serverMedia] - загружаемый медиафайл
  /// * [mediaEndpoint] - эндпоинт, по которому загружается медиафайл. Для изображений это "images", для аудио - "audios"
  Future<void> uploadMedia({ required int competitionID, required ServerMediaModel serverMedia, required FileTypeEnum fileType }) async {
    try {
      await _dio.post("/upload/operation/$competitionID/${fileType.value}", data: jsonEncode(serverMedia.toJson()));
    } on DioException catch (e) {
      throw Exception('Ошибка отправки медиафайла: $e');
    }
  }

  /// Метод скачивания соревнований с сервера
  /// 
  /// Возвращает соревнования `CompetitionModel`
  /// 
  /// [id] - id соревнований, которые нужно скачать
  Future<CompetitionModel> downloadCompetition({ required int id }) async {
    try {
      final response = await _dio.get('/download/$id');
      final operation = CompetitionModel.fromJson(json.decode(response.data["operation"]));
      return operation;
    } on DioException catch (e) {
      throw Exception("Ошибка скачивания соревнования: $e");
    }
  }

  /// Метод загрузки медиафайла на сервер
  /// 
  /// * [competitionID] - ID операции, которой они принадлежат
  /// * mediaEndpoint - эндпоинт, по которому загружается медиафайл. Для изображений это "images", для аудио - "audios"
  Future<List<DownloadMediaModel>> downloadMedia({ required int competitionID, required int taskID, required FileTypeEnum fileType }) async {
    try {
      final response = await _dio.get('/download/$competitionID/$taskID/${fileType.value}');
      final List data = response.data;
      return data.map((media) => DownloadMediaModel.fromJson(jsonDecode(jsonEncode(media)))).toList();
    } on DioException catch (e) {
      throw Exception('(Dio) Ошибка скачивания медиафайла: $e');
    } catch (e) {
      throw Exception('Ошибка скачивания медиафайла: $e');
    }
  }

  /// Метод удаления соревнований с сервера
  /// 
  /// [id] - id соревнований, которые необходимо удалить с сервера
  Future<void> deleteCompetition({ required int id }) async {
    try {
      await _dio.delete("/operation/delete/$id");
    } on DioException catch (e) {
      throw Exception("Ошибка удаления соревнования: $e");
    }
  }

  /// Метод загрузки всех сохранённых на сервере соревнований
  /// 
  /// Возвращает список доступных соревнований `List<OpsMinData>`
  Future<List<CompetitionMinModel>> loadAllCompetitions() async {
    try {
      final response = await _dio.get('/download/min-data');
      final List data = jsonDecode(jsonEncode(response.data));
      log(data.toString(), name: 'NetworkService:loadAllCompetitions');
      return data.map((json) => CompetitionMinModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception("Ошибка скачивания всех соревнований: $e");
    }
  }

  /// Метод удаления всех соревнований с сервера
  Future<void> deleteAllCompetitions() async {
    final response = await _dio.delete('/operation/delete-all');
    if (response.statusCode == 200) {
      log("All operations deleted successfully", name: "NetworkService:uploadOperation");
    } else {
      throw Exception("Ошибка удаления всех соревнований");
    }
  }

  /// Метод проверки, имеются ли соревнования на сервере
  /// 
  /// Возвращает `bool` (если на сервере имеются соревнования с [id], то `true`, иначе `false`)
  /// 
  /// [id] - id соревнований, которые проверяются на наличие
  Future<bool> isCompetitionSaved({ required int id }) async {
    try {
      final allCompetitions = await loadAllCompetitions();
      log(allCompetitions.toString());
      return allCompetitions.any((op) => op.id == id);
    } catch (e) {
      throw Exception("Ошибка выполнения запроса: $e");
    }
  }
}