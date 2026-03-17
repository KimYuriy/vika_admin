part of 'competition_screen_bloc.dart';

@freezed
class CompetitionScreenStates with _$CompetitionScreenStates {
  const factory CompetitionScreenStates.loading() = _Loading;
  const factory CompetitionScreenStates.saving() = _Saving;
  const factory CompetitionScreenStates.savedSuccessfully() = _SavedSuccessfully;
  const factory CompetitionScreenStates.errorSaving() = _ErrorSaving;
  const factory CompetitionScreenStates.exporting() = _Exporting;
  const factory CompetitionScreenStates.competitionExported({ required String filePath }) = _OperationExported;
  const factory CompetitionScreenStates.errorExporting() = _ErrorExporting;
  const factory CompetitionScreenStates.uploading() = _Uploading;
  const factory CompetitionScreenStates.competitionUploaded() = _OperationUploaded;
  const factory CompetitionScreenStates.errorUploading() = _ErrorUploading;
  const factory CompetitionScreenStates.exportingToPDF() = _ExportingToPDF;
  const factory CompetitionScreenStates.successfullyExportedToPDF() = _SuccessfullyExportedToPDF;
  const factory CompetitionScreenStates.errorExportingToPDF() = _ErrorExportingToPDF;
}