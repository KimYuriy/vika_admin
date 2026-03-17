import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vika_admin/components/core/widgets/custom_button/parent/neutral_button.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/desktop_layout/competitions_desktop_layout.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/bloc/edit_competition/edit_competition_bloc.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/bloc/competition_screen/competition_screen_bloc.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/mobile_layout/competitions_mobile_layout.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/common/warning_alert.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/save_to_server_alert.dart';

class CompetitionScreen extends StatefulWidget {
  static const route = '/competition_screen';

  const CompetitionScreen({super.key});

  @override
  State<CompetitionScreen> createState() => _CompetitionScreenState();
}

class _CompetitionScreenState extends State<CompetitionScreen> {
  OverlayEntry? _overlayEntry;

  _showAlertDialog({
    required BuildContext context,
    required String titleText,
    required String contentText
  }) {
    hidePersistentSnackbar();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(titleText),
        content: Text(contentText),
        actions: [
          NeutralButton(
            onPressed: () => Navigator.pop(context),
            text: "Продолжить редактирование"
          ),
          NeutralButton(
            onPressed: () {
              context.read<EditCompetitionBloc>().add(const EditCompetitionEvents.setCompetitionModel());
              Navigator.pop(context);
            },
            text: "Создать новые соревнования"
          ),
          NeutralButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            text: "Вернуться на начальный экран"
          )
        ],
      )
    );
  }

  void showPersistentSnackbar({ required String message }) {
    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        bottom: 0,
        left: 0,
        right: 0,
        child: Material(
          color: Colors.transparent,
          child: Container(
            color: Colors.grey[700],
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    strokeWidth: 2,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  message,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    Overlay.of(context).insert(_overlayEntry!);
  }

  void hidePersistentSnackbar() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    child: BlocListener<OperationScreenBloc, CompetitionScreenStates>(
      listener: (context, state) => state.when(
        loading: () => null,
        saving: () => showPersistentSnackbar(message: "Идёт локальное сохранение..."),
        savedSuccessfully: () {
          hidePersistentSnackbar();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              duration: const Duration(seconds: 1),
              content: const Text("Сохранено локально!"),
              action: SnackBarAction(
                label: "Свернуть",
                onPressed: () => ScaffoldMessenger.of(context).removeCurrentSnackBar()
              ),
            )
          );
          return null;
        },
        errorSaving: () {
          hidePersistentSnackbar();
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: const Text("Не удалось сохранить локально"),
            action: SnackBarAction(
              label: "Свернуть",
              onPressed: () => ScaffoldMessenger.of(context).removeCurrentSnackBar()
            ),
          ));
          return null;
        },
        exporting: () => showPersistentSnackbar(message: "Идёт экспорт на устройство..."),
        competitionExported: (filePath) => _showAlertDialog(
          context: context,
          titleText: "Сохранено!",
          contentText: "Файл с соревнованиями находится по пути $filePath"
        ),
        errorExporting: () => _showAlertDialog(
          context: context,
          titleText: "Ошибка!",
          contentText: "Не удалось экспортировать соревнования на устройство"
        ),
        uploading: () => showPersistentSnackbar(message: "Идёт загрузка на сервер..."),
        competitionUploaded: () => _showAlertDialog(
          context: context,
          titleText: "Отправлено!",
          contentText: "Соревнования загружены на сервер"
        ),
        errorUploading: () => _showAlertDialog(
          context: context,
          titleText: "Ошибка!",
          contentText: "Не удалось загрузить соревнования на сервер"
        ),
        exportingToPDF: () => showPersistentSnackbar(message: "Идет экспорт в PDF-файл..."),
        successfullyExportedToPDF: () {
          hidePersistentSnackbar();
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: const Text("Экспортировано в PDF-файл!"),
            action: SnackBarAction(
              label: "Свернуть",
              onPressed: () => ScaffoldMessenger.of(context).removeCurrentSnackBar()
            ),
          ));
          return null;
        },
        errorExportingToPDF: () {
          hidePersistentSnackbar();
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: const Text("Не удалось экспортировать в PDF-файл"),
            action: SnackBarAction(
              label: "Свернуть",
              onPressed: () => ScaffoldMessenger.of(context).removeCurrentSnackBar()
            ),
          ));
          return null;
        }
      ),
      child: BlocConsumer<EditCompetitionBloc, EditCompetitionStates>(
        listener: (context, state) => state.maybeWhen(
          orElse: () => null,
          dataLoaded: (competition) => context.read<OperationScreenBloc>().add(CompetitionScreenEvents.saveCompetitionLocally(competition: competition)),
        ),
        builder: (context, state) => Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            scrolledUnderElevation: 0,
            backgroundColor: Colors.red,
            title: const Text("Редактирование соревнований"),
            actions: state.maybeWhen(
              orElse: () => [],
              dataLoaded: (competition) => [
              PopupMenuButton(
                icon: const Icon(Icons.menu_rounded),
                tooltip: "Открыть меню",
                elevation: 8,
                itemBuilder: (context) => [
                  PopupMenuItem(
                    onTap: () {
                      if (competition.name.isNotEmpty) {
                        context.read<OperationScreenBloc>().add(CompetitionScreenEvents.saveCompetitionLocally(competition: competition));
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Нельзя сохранить соревнования с пустым именем!")));
                      }
                    },
                    child: const ListTile(
                      leading: Icon(Icons.save),
                      title: Text("Сохранить")
                    )
                  ),
                  PopupMenuItem(
                    onTap: () {
                      if (competition.name.isNotEmpty) {
                        showDialog(
                          context: context,
                          builder: (context) => warningAlertDialog(
                            context: context,
                            titleText: "Вы действительно хотите экспортировать соревнования \"${competition.name}\"?",
                            onSubmit: () => context.read<OperationScreenBloc>().add(CompetitionScreenEvents.exportCompetition(competition: competition))
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Нельзя экспортировать соревнования с пустым именем!")));
                      }
                    },
                    child: const ListTile(
                      leading: Icon(Icons.download),
                      title: Text("Экспортировать")
                    )
                  ),
                  PopupMenuItem(
                    onTap: () {
                      if (competition.name.isNotEmpty) {
                        showDialog(
                          context: context,
                          builder: (context) => SaveToServerAlertDialog(
                            operationName: competition.name,
                            onSavePressed: (saveToStorage) => context.read<OperationScreenBloc>().add(CompetitionScreenEvents.uploadCompetition(
                              competition: competition,
                              saveToStorage: saveToStorage
                            )),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Нельзя загрузить на сервер соревнования с пустым именем!")));
                      }
                    },
                    child: const ListTile(
                      leading: Icon(Icons.cloud_upload_outlined),
                      title: Text("Загрузить на сервер")
                    )
                  ),
                ],
              )
            ],
          )
          ),
          body: state.maybeWhen(
            orElse: () => const Center(child: CircularProgressIndicator()),
            dataLoaded: (operation) => LayoutBuilder(
              builder: (context, constraints) => constraints.maxWidth > 700
              ? CompetitionsDesktopLayout(competition: operation)
              : CompetitionsMobileLayout(competition: operation)
            ),
          )
        ),
      ),
    )
  );
}