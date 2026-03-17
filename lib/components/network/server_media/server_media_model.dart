import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/uploaded_file/uploaded_file_model.dart';

part 'server_media_model.freezed.dart';
part 'server_media_model.g.dart';

@freezed
class ServerMediaModel with _$ServerMediaModel {
  const factory ServerMediaModel({
    required int taskID,
    required UploadedFileModel mediafile
  }) = _ServerMediaModel;

  factory ServerMediaModel.fromJson(Map<String, dynamic> json) => _$ServerMediaModelFromJson(json);
}