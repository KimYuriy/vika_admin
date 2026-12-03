import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vika_admin/components/core/widgets/custom_button/cancel_button.dart';
import 'package:vika_admin/components/core/widgets/custom_button/parent/neutral_button.dart';
import 'package:vika_admin/components/core/widgets/custom_button/parent/positive_button.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/audio_tile.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/graph/tasks_graph_view.dart';
import 'package:vika_admin/components/screens/emulator_screen/logic/bloc/emulator_screen/emulator_screen_bloc.dart';
import 'package:vika_admin/components/screens/emulator_screen/logic/bloc/finish_task/finish_task_bloc.dart';
import 'package:vika_admin/components/screens/emulator_screen/logic/data/emulator_screen_arguments.dart';
import 'package:vika_admin/components/screens/emulator_screen/widgets/finish_task/finish_task_dialog.dart';
import 'package:vika_admin/components/screens/emulator_screen/widgets/hidden_briefing_dialog.dart';
import 'package:vika_admin/components/core/widgets/image_expanded_dialog.dart';
import 'package:vika_admin/components/screens/emulator_screen/widgets/text_briefing_component.dart';
import 'package:vika_lib/vika_lib.dart';

class EmulatorScreen extends StatefulWidget {
  static const route = '/emulator';

  const EmulatorScreen({super.key});

  @override
  State<EmulatorScreen> createState() => _EmulatorScreenState();
}

class _EmulatorScreenState extends State<EmulatorScreen> {
  List<DropdownMenuItem<String>> _getItems({required TaskModel task}) => [
    const DropdownMenuItem(value: 'main', child: Text('Основной брифинг')),
    if (task.alternativeBriefing != null && task.alternativeBriefing!.isNotEmpty)
      const DropdownMenuItem(value: 'alternative', child: Text('Альтернативный брифинг')),
    if (task.formalBriefing != null && task.formalBriefing!.isNotEmpty)
      const DropdownMenuItem(value: 'formal', child: Text('Формальный брифинг'))
  ];

  String _selectedValue = 'main';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as EmulatorScreenArguments;
    return SafeArea(
      child: BlocBuilder<EmulatorScreenBloc, EmulatorScreenStates>(
        builder: (context, state) => Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.red,
            scrolledUnderElevation: 0,
            title: Text('Эмулятор класса ${args.className}'),
            actions: state.maybeWhen(
              loaded: (task) => [
                if (Platform.isAndroid || Platform.isIOS || MediaQuery.of(context).size.width <= 600)
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: IconButton(
                      tooltip: 'Граф упражнений',
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            content: SizedBox(
                              width: MediaQuery.of(context).size.width * 0.9,
                              child: TasksGraphView(
                                tasks: args.tasks,
                                currentTaskID: task.id
                              ),
                            ),
                            actions: const [CancelButton()]
                          )
                        );
                      },
                      icon: const Icon(Icons.account_tree)
                    )
                  ),
                Tooltip(
                  message: 'Варианты брифингов',
                  child: DropdownButton(
                    items: _getItems(task: task),
                    value: _selectedValue,
                    onChanged: (task.alternativeBriefing != null && task.alternativeBriefing!.isNotEmpty) || (task.formalBriefing != null && task.formalBriefing!.isNotEmpty)
                    ? (value) {
                      setState(() => _selectedValue = value as String);
                    }
                    : null
                  ),
                )
              ],
              orElse: () => null
            )
          ),
          body: state.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            loaded: (task) => Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Flexible(
                  flex: 1,
                  child: Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(10),
                      child: _selectedValue == 'formal'
                      ? Text(task.formalBriefing!)
                      : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (task.location != null && task.location!.isNotEmpty && !task.isEnding)
                            TextBriefingComponent(
                              title: "Информация о локации",
                              content: task.location!
                            ),
                          if (task.audios.isNotEmpty)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Padding(
                                  padding: EdgeInsets.only(top: 15),
                                  child: Text(
                                    "Аудиозаписи",
                                    textAlign: TextAlign.justify,
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 20
                                    )
                                  ),
                                ),
                                ...task.audios.map((audio) => AudioTile(audio: audio))
                              ],
                            ),
                            const SizedBox(height: 10),
                            TextBriefingComponent(
                              title: "Основная задача",
                              content: _selectedValue == 'alternative' && task.alternativeBriefing != null ? task.alternativeBriefing! : task.mainBriefing!,
                            ),
                            if (task.images.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 10.0),
                                child: SizedBox(
                                  height: 170,
                                  child: ListView.builder(
                                    shrinkWrap: true,
                                    itemCount: task.images.length,
                                    scrollDirection: Axis.horizontal,
                                    itemBuilder: (context, index) {
                                      final source = Uint8List.fromList(base64.decode(task.images[index].stringifiedUint8ListFile).cast<int>());
                                      return TextButton(
                                        onPressed: () => showDialog(
                                          context: context,
                                          builder: (_) => ImageExpandedDialog(source: source)
                                        ),
                                        child: Image.memory(
                                          source,
                                          height: 170
                                        )
                                      );
                                    }
                                  )
                                ),
                              ),
                              if (task.enemyInfo != null && task.enemyInfo!.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 10.0),
                                child: TextBriefingComponent(
                                  title: "Информация о противнике",
                                  content: task.enemyInfo!,
                                ),
                              ),
                              if (task.actions.isNotEmpty)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const SizedBox(height: 15),
                                    const Padding(
                                      padding: EdgeInsets.only(top: 15, bottom: 5),
                                      child: Text(
                                        "Дополнительные задачи",
                                        textAlign: TextAlign.justify,
                                        style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 20
                                        )
                                      ),
                                    ),
                                    ...task.actions.map((action) => Padding(
                                      padding: const EdgeInsets.only(bottom: 10.0),
                                      child: Text(
                                        action.name,
                                        textAlign: TextAlign.justify,
                                        style: const TextStyle(fontSize: 20)
                                      ),
                                    ))
                                  ]
                                ),
                            ],
                      ),
                    ),
                  ),
                ),
                if (MediaQuery.of(context).size.width > 600)
                  Flexible(
                    flex: 1,
                    child: TasksGraphView(
                      tasks: args.tasks,
                      currentTaskID: task.id,
                    )
                  )
              ],
            ),
            errorLoading: (task) => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Ошибка поиска следующего задания'),
                  const SizedBox(height: 10),
                  NeutralButton(
                    onPressed: () {
                      context.read<EmulatorScreenBloc>().add(EmulatorScreenEvents.loadTask(newTask: task));
                    },
                    text: 'Вернуться'
                  )
                ],
              ),
            ),
            searchingNext: () => const Center(child: CircularProgressIndicator())
          ),
          persistentFooterAlignment: AlignmentDirectional.center,
          persistentFooterButtons: state.maybeWhen(
            loaded: (task) => [
              if (task.hiddenBriefing != null)
                NeutralButton(
                  onPressed: () => showDialog(
                    context: context,
                    builder: (_) => HiddenBriefingDialog(briefing: task.hiddenBriefing!),
                  ),
                  text: 'Открыть скрытое',
                ),
              PositiveButton(
                onPressed: () {
                  context.read<FinishTaskBloc>().add(FinishTaskEvents.setCurrentTask(currentTask: task));
                  showDialog(
                    context: context,
                    builder: (_) => FinishTaskDialog(newTask: task)
                  );
                },
                text: 'Завершить текущее задание'
              )
            ],
            orElse: () => null
          )
        )
      ),
    );
  }
}