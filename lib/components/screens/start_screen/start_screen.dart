import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/bloc/edit_competition/edit_competition_bloc.dart';
import 'package:vika_admin/components/screens/competition_screen/competition_screen.dart';
import 'package:vika_admin/components/screens/start_screen/logic/bloc/start_screen_bloc.dart';
import 'package:vika_admin/components/screens/start_screen/widgets/desktop_layout/start_desktop_layout.dart';
import 'package:vika_admin/components/screens/start_screen/widgets/local_saved_competitions/local_saved_operations_bloc/local_saved_competitions_bloc.dart';
import 'package:vika_admin/components/screens/start_screen/widgets/mobile_layout/start_mobile_layout.dart';
import 'package:vika_admin/components/screens/start_screen/widgets/server_available_competitions/server_available_competitions_bloc/server_available_competitions_bloc.dart';

class StartScreen extends StatelessWidget {
  static const route = '/';

  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool modalShown = false;

    void refreshData() {
      context.read<LocalSavedCompetitionsBloc>().add(const LocalSavedCompetitionsEvents.loadSavedCompetitions());
      context.read<ServerAvailableCompetitionsBloc>().add(const ServerAvailableCompetitonsEvents.loadAllCompetitions());
    }

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text("ТАКТИКУЛ.РФ - ПАНЕЛЬ АДМИНИСТРАТОРА СОРЕВНОВАНИЙ"),
          centerTitle: true,
          backgroundColor: Colors.red,
        ),
        body: BlocListener<StartScreenBloc, StartScreenStates>(
          listener: (context, state) => state.maybeWhen(
            orElse: () => null,
            downloadingCompetition: () {
              modalShown = true;
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) => const AlertDialog(
                  title: Text("Идёт загрузка соревнований"),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 10),
                      Text("Идет скачивание соревнований...")
                    ]
                  )
                )
              );
              return null;
            },
            competitionLoaded: (competition) {
              if (modalShown) {
                Navigator.of(context).pop();
                modalShown = false;
              }
              context.read<EditCompetitionBloc>().add(EditCompetitionEvents.setCompetitionModel(data: competition));
              Navigator.pushNamed(context, CompetitionScreen.route).then((_) {
                context.read<EditCompetitionBloc>().add(const EditCompetitionEvents.clearCompetitionModel());
                refreshData();
              });
              return null;
            },
            errorLoadingCompetition: () => showDialog(
              context: context,
              builder: (context) => const AlertDialog(
                title: Text("Ошибка!"),
                content: Text("Не удалось загрузить соревнования из памяти приложения")
              )
            ),
            readingFile: () {
              modalShown = true;
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) => const AlertDialog(
                  title: Text("Идёт загрузка соревнований"),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 10),
                      Text("Идет чтение файла...")
                    ]
                  )
                )
              );
              return null;
            },
            loadingFromAppMemory: () {
              modalShown = true;
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) => const AlertDialog(
                  title: Text("Идёт загрузка соревнований"),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 10),
                      Text("Идет загрузка из памяти устройства...")
                    ]
                  )
                )
              );
              return null;
            },
            errorLoadingFromAppMemory: () => showDialog(
              context: context,
              builder: (context) => const AlertDialog(
                title: Text("Ошибка!"),
                content: Text("Не удалось загрузить соревнования из памяти приложения")
              )
            )
          ),
          child: LayoutBuilder(
            builder: (context, constraints) => constraints.maxWidth > 700
            ? const StartDesktopLayout()
            : const StartMobileLayout()
          ),
        )
      ),
    );
  }
}