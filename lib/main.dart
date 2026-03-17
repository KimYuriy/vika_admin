import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:media_kit/media_kit.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/bloc/edit_competition/edit_competition_bloc.dart';
import 'package:vika_admin/components/network/network_repo.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/bloc/competition_screen/competition_screen_bloc.dart';
import 'package:vika_admin/components/local/local_storage.dart';
import 'package:vika_admin/components/screens/competition_screen/competition_screen.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/tasks_table/widgets/alert_dialogs/dublicate_tasks/bloc/dublicate_tasks_bloc.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/edit_tasks_screen.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/logic/bloc/edit_tasks/edit_tasks_bloc.dart';
import 'package:vika_admin/components/screens/emulator_screen/emulator_screen.dart';
import 'package:vika_admin/components/screens/emulator_screen/logic/bloc/emulator_screen/emulator_screen_bloc.dart';
import 'package:vika_admin/components/screens/emulator_screen/logic/bloc/finish_task/finish_task_bloc.dart';
import 'package:vika_admin/components/screens/start_screen/logic/bloc/start_screen_bloc.dart';
import 'package:vika_admin/components/screens/start_screen/widgets/local_saved_competitions/local_saved_operations_bloc/local_saved_competitions_bloc.dart';
import 'package:vika_admin/components/screens/start_screen/widgets/server_available_competitions/server_available_competitions_bloc/server_available_competitions_bloc.dart';
import 'package:vika_admin/components/screens/start_screen/start_screen.dart';

void main() async {
  MediaKit.ensureInitialized();
  final storage = LocalStorage();
  await storage.init();
  runApp(App(storage: storage));
}

class App extends StatelessWidget {
  final LocalStorage _storage;

  const App({
    super.key,
    required LocalStorage storage
  }) : _storage = storage;

  @override
  Widget build(BuildContext context) {
    final networkRepo = NetworkService();
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => EditCompetitionBloc()),
        BlocProvider(create: (_) => ServerAvailableCompetitionsBloc(networkRepo: networkRepo)..add(const ServerAvailableCompetitonsEvents.loadAllCompetitions())),
        BlocProvider(create: (_) => StartScreenBloc(networkService: networkRepo, localStorageService: _storage)),
        BlocProvider(create: (_) => OperationScreenBloc(networkService: networkRepo, localStorageService: _storage)),
        BlocProvider(create: (_) => DublicateTasksBloc()),
        BlocProvider(create: (_) => LocalSavedCompetitionsBloc(localStorageService: _storage)..add(const LocalSavedCompetitionsEvents.loadSavedCompetitions())),
        BlocProvider(create: (_) => EmulatorScreenBloc()),
        BlocProvider(create: (_) => FinishTaskBloc()),
        BlocProvider(create: (_) => EditTasksBloc())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'ТАКТИКУЛ.РФ - Admin Panel',
        routes: {
          StartScreen.route: (_) => const StartScreen(),
          CompetitionScreen.route: (_) => const CompetitionScreen(),
          EditTasksScreen.route: (_) => const EditTasksScreen(),
          EmulatorScreen.route: (_) => const EmulatorScreen()
        },
        initialRoute: StartScreen.route,
      ),
    );
  }
}