$root = "c:\\Users\\komra\\Documents\\_TRF\\vika_admin\\lib\\components\\screens\\edit_tasks_screen\\common"
New-Item -ItemType Directory -Path $root -Force | Out-Null

Set-Content -Path "$root\serial_number_field.dart" -Encoding UTF8 -Value @'
import 'package:flutter/material.dart';

class SerialNumberField extends StatelessWidget {
  final String initialValue;
  final ValueChanged<String> onChanged;

  const SerialNumberField({
    super.key,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextFormField(
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          labelText: 'Порядковый номер',
        ),
        initialValue: initialValue,
        keyboardType: TextInputType.number,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Обязательное поле';
          }
          return null;
        },
        onChanged: onChanged,
      ),
    );
  }
}
'@

Set-Content -Path "$root\task_name_field.dart" -Encoding UTF8 -Value @'
import 'package:flutter/material.dart';

class TaskNameField extends StatelessWidget {
  final String initialValue;
  final ValueChanged<String> onChanged;

  const TaskNameField({
    super.key,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextFormField(
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          labelText: 'Название',
        ),
        initialValue: initialValue,
        textCapitalization: TextCapitalization.sentences,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Обязательное поле';
          }
          return null;
        },
        onChanged: onChanged,
      ),
    );
  }
}
'@

Set-Content -Path "$root\ending_checkbox.dart" -Encoding UTF8 -Value @'
import 'package:flutter/material.dart';

class EndingCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const EndingCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: CheckboxListTile(
        title: const Text('Концовка'),
        value: value,
        onChanged: (v) => onChanged(v!),
      ),
    );
  }
}
'@

Set-Content -Path "$root\location_field.dart" -Encoding UTF8 -Value @'
import 'package:flutter/material.dart';

class LocationField extends StatelessWidget {
  final String initialValue;
  final ValueChanged<String> onChanged;

  const LocationField({
    super.key,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextFormField(
        initialValue: initialValue,
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          labelText: 'Галерея',
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Обязательное поле';
          }
          return null;
        },
        onChanged: onChanged,
      ),
    );
  }
}
'@

Set-Content -Path "$root\pass_code_field.dart" -Encoding UTF8 -Value @'
import 'package:flutter/material.dart';

class PassCodeField extends StatelessWidget {
  final String initialValue;
  final ValueChanged<String> onChanged;

  const PassCodeField({
    super.key,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextFormField(
        initialValue: initialValue,
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          labelText: 'Код завершения',
        ),
        keyboardType: TextInputType.number,
        onChanged: onChanged,
      ),
    );
  }
}
'@

Set-Content -Path "$root\allow_pass_without_code_checkbox.dart" -Encoding UTF8 -Value @'
import 'package:flutter/material.dart';

class AllowPassWithoutCodeCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const AllowPassWithoutCodeCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: CheckboxListTile(
        title: const Text('Разрешить прохождение без кода'),
        value: value,
        onChanged: (v) => onChanged(v!),
      ),
    );
  }
}
'@

Set-Content -Path "$root\main_briefing_field.dart" -Encoding UTF8 -Value @'
import 'package:flutter/material.dart';

class MainBriefingField extends StatelessWidget {
  final String initialValue;
  final ValueChanged<String> onChanged;

  const MainBriefingField({
    super.key,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Основной брифинг',
      ),
      initialValue: initialValue,
      textCapitalization: TextCapitalization.sentences,
      keyboardType: TextInputType.multiline,
      maxLines: null,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Обязательное поле';
        }
        return null;
      },
      onChanged: onChanged,
    );
  }
}
'@

Set-Content -Path "$root\alternative_briefing_field.dart" -Encoding UTF8 -Value @'
import 'package:flutter/material.dart';

class AlternativeBriefingField extends StatelessWidget {
  final String initialValue;
  final ValueChanged<String> onChanged;

