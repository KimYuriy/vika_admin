import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vika_admin/components/core/widgets/custom_button/cancel_button.dart';
import 'package:vika_admin/components/core/widgets/custom_button/parent/neutral_button.dart';
import 'package:vika_admin/components/core/widgets/custom_button/parent/positive_button.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/task_model.dart';
import 'package:vika_admin/components/screens/emulator_screen/logic/bloc/emulator_screen/emulator_screen_bloc.dart';
import 'package:vika_admin/components/screens/emulator_screen/logic/bloc/finish_task/finish_task_bloc.dart';

class FinishTaskDialog extends StatelessWidget {
  final TaskModel newTask;

  FinishTaskDialog({
    super.key,
    required this.newTask
  });

  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        "Подтвердите выполнение задания \"${newTask.name}\"",
        textAlign: TextAlign.center,
      ),
      content: BlocConsumer<FinishTaskBloc, FinishTaskStates>(
        listener: (context, state) => state.maybeWhen(
          passCodeChecked: (currentTask, passedActions) {
            context.read<EmulatorScreenBloc>().add(EmulatorScreenEvents.finishCurrentTask(
              currentTask: currentTask,
              passedActions: passedActions
            ));
            Navigator.pop(context);
            return null;
          },
          orElse: () => null,
        ),
        builder: (context, state) => state.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          dataUpdated: (passedActions, currentTask) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (passedActions.isNotEmpty)
                  SizedBox(
                    width: 300,
                    height: 400,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView(
                        children: passedActions.map((action) => CheckboxListTile(
                          contentPadding: const EdgeInsets.all(0),
                          title: Text(action.name),
                            value: action.passed,
                            onChanged: (newValue) {
                              context.read<FinishTaskBloc>().add(FinishTaskEvents.clickAction(id: action.id, newValue: newValue!));
                            }
                          )
                        ).toList()
                      )
                    ),
                  ),
                if (!newTask.allowPassWithoutCode)
                  TextField(
                    maxLength: 6,
                    controller: _controller,
                    keyboardType: TextInputType.number,
                    autofocus: true,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Код завершения задания'
                    ),
                  ),
                PositiveButton(
                  onPressed: () => context.read<FinishTaskBloc>().add(FinishTaskEvents.checkPassCode(passCode: newTask.allowPassWithoutCode? newTask.passCode! : _controller.value.text)),
                  text: newTask.allowPassWithoutCode? "Завершить задание" : "Ввод"
                ),
                const SizedBox(height: 10),
                const CancelButton()
              ],
            );
          },
          passCodeChecked: (_, __) => const Center(
            child: Text(
              "Код корректный, ищу следующую задачу...",
              textAlign: TextAlign.center,
            ),
          ),
          passCodeFailed: (currentTask, passedActions) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Ошибка! Проверьте правильность введённого кода!",
                  textAlign: TextAlign.center
                ),
                const SizedBox(height: 10),
                NeutralButton(
                  onPressed: () => context.read<FinishTaskBloc>().add(FinishTaskEvents.setCurrentTask(currentTask: currentTask, passedActions: passedActions)),
                  text: 'Ок'
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}