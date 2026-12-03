part of '../edit_task_form.dart';

class EditTaskFormDesktopLayout extends StatelessWidget {
  const EditTaskFormDesktopLayout({super.key});

  @override
  Widget build(BuildContext context) {
    final data = EditTaskInherited.of(context)!;
    return ListView(
      padding: const EdgeInsets.all(10),
      children: [
        Row(
          children: [
            //! Порядковый номер упражнения
            const Expanded(child: SerialNumberField()),
            const SizedBox(width: 10),
            //! Название упражнения
            const Expanded(child: TaskNameField()),
            const SizedBox(width: 10),
            //! Чекбокс концовки
            if (data.hasPlot)
              const Expanded(child: EndingCheckbox())
          ],
        ),
        const SizedBox(height: 10),
        if (!data.task.isEnding)
          Row(
            children: [
              //! Галерея
              const Expanded(child: LocationField()),
              const SizedBox(width: 10),
              if (data.hasPlot && !data.task.allowPassWithoutCode)
                //! Код завершения упражнения
                const Expanded(child: PassCodeField()),
              const SizedBox(width: 10),
              //! Чекбокс завершения упражнения без ввода кода
              if (data.hasPlot)
                const Expanded(child: AllowPassWithoutCodeCheckbox()),
            ],
          ),
        const SizedBox(height: 10),
        //! Основной брифинг
        const MainBriefingField(),
        const SizedBox(height: 10),
        //! Альтернативный брифинг
        const AlternativeBriefingField(),
        const SizedBox(height: 10),
        //! Формальный брифинг
        const FormalBriefingField(),
        const SizedBox(height: 10),
        //! Скрытый брифинг
        const HiddenBriefingSection(),
        const SizedBox(height: 10),
        //! Информация о противнике
        if (!data.task.isEnding)
          const EnemyInfoField(),
        const SizedBox(height: 10),
        const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //! Изображения
            Expanded(child: PhotosSection()),
            SizedBox(width: 10),
            //! Аудиозаписи
            Expanded(child: AudiosSection()),
          ],
        ),
        const SizedBox(height: 10),
        //! Предыдущие задачи
        if (data.hasPlot && data.possiblePreviousTasks.isNotEmpty)
          PreviousTasksSection(selectedPrevTasks: TaskUtils.getSelectedPreviousTasks(allTasks: data.allTasks, previousTasksIDs: data.task.previousTasksIDs)),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (data.hasPlot && !data.task.isEnding)
              //! Дополнительные действия
              const Expanded(child: AdditionalActionsSection()),
            const SizedBox(width: 10),
            //! Условия для получения задачи
            if (data.task.previousTasksIDs.isNotEmpty && data.possibleConditions.isNotEmpty)
              const Expanded(child: ConditionsSection()),
          ],
        ),
      ],
    );
  }
}