  const AlternativeBriefingField({
    super.key,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Брифинг при смене статуса',
      ),
      initialValue: initialValue,
      textCapitalization: TextCapitalization.sentences,
      keyboardType: TextInputType.multiline,
      maxLines: null,
      onChanged: onChanged,
    );
  }
}
'@

Set-Content -Path "$root\formal_briefing_field.dart" -Encoding UTF8 -Value @'
import 'package:flutter/material.dart';

class FormalBriefingField extends StatelessWidget {
  final String initialValue;
  final ValueChanged<String> onChanged;

  const FormalBriefingField({
    super.key,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Формальный брифинг',
      ),
      initialValue: initialValue,
      textCapitalization: TextCapitalization.sentences,
      keyboardType: TextInputType.multiline,
      maxLines: null,
      onChanged: onChanged,
    );
  }
}
'@

Set-Content -Path "$root\enemy_info_field.dart" -Encoding UTF8 -Value @'
import 'package:flutter/material.dart';

class EnemyInfoField extends StatelessWidget {
  final String initialValue;
  final ValueChanged<String> onChanged;

  const EnemyInfoField({
    super.key,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Информация о противнике',
      ),
      initialValue: initialValue,
      textCapitalization: TextCapitalization.sentences,
      keyboardType: TextInputType.multiline,
      maxLines: null,
      onChanged: onChanged,
    );
  }
}
'@

Set-Content -Path "$root\photos_section.dart" -Encoding UTF8 -Value @'
import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/uploaded_file/uploaded_file.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/image_tile.dart';

class PhotosSection extends StatelessWidget {
  final List<UploadedFile> images;
  final int taskID;
  final VoidCallback onAddImages;

  const PhotosSection({
    super.key,
    required this.images,
    required this.taskID,
    required this.onAddImages,
  });

  @override
  Widget build(BuildContext context) {
    return Flexible(
      flex: 1,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            contentPadding: const EdgeInsets.all(0),
            title: const Text('Изображения (не более 2МБ каждое)'),
            trailing: IconButton(
              tooltip: 'Добавить изображения',
              onPressed: onAddImages,
              icon: const Icon(Icons.add),
            ),
          ),
          if (images.isNotEmpty)
            Column(
              mainAxisSize: MainAxisSize.min,
              children: images
                  .map((image) => ImageTile(image: image, taskID: taskID))
                  .toList(),
            ),
        ],
      ),
    );
  }
}
'@

Set-Content -Path "$root\audios_section.dart" -Encoding UTF8 -Value @'
import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/uploaded_file/uploaded_file.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/audio_tile.dart';

class AudiosSection extends StatelessWidget {
  final List<UploadedFile> audios;
  final int taskID;
  final VoidCallback onAddAudios;

  const AudiosSection({
    super.key,
    required this.audios,
    required this.taskID,
    required this.onAddAudios,
  });

  @override
  Widget build(BuildContext context) {
    return Flexible(
      flex: 1,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            contentPadding: const EdgeInsets.all(0),
            title: const Text('Аудиозаписи (не более 1МБ каждая)'),
            trailing: IconButton(
              tooltip: 'Добавить аудиозаписи',
              onPressed: onAddAudios,
              icon: const Icon(Icons.add),
            ),
          ),
          ...audios.map((audio) => AudioTile(audio: audio, taskID: taskID)),
        ],
      ),
    );
  }
}
'@

Set-Content -Path "$root\previous_tasks_section.dart" -Encoding UTF8 -Value @'
import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/prev_task/prev_task.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/previous_task_tile.dart';

class PreviousTasksSection extends StatefulWidget {
  final List<PrevTask> possiblePrevTasks;
  final List<PrevTask> selectedPrevTasks;
  final int taskID;
  final ValueChanged<int> onAddPreviousTask;

  const PreviousTasksSection({
    super.key,
    required this.possiblePrevTasks,
    required this.selectedPrevTasks,
    required this.taskID,
    required this.onAddPreviousTask,
  });

  @override
  State<PreviousTasksSection> createState() => _PreviousTasksSectionState();
}

