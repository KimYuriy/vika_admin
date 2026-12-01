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

// import 'package:flutter/material.dart';
// import 'package:graphview/GraphView.dart';
// import 'package:vika_lib/vika_lib.dart';

// class TasksGraphView extends StatefulWidget {
//   final List<TaskModel> tasks;
//   final int? currentTaskID;
//   final void Function(TaskModel)? onTaskClicked;

//   const TasksGraphView({
//     super.key,
//     required this.tasks,
//     this.currentTaskID,
//     this.onTaskClicked
//   });

//   @override
//   State<TasksGraphView> createState() => _TasksGraphViewState();
// }

// class _TasksGraphViewState extends State<TasksGraphView> {
//   late Graph graph;
//   OverlayEntry? _tooltipEntry;
//   Offset _tooltipGlobalPos = Offset.zero;

//   void _calculateNodes({required List<TaskModel> tasks}) {
//     graph = Graph();

//     // Будем хранить все узлы
//     for (final task in tasks) {
//       graph.addNode(Node.Id(task));
//     }

//     for (final task in tasks) {
//       final previousTasksIDs = [...task.previousTasksIDs];
//       if (previousTasksIDs.isEmpty) continue;

//       for (final id in previousTasksIDs) {
//         final fromTask = tasks.firstWhere((item) => item.id == id);

//         // Если у задачи есть условия — добавляем один узел для всех условий
//         if (task.conditions.isNotEmpty) {
//           final conditionsNode = Node.Id('conditions_${task.id}'); // Уникальный узел для всех условий задачи
//           graph.addNode(conditionsNode);
//           graph.addEdge(Node.Id(fromTask), conditionsNode);
//           graph.addEdge(conditionsNode, Node.Id(task));
//         } else {
//           // Прямое соединение, если нет условий
//           graph.addEdge(Node.Id(fromTask), Node.Id(task));
//         }
//       }
//     }
//   }

//   Offset _globalToOverlay(Offset globalPos) {
//     final overlay = Overlay.of(context);
//     final renderBox = overlay.context.findRenderObject() as RenderBox?;
//     if (renderBox == null) return globalPos;
//     return renderBox.globalToLocal(globalPos);
//   }

//   void _insertOrUpdateTooltipForCondition({
//     required Offset globalPos,
//     required List<ConditionModel> conditions,
//   }) {
//     _tooltipGlobalPos = globalPos;
//     if (_tooltipEntry == null) {
//       _tooltipEntry = OverlayEntry(
//         builder: (ctx) {
//           final local = _globalToOverlay(_tooltipGlobalPos) + const Offset(14, 6);
//           return Positioned(
//             left: local.dx,
//             top: local.dy,
//             child: IgnorePointer(
//               ignoring: true,
//               child: Material(
//                 color: Colors.transparent,
//                 elevation: 4,
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//                   decoration: BoxDecoration(
//                     color: Colors.black.withValues(alpha: 0.85),
//                     borderRadius: BorderRadius.circular(6),
//                   ),
//                   constraints: const BoxConstraints(maxWidth: 250),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       for (final condition in conditions)
//                         Column(
//                           mainAxisSize: MainAxisSize.min,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'УСЛОВИЕ: ${condition.name}',
//                               style: const TextStyle(color: Colors.yellow, fontWeight: FontWeight.bold),
//                             ),
//                             const SizedBox(height: 2),
//                             Text(
//                               'Статус: ${condition.passed ? "✅ Выполнено" : "❌ Не выполнено"}',
//                               style: const TextStyle(color: Colors.white),
//                             ),
//                             const SizedBox(height: 4),
//                           ],
//                         ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       );
//       final overlay = Overlay.of(context);
//       overlay.insert(_tooltipEntry!);
//     } else {
//       _tooltipEntry!.markNeedsBuild();
//     }
//   }

