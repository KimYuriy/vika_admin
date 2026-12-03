import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vika_admin/components/core/widgets/custom_button/cancel_button.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/bloc/edit_competition/edit_competition_bloc.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/tasks_table/args_data/args_data.dart';
import 'package:vika_admin/components/core/utils/task_utils.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/graph/tasks_graph_view.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/logic/bloc/edit_tasks/edit_tasks_bloc.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/edit_task_form.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';

class EditTasksScreen extends StatefulWidget {
  static const route = '/edit-tasks';

  const EditTasksScreen({super.key});

  @override
  State<EditTasksScreen> createState() => _EditTasksScreenState();
}

class _EditTasksScreenState extends State<EditTasksScreen> with TickerProviderStateMixin, AutomaticKeepAliveClientMixin<EditTasksScreen> {
  TabController? _tabController;
  int _currentTabIndex = 0;
  int? _taskID;
  bool _shouldSelectInitialTab = true;
    
  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    if (_tabController != null) {
      _tabController!.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final args = ModalRoute.of(context)!.settings.arguments as EditTaskScreenArguments;
    final bloc = context.read<EditTasksBloc>();

    _taskID = args.taskID;

    return SafeArea(
      child: BlocConsumer<EditTasksBloc, EditTasksStates>(
        listener: (context, state) => state.maybeWhen(
          loaded: (tasks, saving) {
            if (saving) {
              context.read<EditCompetitionBloc>().add(EditCompetitionEvents.addMultipleTasks(classID: args.teamClassID, tasks: tasks));
              Navigator.pop(context);
            }
            return null;
          },
          orElse: () => null
        ),
        builder: (context, state) => state.when(
          loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
          loaded: (tasks, _) {
            if (_tabController != null) {
              _tabController!.dispose();
            }
            _tabController = TabController(length: tasks.length, vsync: this);
            
            if (_currentTabIndex > tasks.length - 1) {
              _currentTabIndex = 0;
            }

            if (_shouldSelectInitialTab && _taskID != null) {
              final taskIndex = tasks.indexWhere((item) => item.id == _taskID);
              if (taskIndex != -1) {
                _currentTabIndex = taskIndex;
                _shouldSelectInitialTab = false;
              }
            }

            if (tasks.isNotEmpty && _currentTabIndex != 0) {
              _tabController!.animateTo(_currentTabIndex);
            }
            return DefaultTabController(
              length: tasks.length,
              child: Scaffold(
                backgroundColor: Colors.white,
                appBar: AppBar(
                  scrolledUnderElevation: 0,
                  backgroundColor: Colors.red,
                  title: Text(args.className),
                  actions: [
                    if (args.hasPlot && Platform.isAndroid || Platform.isIOS || MediaQuery.of(context).size.width <= 600)
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: IconButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text('Граф упражнений класса "${args.className}"'),
                                content: SizedBox(
                                  width: MediaQuery.of(context).size.width * 0.9,
                                  child: TasksGraphView(
                                    tasks: tasks,
                                    currentTaskID: tasks[_currentTabIndex].id,
                                    onTaskClicked: (task) {
                                      final taskIndex = tasks.indexWhere((item) => item.id == task.id);
                                      setState(() {
                                        _currentTabIndex = taskIndex;
                                      });
                                      Navigator.pop(context);
                                    },
                                  ),
                                ),
                                actions: const [CancelButton()]
                              )
                            );
                          },
                          icon: const Icon(Icons.account_tree)
                        )
                      ),
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: IconButton(  //!
                        tooltip: 'Добавить задание',
                        onPressed: () {
                          _currentTabIndex = tasks.length;
                          bloc.add(const EditTasksEvents.addTask());
                        },
                        icon: const Icon(Icons.add)
                      ),
                    ),
                    IconButton(
                      tooltip: 'Сохранить',
                      onPressed: () {
                        bloc.add(const EditTasksEvents.emitCurrentData(saving: true));
                      },
                      icon: const Icon(Icons.save)
                    )
                  ],
                  bottom: TabBar(
                    controller: _tabController,
                    isScrollable: true,
                    onTap: (index) {
                      setState(() {
                        _shouldSelectInitialTab = false; // ← блокируем автовыбор по _taskID
                        _currentTabIndex = index;
                    });
                      bloc.add(const EditTasksEvents.emitCurrentData());
                    },
                    tabs: List.generate(
                      tasks.length,
                      (index) => Tab(
                        icon: const Icon(Icons.edit_document),
                        text: (tasks[index].name != null && tasks[index].name!.isNotEmpty) ? '${tasks[index].serialNumber}: ${tasks[index].name}' : 'Задача ${index + 1}',
                      )
                    )
                  )
                ),
                body: Form(
                  child: tasks.isEmpty
                  ? const Center(child: Text('Нажмите "+", чтобы добавить задание'))
                  : Row(
                    children: [
                      Expanded(
                        child: TabBarView(
                          controller: _tabController,
                          physics: const NeverScrollableScrollPhysics(),
                          children: List.generate(
                            tasks.length,
                            (index) {
                              return Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  children: [
                                    EditTaskInherited(
                                      allTasks: tasks,
                                      task: tasks[index],
                                      hasPlot: args.hasPlot,
                                      possibleConditions: TaskUtils.getPossibleConditions(
                                        allTasks: tasks,
                                        previousTasksIDs: tasks[index].previousTasksIDs,
                                        // id: tasks[index].id
                                      ),
                                      possiblePreviousTasks: TaskUtils.getPossiblePreviousTasks(
                                        allTasks: tasks,
                                        taskID: tasks[index].id
                                      ),
                                    
                                      onSerialNumberChanged: (taskID, serialNumber) {
                                        bloc.add(EditTasksEvents.changeSerialNumber(id: taskID, number: serialNumber));
                                      },
                                      onNameChanged: (taskID, name) {
                                        bloc.add(EditTasksEvents.changeTaskName(id: taskID, name: name));
                                      },
                                      onIsEndingChanged: (taskID, isEnding) {
                                        bloc.add(EditTasksEvents.changeIsEnding(id: taskID, isEnding: isEnding));
                                      },
                                      onLocationChanged: (taskID, location) {
                                        bloc.add(EditTasksEvents.changeLocation(id: taskID, location: location));
                                      },
                                      onAllowPassWithoutCodeChanged: (taskID, allowPassWithoutCode) {
                                        bloc.add(EditTasksEvents.allowPassWithoutCode(id: taskID, allow: allowPassWithoutCode));
                                      },
                                      onPassCodeChanged: (taskID, passCode) {
                                        bloc.add(EditTasksEvents.changePassCode(id: taskID, code: passCode));
                                      },
                                      onMainBriefingChanged: (taskID, mainBriefing) {
                                        bloc.add(EditTasksEvents.changeMainBriefing(id: taskID, briefing: mainBriefing));
                                      },
                                      onAlternativeBriefingChanged: (taskID, alternativeBriefing) {
                                        bloc.add(EditTasksEvents.changeAlternativeBriefing(id: taskID, briefing: alternativeBriefing));
                                      },
                                      onFormalBriefingChanged: (taskID, formalBriefing) {
                                        bloc.add(EditTasksEvents.changeFormalBriefing(id: taskID, briefing: formalBriefing));
                                      },
                                      onAddHiddenBriefing: (taskID) {
                                        bloc.add(EditTasksEvents.addHiddenBriefing(id: taskID));
                                      },
                                      onDeleteHiddenBriefing: (taskID) {
                                        bloc.add(EditTasksEvents.deleteHiddenBriefing(id: taskID));
                                      },
                                      onHiddenBriefingTextChanged: (taskID, text) {
                                        bloc.add(EditTasksEvents.changeHiddenBriefingText(id: taskID, text: text));
                                      },
                                      onAddHiddenImages: (taskID) {
                                        bloc.add(EditTasksEvents.addHiddenImages(id: taskID));
                                      },
                                      onDeleteHiddenImage: (taskID, imageID) {
                                        bloc.add(EditTasksEvents.deleteHiddenImage(taskID: taskID, imageID: imageID));
                                      },
                                      onAddHiddenAudios: (taskID) {
                                        bloc.add(EditTasksEvents.addHiddenAudios(id: taskID));
                                      },
                                      onChangeHiddenAudioName: (taskID, audioID, name) {
                                        bloc.add(EditTasksEvents.changeHiddenAudioName(taskID: taskID, audioID: audioID, name: name));
                                      },
                                      onDeleteHiddenAudio: (taskID, audioID) {
                                        bloc.add(EditTasksEvents.deleteHiddenAudio(taskID: taskID, audioID: audioID));
                                      },
                                      onEnemyInfoChanged: (taskID, enemyInfo) {
                                        bloc.add(EditTasksEvents.changeEnemyInfo(id: taskID, info: enemyInfo));
                                      },
                                      onAddImages: (taskID) {
                                        bloc.add(EditTasksEvents.addImages(id: taskID));
                                      },
                                      onDeleteImage: (taskID, imageID) {
                                        bloc.add(EditTasksEvents.deleteImage(taskID: taskID, imageID: imageID));
                                      },
                                      onAddAudios: (taskID) {
                                        bloc.add(EditTasksEvents.addAudios(id: taskID));
                                      },
                                      onChangeAudioName: (taskID, audioID, name) {
                                        bloc.add(EditTasksEvents.changeAudioName(taskID: taskID, audioID: audioID, name: name));
                                      },
                                      onDeleteAudio: (taskID, audioID) {
                                        bloc.add(EditTasksEvents.deleteAudio(taskID: taskID, audioID: audioID));
                                      },
                                      onAddAction: (taskID, action) {
                                        bloc.add(EditTasksEvents.addAction(id: taskID, action: action));
                                      },
                                      onEditAction: (taskID, actionID, action) {
                                        bloc.add(EditTasksEvents.editAction(taskID: taskID, actionID: actionID, action: action));
                                      },
                                      onDeleteAction: (taskID, actionID) {
                                        bloc.add(EditTasksEvents.deleteAction(taskID: taskID, actionID: actionID));
                                      },
                                      onAddPreviousTask: (taskID, prevTaskID) {
                                        bloc.add(EditTasksEvents.addPreviousTask(taskID: taskID, prevTaskID: prevTaskID));
                                      },
                                      onDeletePreviousTask: (taskID, prevTaskID) {
                                        bloc.add(EditTasksEvents.deletePreviousTask(taskID: taskID, prevTaskID: prevTaskID));
                                      },
                                      onToggleAllRequired: (taskID, allConditionsRequired) {
                                        bloc.add(EditTasksEvents.checkAllConditionsRequired(id: taskID, marked: allConditionsRequired));
                                      },
                                      onAddCondition: (taskID, action) {
                                        bloc.add(EditTasksEvents.addConditionFromAction(id: taskID, action: action));
                                      },
                                      onMarkCondition: (taskID, conditionID, marked) {
                                        bloc.add(EditTasksEvents.markCondition(taskID: taskID, conditionID: conditionID, marked: marked));
                                      },
                                      onDeleteCondition: (taskID, conditionID) {
                                        bloc.add(EditTasksEvents.deleteCondition(taskID: taskID, conditionID: conditionID));
                                      },
                                    
                                      child: const Expanded(child: EditTaskForm())
                                    ),
                                    const Padding(
                                      padding: EdgeInsets.symmetric(vertical: 10),
                                      child: Divider(),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(bottom: 10),
                                      child: TextButton.icon(
                                        onPressed: () => bloc.add(EditTasksEvents.deleteTask(id: tasks[index].id)),
                                        label: const Text('Удалить упражнение'),
                                        icon: const Icon(Icons.delete, color: Colors.red),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }
                          )
                        ),
                      ),
                      if (args.hasPlot && MediaQuery.of(context).size.width > 600)
                        Expanded(child: TasksGraphView(
                          tasks: tasks,
                          currentTaskID: tasks[_currentTabIndex].id,
                          onTaskClicked: (task) {
                            final taskIndex = tasks.indexWhere((item) => item.id == task.id);
                            setState(() {
                              _currentTabIndex = taskIndex;
                            });
                          },
                        ))
                    ],
                  )
                ),
              ),
            );
          }
        )
      ),
    );
  }
}