class _PreviousTasksSectionState extends State<PreviousTasksSection> {
  final SingleValueDropDownController _controller = SingleValueDropDownController();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        DropDownTextField(
          controller: _controller,
          enableSearch: true,
          clearOption: false,
          searchDecoration: const InputDecoration(hintText: 'Начните вводить название упражнения'),
          textFieldDecoration: const InputDecoration(
            hintText: 'Выберите предыдущее упражнение',
            border: OutlineInputBorder(),
          ),
          dropDownList: widget.possiblePrevTasks
              .map((item) => DropDownValueModel(name: item.name, value: item.id))
              .toList(),
          onChanged: (value) {
            final v = value as DropDownValueModel;
            widget.onAddPreviousTask(v.value);
            _controller.clearDropDown();
          },
        ),
        ...widget
            .selectedPrevTasks
            .map((item) => PreviousTaskTile(taskID: widget.taskID, previousTask: item)),
      ],
    );
  }
}
'@

Set-Content -Path "$root\additional_actions_section.dart" -Encoding UTF8 -Value @'
import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/action/action_data.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/additional_action_tile.dart';

class AdditionalActionsSection extends StatefulWidget {
  final List<ActionData> actions;
  final int taskID;
  final ValueChanged<String> onAddAction;

  const AdditionalActionsSection({
    super.key,
    required this.actions,
    required this.taskID,
    required this.onAddAction,
  });

  @override
  State<AdditionalActionsSection> createState() => _AdditionalActionsSectionState();
}

class _AdditionalActionsSectionState extends State<AdditionalActionsSection> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Flexible(
      flex: 1,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            contentPadding: const EdgeInsets.all(0),
            title: Expanded(
              child: TextFormField(
                controller: _controller,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Доп. задача',
                ),
              ),
            ),
            trailing: IconButton(
              onPressed: () => widget.onAddAction(_controller.value.text),
              icon: const Icon(Icons.add),
            ),
          ),
          ...widget.actions.map((item) => AdditionalActionTile(action: item, taskID: widget.taskID)),
        ],
      ),
    );
  }
}
'@

Set-Content -Path "$root\all_conditions_required_checkbox.dart" -Encoding UTF8 -Value @'
import 'package:flutter/material.dart';

class AllConditionsRequiredCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const AllConditionsRequiredCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      contentPadding: const EdgeInsets.all(0),
      value: value,
      title: const Text('Все условия обязательны'),
      onChanged: (v) => onChanged(v!),
    );
  }
}
'@

Set-Content -Path "$root\conditions_section.dart" -Encoding UTF8 -Value @'
import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/material.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/action/action_data.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/condition/condition_data.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/condition_tile.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/all_conditions_required_checkbox.dart';

class ConditionsSection extends StatefulWidget {
  final List<ActionData> possibleConditions;
  final List<ConditionData> conditions;
  final bool allConditionsRequired;
  final ValueChanged<bool> onToggleAllRequired;
  final ValueChanged<ActionData> onAddCondition;
  final int taskID;

  const ConditionsSection({
    super.key,
    required this.possibleConditions,
    required this.conditions,
    required this.allConditionsRequired,
    required this.onToggleAllRequired,
    required this.onAddCondition,
    required this.taskID,
  });

  @override
  State<ConditionsSection> createState() => _ConditionsSectionState();
}

class _ConditionsSectionState extends State<ConditionsSection> {
  final SingleValueDropDownController _controller = SingleValueDropDownController();

  @override
  Widget build(BuildContext context) {
    return Flexible(
      flex: 1,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            contentPadding: const EdgeInsets.all(0),
            title: Expanded(
              child: DropDownTextField(
                controller: _controller,
                enableSearch: true,
                clearOption: false,
                searchDecoration: const InputDecoration(hintText: 'Начните вводить название условия'),
                textFieldDecoration: const InputDecoration(
                  hintText: 'Выберите условие',
                  border: OutlineInputBorder(),
                ),
                dropDownList: widget.possibleConditions
                    .map((e) => DropDownValueModel(name: e.name, value: e))
                    .toList(),
                onChanged: (value) {
                  final v = value as DropDownValueModel;
                  widget.onAddCondition(v.value as ActionData);
                  _controller.clearDropDown();
                },
              ),
            ),
          ),
          AllConditionsRequiredCheckbox(
            value: widget.allConditionsRequired,
            onChanged: widget.onToggleAllRequired,
          ),
          ...widget.conditions.map((item) => ConditionTile(condition: item, taskID: widget.taskID)),
        ],
      ),
    );
  }
}
'@

