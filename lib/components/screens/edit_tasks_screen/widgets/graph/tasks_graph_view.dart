import 'package:flutter/material.dart';
import 'package:graphview/GraphView.dart';
import 'package:vika_lib/vika_lib.dart';

class TasksGraphView extends StatefulWidget {
  final List<TaskModel> tasks;
  final int? currentTaskID;
  final void Function(TaskModel)? onTaskClicked;

  const TasksGraphView({
    super.key,
    required this.tasks,
    this.currentTaskID,
    this.onTaskClicked
  });

  @override
  State<TasksGraphView> createState() => _TasksGraphViewState();
}

class _TasksGraphViewState extends State<TasksGraphView> {
  late Graph graph;
  OverlayEntry? _tooltipEntry;
  Offset _tooltipGlobalPos = Offset.zero;

  void _calculateNodes({required List<TaskModel> tasks}) {
    graph = Graph();
    for (final task in tasks) {
      final previousTasksIDs = [...task.previousTasksIDs];
      if (previousTasksIDs.isEmpty) {
        graph.addNode(Node.Id(task));
        continue;
      }
      for (final id in previousTasksIDs) {
        final fromTask = tasks.firstWhere((item) => item.id == id);
        graph.addEdge(Node.Id(fromTask), Node.Id(task));
      }
    }
  }

  Offset _globalToOverlay(Offset globalPos) {
    final overlay = Overlay.of(context);
    final renderBox = overlay.context.findRenderObject() as RenderBox?;
    if (renderBox == null) return globalPos;
    return renderBox.globalToLocal(globalPos);
  }

  void _insertOrUpdateTooltip({required TaskModel task, required Offset globalPos}) {
    _tooltipGlobalPos = globalPos;
    if (_tooltipEntry == null) {
      _tooltipEntry = OverlayEntry(
        builder: (ctx) {
          final local = _globalToOverlay(_tooltipGlobalPos) + const Offset(14, 6);
          return Positioned(
            left: local.dx,
            top: local.dy,
            child: IgnorePointer(
              ignoring: true,
              child: Material(
                color: Colors.transparent,
                elevation: 4,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.85),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        task.isEnding ? 'ФИНАЛ' : 'Галерея ${task.location}',
                        style: const TextStyle(color: Colors.white),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        task.name ?? '',
                        style: const TextStyle(color: Colors.white),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Основной брифинг: ${task.mainBriefing}',
                        style: const TextStyle(color: Colors.white),
                      ),
                      if (task.alternativeBriefing != null && task.alternativeBriefing!.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            'Альтернативный брифинг: ${task.alternativeBriefing}',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      if (task.formalBriefing != null && task.formalBriefing!.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            'Формальный брифинг: ${task.mainBriefing}',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      if (task.enemyInfo != null && task.enemyInfo!.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            'Информация о противнике: ${task.enemyInfo}',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      if (!task.isEnding)
                        Text(
                          'Код завершения: ${task.passCode}',
                          style: const TextStyle(color: Colors.white),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
      final overlay = Overlay.of(context);
      overlay.insert(_tooltipEntry!);
    } else {
      _tooltipEntry!.markNeedsBuild();
    }
  }

  void _removeTooltip() {
    _tooltipEntry?.remove();
    _tooltipEntry = null;
  }

  Widget nodeWidget({required BuildContext context, required TaskModel task}) {
    return MouseRegion(
      onEnter: (event) {
        _insertOrUpdateTooltip(task: task, globalPos: event.position);
      },
      onHover: (event) {
        _insertOrUpdateTooltip(task: task, globalPos: event.position);
      },
      onExit: (event) {
        _removeTooltip();
      },
      child: InkWell(
        onTap: widget.onTaskClicked != null
        ? () => widget.onTaskClicked!(task)
        : null,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: Colors.black),
            color: widget.currentTaskID != null && task.id == widget.currentTaskID ? Colors.blueGrey[200] : Colors.white
          ),
          child: Text('${task.serialNumber}: ${task.name}')
        ),
      ),
    );
  }

  @override
  void dispose() {
    _removeTooltip();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tasks = [...widget.tasks];
    _calculateNodes(tasks: tasks);
    return tasks.isNotEmpty
    ? MouseRegion(
      cursor: SystemMouseCursors.click,
      child: InteractiveViewer(
        boundaryMargin: const EdgeInsets.all(50),
        constrained: false,
        scaleEnabled: false,
        child: GraphView(
          graph: graph,
          algorithm: SugiyamaAlgorithm(SugiyamaConfiguration()..orientation = SugiyamaConfiguration.ORIENTATION_TOP_BOTTOM),
          builder: (node) {
            final task = node.key!.value as TaskModel;
            return nodeWidget(context: context, task: task);
          }
        ),
      ),
    )
    : const Text('Добавьте задание для отображения графа');
  }
}