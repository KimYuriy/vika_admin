part of '../edit_task_form.dart';

class EditTaskFormMobileLayout extends StatelessWidget {
  const EditTaskFormMobileLayout({super.key});

  @override
  Widget build(BuildContext context) {
    final data = EditTaskInherited.of(context)!;
    return ListView(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: SerialNumberField(),
          ),
          const TaskNameField(),
          if (data.hasPlot)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: EndingCheckbox(),
            ),
          if (!data.task.isEnding)
            const LocationField(),
          if (!data.task.isEnding && data.hasPlot)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: AllowPassWithoutCodeCheckbox(),
            ),
          if (!data.task.isEnding && data.hasPlot && !data.task.allowPassWithoutCode)
            const PassCodeField(),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: MainBriefingField(),
          ),
          const AlternativeBriefingField(),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: FormalBriefingField(),
          ),
          const HiddenBriefingSection(),
          const SizedBox(height: 10),
          if (!data.task.isEnding)
            const EnemyInfoField(),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: PhotosSection(),
          ),
          const AudiosSection(),
          if (data.hasPlot && data.possiblePreviousTasks.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: PreviousTasksSection(
                selectedPrevTasks: TaskUtils.getSelectedPreviousTasks(allTasks: data.allTasks, previousTasksIDs: data.task.previousTasksIDs)),
            ),
          if (data.hasPlot && !data.task.isEnding)
            const AdditionalActionsSection(),
          if (data.task.previousTasksIDs.isNotEmpty && data.possibleConditions.isNotEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: ConditionsSection(),
            ),
        ],
      );
  }
}