# Overwrite edit_task_form.dart with refactored code
$editForm = "c:\\Users\\komra\\Documents\\_TRF\\vika_admin\\lib\\components\\screens\\edit_tasks_screen\\widgets\\edit_task_form.dart"
Set-Content -Path $editForm -Encoding UTF8 -Value @'
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/action/action_data.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/prev_task/prev_task.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/related_task/related_task.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/additional_actions_section.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/audios_section.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/conditions_section.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/ending_checkbox.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/formal_briefing_field.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/location_field.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/main_briefing_field.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/alternative_briefing_field.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/pass_code_field.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/photos_section.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/previous_tasks_section.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/serial_number_field.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/task_name_field.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/enemy_info_field.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/allow_pass_without_code_checkbox.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/logic/bloc/edit_tasks/edit_tasks_bloc.dart';

class EditTaskForm extends StatelessWidget {
  final RelatedTask task;
  final List<RelatedTask> allTasks;
  final bool hasPlot;

  EditTaskForm({
    super.key,
    required this.task,
    required this.allTasks,
    required this.hasPlot,
  });

  List<PrevTask> getPossiblePrevTasks({required int taskID}) {
    return [...allTasks]
        .where((item) => item.id != taskID)
        .map((item) => PrevTask(id: item.id, name: item.name))
        .toList();
  }

  List<PrevTask> getSelectedPrevTasks({required List<int> prevTasksIDs}) {
    return allTasks
        .where((item) => prevTasksIDs.contains(item.id))
        .map((item) => PrevTask(id: item.id, name: item.name))
        .toList();
  }

