import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/start_screen/widgets/create_load_competitions/create_load_competitions.dart';
import 'package:vika_admin/components/screens/start_screen/widgets/local_saved_competitions/local_saved_operations_table.dart';
import 'package:vika_admin/components/screens/start_screen/widgets/server_available_competitions/server_available_operations_table.dart';

class StartMobileLayout extends StatefulWidget {
  const StartMobileLayout({super.key});

  @override
  State<StartMobileLayout> createState() => _StartMobileLayoutState();
}

class _StartMobileLayoutState extends State<StartMobileLayout> {
  int _selectedIndex = 0;

  final bodies = [
    const Center(
      child: CreateLoadCompetitions(),
    ),
    const Column(
      children: [
        Expanded(
          child: ServerAvailableOperationsTable()
        ),
        Expanded(
          child: LocalSavedOperationsTable()
        )
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: bodies.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.add_sharp),
            label: 'Создать'
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.save_as_sharp),
            label: 'К сохранённым'
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.red[300],
        onTap: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }
}