//   void _insertOrUpdateTooltipForTask({
//     required Offset globalPos,
//     required TaskModel task,
//   }) {
//     _tooltipGlobalPos = globalPos;
//     if (_tooltipEntry == null) {
//       _tooltipEntry = OverlayEntry(
//         builder: (ctx) {
//           final local = _globalToOverlay(_tooltipGlobalPos) + const Offset(14, 6);
//           return Positioned(
//             left: local.dx,
//             top: local.dy,
//             child: IgnorePointer(
//               ignoring: true,
//               child: Material(
//                 color: Colors.transparent,
//                 elevation: 4,
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//                   decoration: BoxDecoration(
//                     color: Colors.black.withOpacity(0.85),
//                     borderRadius: BorderRadius.circular(6),
//                   ),
//                   constraints: const BoxConstraints(maxWidth: 250),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         task.isEnding ? 'ФИНАЛ' : 'Галерея ${task.location}',
//                         style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//                       ),
//                       const SizedBox(height: 2),
//                       Text(
//                         task.name ?? '',
//                         style: const TextStyle(color: Colors.white),
//                       ),
//                       const SizedBox(height: 2),
//                       Text(
//                         'Основной брифинг: ${task.mainBriefing}',
//                         style: const TextStyle(color: Colors.white),
//                       ),
//                       if (task.alternativeBriefing != null && task.alternativeBriefing!.isNotEmpty)
//                         Padding(
//                           padding: const EdgeInsets.only(top: 2),
//                           child: Text(
//                             'Альтернативный брифинг: ${task.alternativeBriefing}',
//                             style: const TextStyle(color: Colors.white),
//                           ),
//                         ),
//                       if (task.formalBriefing != null && task.formalBriefing!.isNotEmpty)
//                         Padding(
//                           padding: const EdgeInsets.only(top: 2),
//                           child: Text(
//                             'Формальный брифинг: ${task.formalBriefing}',
//                             style: const TextStyle(color: Colors.white),
//                           ),
//                         ),
//                       if (task.enemyInfo != null && task.enemyInfo!.isNotEmpty)
//                         Padding(
//                           padding: const EdgeInsets.only(top: 2),
//                           child: Text(
//                             'Информация о противнике: ${task.enemyInfo}',
//                             style: const TextStyle(color: Colors.white),
//                           ),
//                         ),
//                       if (!task.isEnding)
//                         Text(
//                           'Код завершения: ${task.passCode}',
//                           style: const TextStyle(color: Colors.white),
//                         ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       );
//       final overlay = Overlay.of(context);
//       overlay.insert(_tooltipEntry!);
//     } else {
//       _tooltipEntry!.markNeedsBuild();
//     }
//   }

//   void _removeTooltip() {
//     _tooltipEntry?.remove();
//     _tooltipEntry = null;
//   }

//   Widget _buildTaskNode({required BuildContext context, required TaskModel task}) {
//     return MouseRegion(
//       onEnter: (event) {
//         _insertOrUpdateTooltipForTask(task: task, globalPos: event.position);
//       },
//       onHover: (event) {
//         _insertOrUpdateTooltipForTask(task: task, globalPos: event.position);
//       },
//       onExit: (event) {
//         _removeTooltip();
//       },
//       child: InkWell(
//         onTap: widget.onTaskClicked != null
//             ? () => widget.onTaskClicked!(task)
//             : null,
//         child: Container(
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(4),
//             border: Border.all(color: Colors.black),
//             color: widget.currentTaskID != null && task.id == widget.currentTaskID
//                 ? Colors.blueGrey[200]
//                 : Colors.white,
//           ),
//           constraints: const BoxConstraints(minWidth: 100),
//           child: Text(
//             '${task.serialNumber}: ${task.name}',
//             textAlign: TextAlign.center,
//             style: const TextStyle(fontSize: 12),
//             maxLines: 2,
//             overflow: TextOverflow.ellipsis,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildConditionNode({required List<ConditionModel> conditions}) {
//     return MouseRegion(
//       onEnter: (event) {
//         // Показываем тултип для всех условий
//         if (conditions.isNotEmpty) {
//           _insertOrUpdateTooltipForCondition(conditions: conditions, globalPos: event.position);
//         }
//       },
//       onHover: (event) {
//         // Показываем тултип для всех условий
//         if (conditions.isNotEmpty) {
//           _insertOrUpdateTooltipForCondition(conditions: conditions, globalPos: event.position);
//         }
//       },
//       onExit: (event) {
//         _removeTooltip();
//       },
//       child: Container(
//         width: 80,
//         height: 80,
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           shape: BoxShape.circle,
//           border: Border.fromBorderSide(BorderSide(color: Colors.grey)),
//         ),
//         child: Center(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start, // Выравнивание по левому краю
//             children: [
//               for (final condition in conditions)
//                 Text(
//                   '${condition.passed ? '+' : '-'}: ${condition.name}',
//                   style: const TextStyle(fontSize: 10, color: Colors.black),
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _removeTooltip();
//     super.dispose();
//   }

//   @override
// Widget build(BuildContext context) {
//   final tasks = [...widget.tasks];
//   _calculateNodes(tasks: tasks);
//   return tasks.isNotEmpty
//       ? MouseRegion(
//           cursor: SystemMouseCursors.click,
//           child: InteractiveViewer(
//             boundaryMargin: const EdgeInsets.all(50),
//             constrained: false,
//             scaleEnabled: false,
//             child: GraphView(
//               animated: false,
//               graph: graph,
//               algorithm: SugiyamaAlgorithm(SugiyamaConfiguration()
//                 ..orientation = SugiyamaConfiguration.ORIENTATION_TOP_BOTTOM),
//               builder: (node) {
//                 final key = node.key!.value;

//                 if (key is TaskModel) {
//                   return _buildTaskNode(context: context, task: key);
//                 } else if (key is String && key.startsWith('conditions_')) {
//                   final taskId = int.parse(key.substring('conditions_'.length));
//                   final task = tasks.firstWhere((t) => t.id == taskId);
//                   return _buildConditionNode(conditions: task.conditions);
//                 }
//                 return const SizedBox.shrink();
//               },
//             ),
//           ),
//         )
//       : const Text('Добавьте задание для отображения графа');
// }
// }