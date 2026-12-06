import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/tasks_table/widgets/task_info/hidden_briefing_qr_dialog.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/audio_tile.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/image_tile.dart';
import 'package:vika_lib/vika_lib.dart';

class TaskInfo extends StatefulWidget {
  final TaskModel task;
  final List<TaskModel> allTasks;
  final String teamClassName;
  final String competitionName;
  final bool hasPlot;
  final void Function(int id) onEditClicked;

  const TaskInfo({
    super.key,
    required this.task,
    required this.allTasks,
    required this.teamClassName,
    required this.hasPlot,
    required this.competitionName,
    required this.onEditClicked
  });

  @override
  State<TaskInfo> createState() => _TaskInfoState();
}

class _TaskInfoState extends State<TaskInfo> {
  bool _isExpanded = false;

  List<String> findPreviousTaskNames({ required List<TaskModel> allTasks, required List<int> prevTasksIDs }) {
    final result = <String>[];
    for (var task in allTasks) {
      if (prevTasksIDs.contains(task.id)) {
        result.add('${task.serialNumber}: ${task.name}');
      }
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final task = widget.task;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: const EdgeInsets.all(0),
              onTap: () => setState(() => _isExpanded = !_isExpanded),
              title: Text(
                "${task.serialNumber}: ${task.name!.toUpperCase()}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              leading: IconButton(
                onPressed: () => setState(() => _isExpanded = !_isExpanded),
                icon: Icon(_isExpanded ? Icons.arrow_drop_up : Icons.arrow_drop_down)
              ),
              trailing: IconButton(
                onPressed: () {
                  widget.onEditClicked(task.id);
                },
                icon: const Icon(Icons.edit)
              )
            ),
            if (_isExpanded) 
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (task.previousTasksIDs.isNotEmpty)
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(bottom: 5),
                          child: Text(
                            "Предыдущие задачи",
                            style: TextStyle(
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                        ...findPreviousTaskNames(
                          allTasks: widget.allTasks,
                          prevTasksIDs: task.previousTasksIDs
                        ).map((e) => Text(e))
                      ],
                    ),
                  if (task.mainBriefing != null && task.mainBriefing!.isNotEmpty)
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 15, bottom: 5),
                        child: Text(
                          "Основной брифинг",
                          style: TextStyle(
                            fontWeight: FontWeight.bold
                          ),
                        ),
                      ),
                      Text(
                        task.mainBriefing!,
                        textAlign: TextAlign.justify,
                      )
                    ],
                  ),
                  if (task.alternativeBriefing != null && task.alternativeBriefing!.isNotEmpty)
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 15, bottom: 5),
                          child: Text(
                            "Брифинг после смены статуса",
                            style: TextStyle(
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                        Text(
                          task.alternativeBriefing!,
                          textAlign: TextAlign.justify,
                        )
                      ],
                    ),
                  if (task.formalBriefing != null && task.formalBriefing!.isNotEmpty)
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 15, bottom: 5),
                          child: Text(
                            "Формальный брифинг",
                            style: TextStyle(
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                        Text(
                          task.formalBriefing!,
                          textAlign: TextAlign.justify,
                        )
                      ],
                    ),
                  if (task.hiddenBriefing != null)
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 15, bottom: 5),
                          child: Text(
                            "Скрытый брифинг",
                            style: TextStyle(
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                        if (task.hiddenBriefing!.text != null && task.hiddenBriefing!.text!.isNotEmpty)
                          Text(
                            task.hiddenBriefing!.text!,
                            textAlign: TextAlign.justify,
                          ),
                        ...task.hiddenBriefing!.images.map((image) => ImageTile(image: image)),
                        ...task.hiddenBriefing!.audios.map((audio) => AudioTile(audio: audio)),
                        TextButton.icon(
                          onPressed: () => showDialog(
                            context: context,
                            builder: (_) => HiddenBriefingQrDialog(
                              taskId: task.id,
                              taskName: task.name ?? 'Задание',
                            ),
                          ),
                          icon: const Icon(Icons.qr_code),
                          label: const Text('QR скрытого брифинга'),
                        ),
                      ],
                    ),
                  if (task.images.isNotEmpty)
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 15, bottom: 5),
                          child: Text(
                            "Изображения",
                            style: TextStyle(
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                        ...task.images.map((image) => ImageTile(image: image))
                      ]
                    ),
                  if (task.audios.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 15, bottom: 5),
                          child: Text(
                            "Аудиозаписи",
                            style: TextStyle(
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                        ...task.audios.map((audio) => AudioTile(audio: audio))
                      ],
                    ),
                  if (task.enemyInfo != null && task.enemyInfo!.isNotEmpty)
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 15, bottom: 5),
                          child: Text(
                            "Информация о противнике",
                            style: TextStyle(
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                        Text(
                          task.enemyInfo!,
                          textAlign: TextAlign.justify,
                        )
                      ],
                    ),
                  if (task.actions.isNotEmpty)
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 15, bottom: 5),
                          child: Text(
                            "Дополнительные действия",
                            style: TextStyle(
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                        ...task.actions.map((action) => Text("• ${action.name}"))
                      ],
                    ),
                  if (task.conditions.isNotEmpty)
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 15, bottom: 5),
                          child: Text(
                            "Условия для получения (${task.allConditionsRequired ? "Обязательные к выполнению все" : "Достаточно выполнения одного"})",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                        ...task.conditions.map((cond) => ListTile(
                          contentPadding: const EdgeInsets.all(0),
                          leading: Checkbox(value: cond.passed, onChanged: null),
                          title: Text(cond.name),
                        ))
                      ],
                    ),
                  if (!task.isEnding && !task.allowPassWithoutCode && task.passCode != null && task.passCode!.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 15, bottom: 5),
                        child: Text(
                          "Код прохождения",
                          style: TextStyle(
                            fontWeight: FontWeight.bold
                          ),
                        ),
                      ),
                      SelectableText(task.passCode!)
                    ],
                  )
                ],
              )
          ],
        ),
      ),
    );
  }
}