import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vika_admin/components/core/widgets/custom_button/cancel_button.dart';
import 'package:vika_admin/components/core/widgets/custom_button/parent/neutral_button.dart';
import 'package:vika_admin/components/core/widgets/custom_button/parent/positive_button.dart';
import 'package:vika_admin/components/screens/start_screen/logic/bloc/start_screen_bloc.dart';
import 'package:vika_admin/components/screens/start_screen/widgets/local_saved_competitions/local_saved_operations_bloc/local_saved_competitions_bloc.dart';
import 'package:vika_admin/components/screens/start_screen/widgets/available_operation.dart';

class LocalSavedOperationsTable extends StatelessWidget {
  const LocalSavedOperationsTable({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocalSavedCompetitionsBloc, LocalSavedCompetitionsStates>(
      builder: (context, state) => state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (message) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Ошибка: $message"),
              const SizedBox(height: 10),
              NeutralButton(
                onPressed: () => context.read<LocalSavedCompetitionsBloc>().add(const LocalSavedCompetitionsEvents.loadSavedCompetitions()),
                text: 'Обновить'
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
                title: const Text("Соревнования на устройстве"),
                actions: [
                  IconButton(
                    tooltip: 'Удалить все',
                    onPressed: () => showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text("Вы действительно хотите удалить все сохранённые соревнования?\nОтменить это действие будет невозможно!"),
                        actions: [
                          const CancelButton(),
                          PositiveButton(
                            onPressed: () {
                              context.read<LocalSavedCompetitionsBloc>().add(const LocalSavedCompetitionsEvents.deleteAllCompetitions());
                              Navigator.pop(context);
                            },
                            text: 'Удалить'
                          )
                        ],
                      )
                    ),
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    )
                  )
                ],
              ),
              SliverList.builder(
                itemCount: operations.length,
                itemBuilder: (context, index) => AvailableOperation(
                  opsMinData: operations[index],
                  onDeletePressed:() => showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text("Вы действительно хотите удалить соревнование \"${operations[index].name}\"?"),
                      actions: [
                        const CancelButton(),
                        PositiveButton(
                          onPressed: () {
                            context.read<LocalSavedCompetitionsBloc>().add(LocalSavedCompetitionsEvents.deleteSelectedCompetitions(id: operations[index].id));
                            Navigator.of(context).pop('dialog');
                          },
                          text: 'Удалить'
                        )
                      ],
                    ),
                  ),
                  onEditPressed: () => context.read<StartScreenBloc>().add(StartScreenEvents.loadCompetitionFromAppMemory(id: operations[index].id))
                )
              )
            ],
          ),
        )
        : const Center(child: Text("Локально пока не сохранено никаких соревнований"))
      ),
    );
  }
}