  List<ActionData> getPossibleConditions({required List<int> prevTasksIDs, required int id}) {
    final List<ActionData> allActions = [];

    void processTask({required int id}) {
      final task = allTasks.where((task) => task.id == id).firstOrNull;
      if (task == null) return;
      final actions = task.actions.map((item) => ActionData(id: item.id, name: item.name)).toList();
      allActions.addAll(actions);
      for (final pid in task.previousTasksIDs) {
        processTask(id: pid);
      }
    }

    for (final id in prevTasksIDs) {
      processTask(id: id);
    }

    return allActions.toSet().toList();
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<EditTasksBloc>();
    final possiblePreviousTasks = getPossiblePrevTasks(taskID: task.id);
    final possibleConditions = getPossibleConditions(prevTasksIDs: task.previousTasksIDs, id: task.id);

    return ListView(
      padding: const EdgeInsets.all(10),
      children: [
        Row(
          children: [
            // Порядковый номер
            SerialNumberField(
              initialValue: task.serialNumber,
              onChanged: (value) => bloc.add(EditTasksEvents.changeSerialNumber(id: task.id, number: value)),
            ),
            const SizedBox(width: 10),
            // Название задачи
            TaskNameField(
              initialValue: task.name,
              onChanged: (value) => bloc.add(EditTasksEvents.changeTaskName(id: task.id, name: value)),
            ),
            const SizedBox(width: 10),
            // Чекбокс концовки
            if (hasPlot)
              EndingCheckbox(
                value: task.isEnding,
                onChanged: (value) => bloc.add(EditTasksEvents.changeIsEnding(id: task.id, isEnding: value)),
              ),
          ],
        ),
        const SizedBox(height: 10),
        if (!task.isEnding)
          Row(
            children: [
              // Галерея
              LocationField(
                initialValue: task.location,
                onChanged: (value) => bloc.add(EditTasksEvents.changeLocation(id: task.id, location: value)),
              ),
              const SizedBox(width: 10),
              if (hasPlot && !task.allowPassWithoutCode)
                // Код завершения
                PassCodeField(
                  initialValue: task.passCode,
                  onChanged: (value) => bloc.add(EditTasksEvents.changePassCode(id: task.id, code: value)),
                ),
              const SizedBox(width: 10),
              // Чекбокс прохождения без кода
              if (hasPlot)
                AllowPassWithoutCodeCheckbox(
                  value: task.allowPassWithoutCode,
                  onChanged: (value) => bloc.add(EditTasksEvents.allowPassWithoutCode(id: task.id, allow: value)),
                ),
            ],
          ),
        const SizedBox(height: 10),
        // Основной брифинг
        MainBriefingField(
          initialValue: task.mainBriefing,
          onChanged: (value) => bloc.add(EditTasksEvents.changeMainBriefing(id: task.id, briefing: value)),
        ),
        const SizedBox(height: 10),
        // Брифинг при смене статуса
        AlternativeBriefingField(
          initialValue: task.alternativeBriefing,
          onChanged: (value) => bloc.add(EditTasksEvents.changeAlternativeBriefing(id: task.id, briefing: value)),
        ),
        const SizedBox(height: 10),
        // Формальный брифинг
        FormalBriefingField(
          initialValue: task.formalBriefing,
          onChanged: (value) => bloc.add(EditTasksEvents.changeFormalBriefing(id: task.id, briefing: value)),
        ),
        const SizedBox(height: 10),
        // Информация о противнике
        if (!task.isEnding)
          EnemyInfoField(
            initialValue: task.enemyInfo,
            onChanged: (value) => bloc.add(EditTasksEvents.changeEnemyInfo(id: task.id, info: value)),
          ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Фото
            PhotosSection(
              images: task.images,
              taskID: task.id,
              onAddImages: () => bloc.add(EditTasksEvents.addImages(id: task.id)),
            ),
            const SizedBox(width: 10),
            // Аудио
            AudiosSection(
              audios: task.audios,
              taskID: task.id,
              onAddAudios: () => bloc.add(EditTasksEvents.addAudios(id: task.id)),
            ),
          ],
        ),
        const SizedBox(height: 10),
        // Предыдущие задания
        if (hasPlot && possiblePreviousTasks.isNotEmpty)
          PreviousTasksSection(
            possiblePrevTasks: possiblePreviousTasks,
            selectedPrevTasks: getSelectedPrevTasks(prevTasksIDs: task.previousTasksIDs),
            taskID: task.id,
            onAddPreviousTask: (prevTaskID) =>
                bloc.add(EditTasksEvents.addPreviousTask(taskID: task.id, prevTaskID: prevTaskID)),
          ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hasPlot && !task.isEnding)
              // Доп действия
              AdditionalActionsSection(
                actions: task.actions,
                taskID: task.id,
                onAddAction: (text) => bloc.add(EditTasksEvents.addAction(id: task.id, action: text)),
              ),
            const SizedBox(width: 10),
            // Условия для получения задания
            if (task.previousTasksIDs.isNotEmpty && possibleConditions.isNotEmpty)
              ConditionsSection(
                possibleConditions: possibleConditions,
                conditions: task.conditions,
                allConditionsRequired: task.allConditionsRequired,
                onToggleAllRequired: (marked) =>
                    bloc.add(EditTasksEvents.checkAllConditionsRequired(id: task.id, marked: marked)),
                onAddCondition: (action) =>
                    bloc.add(EditTasksEvents.addConditionFromAction(id: task.id, action: action)),
                taskID: task.id,
              ),
          ],
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Divider(),
        ),
        TextButton.icon(
          onPressed: () => bloc.add(EditTasksEvents.deleteTask(id: task.id)),
          label: const Text('Удалить упражнение'),
          icon: const Icon(Icons.delete, color: Colors.red),
        ),
      ],
    );
  }
}
'@
