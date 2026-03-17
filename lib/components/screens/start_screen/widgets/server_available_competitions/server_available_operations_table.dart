import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vika_admin/components/core/widgets/custom_button/cancel_button.dart';
import 'package:vika_admin/components/core/widgets/custom_button/parent/neutral_button.dart';
import 'package:vika_admin/components/core/widgets/custom_button/parent/positive_button.dart';
import 'package:vika_admin/components/screens/start_screen/logic/bloc/start_screen_bloc.dart';
import 'package:vika_admin/components/screens/start_screen/widgets/server_available_competitions/server_available_competitions_bloc/server_available_competitions_bloc.dart';
import 'package:vika_admin/components/screens/start_screen/widgets/available_operation.dart';

class ServerAvailableOperationsTable extends StatelessWidget {
  const ServerAvailableOperationsTable({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ServerAvailableCompetitionsBloc, ServerAvailableCompetitionsStates>(
      builder: (context, state) => state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (message) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Ошибка: $message"),
              const SizedBox(height: 10),
              NeutralButton(
                onPressed: () => context.read<ServerAvailableCompetitionsBloc>().add(const ServerAvailableCompetitonsEvents.loadAllCompetitions()),
                text: 'Обновить',
                leadingIcon: const Icon(Icons.refresh),
              )
            ],
          )
        ),
        competitionsLoaded: (operations) => operations.isNotEmpty 
        ? Padding(
          padding: const EdgeInsets.all(8.0),
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                scrolledUnderElevation: 0,
                backgroundColor: Colors.white,
                pinned: true,
                title: const Text("Соревнования на сервере"),
                actions: [
                  PopupMenuButton(
                    tooltip: "Доступные действия",
                    elevation: 8,
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        onTap: () => context.read<ServerAvailableCompetitionsBloc>().add(const ServerAvailableCompetitonsEvents.loadAllCompetitions()),
                        child: const ListTile(
                          leading: Icon(Icons.replay_sharp),
                          title: Text("Обновить")
                        )
                      ),
                      PopupMenuItem(
                        onTap: () => showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text("Вы действительно хотите удалить все соревнования с сервера?"),
                            actions: [
                              const CancelButton(),
                              PositiveButton(
                                onPressed: () {
                                  context.read<ServerAvailableCompetitionsBloc>().add(const ServerAvailableCompetitonsEvents.deleteAllCompetitions());
                                  Navigator.pop(context);
                                },
                                text: "Удалить"
                              )
                            ],
                          ),
                        ),
                        child: const ListTile(
                          leading: Icon(Icons.delete, color: Colors.red),
                          title: Text("Удалить всё")
                        )
                      )
                    ]
                  )
                ],
              ),
              SliverList.builder(
                itemCount: operations.length,
                itemBuilder: (context, index) => AvailableOperation(
                  opsMinData: operations[index],
                  onEditPressed: () => context.read<StartScreenBloc>().add(StartScreenEvents.downloadCompetition(id: operations[index].id)),
                  onDeletePressed: () => showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text("Вы действительно хотите удалить соревнование \"${operations[index].name}\" с сервера?"),
                      actions: [
                        const CancelButton(),
                        PositiveButton(
                          onPressed: () {
                            context.read<ServerAvailableCompetitionsBloc>().add(ServerAvailableCompetitonsEvents.deleteCompetition(id: operations[index].id));
                            Navigator.pop(context);
                          },
                          text: 'Удалить'
                        )
                      ],
                    ),
                  )
                )
              )
            ],
          ),
        )
        : Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("На сервере пока не сохранено никаких соревнований"),
              const SizedBox(height: 10),
              NeutralButton(
                onPressed: () => context.read<ServerAvailableCompetitionsBloc>().add(const ServerAvailableCompetitonsEvents.loadAllCompetitions()),
                text: 'Обновить',
                leadingIcon: const Icon(Icons.refresh),
              )
            ],
          ),
        )
      )
    );
  }
}