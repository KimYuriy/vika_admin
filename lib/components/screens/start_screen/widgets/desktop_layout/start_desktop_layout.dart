import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/start_screen/widgets/create_load_competitions/create_load_competitions.dart';
import 'package:vika_admin/components/screens/start_screen/widgets/local_saved_competitions/local_saved_operations_table.dart';
import 'package:vika_admin/components/screens/start_screen/widgets/server_available_competitions/server_available_operations_table.dart';

class StartDesktopLayout extends StatelessWidget {
  const StartDesktopLayout({super.key});

  @override
  Widget build(BuildContext context) => const Row(
    children: [
      Flexible(
        flex: 1,
        child: Column(
          children: [
            Flexible(
              flex: 1,
              child: ServerAvailableOperationsTable()
            ),
            SizedBox(height: 10),
            Flexible(
              flex: 1,
              child: LocalSavedOperationsTable()
            )
          ]
        )
      ),
      Flexible(
        flex: 2,
        child: CreateLoadCompetitions()
      )
    ]
  );
}