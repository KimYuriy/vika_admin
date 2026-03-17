import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vika_admin/components/core/widgets/custom_button/cancel_button.dart';
import 'package:vika_admin/components/core/widgets/custom_button/parent/positive_button.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/bloc/edit_competition/edit_competition_bloc.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/team_class_model.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/common/warning_alert.dart';

class TeamRow extends StatelessWidget {
  final TeamClassModel data;

  const TeamRow({
    super.key,
    required this.data
  });

  @override
  Widget build(BuildContext context) => BlocBuilder<EditCompetitionBloc, EditCompetitionStates>(
    builder: (context, state) => Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(5.0),
            child: Text(data.name),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(5.0),
            child: SelectableText(data.accessCode.toString()),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(5.0),
          child: IconButton(
            tooltip: 'Редактировать',
            onPressed: () {
              final classController = TextEditingController(text: data.name),
                    codeController = TextEditingController(text: data.accessCode.toString());
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Редактировать информацию о классе участников"),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: classController,
                        decoration: const InputDecoration(
                          labelText: "Название класса",
                          border: OutlineInputBorder()
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: codeController,
                        decoration: const InputDecoration(
                          labelText: "Код доступа класса",
                          border: OutlineInputBorder()
                        ),
                      )
                    ],
                  ),
                  actions: [
                    const CancelButton(),
                    PositiveButton(
                      onPressed: () {
                        context.read<EditCompetitionBloc>().add(EditCompetitionEvents.editTeamClass(
                          value: classController.value.text,
                          accessCode: codeController.value.text,
                          id: data.id
                        ));
                        Navigator.of(context).pop('dialog');
                      },
                      text: "Сохранить"
                    )
                  ],
                ),
              );
            },
            icon: const Icon(Icons.edit)
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(5.0),
          child: IconButton(
            tooltip: 'Удалить',
            onPressed: () => showDialog(
              context: context,
              builder: (context) => warningAlertDialog(
                context: context,
                titleText: "Вы действительно хотите удалить класс \"${data.name}\"?",
                onSubmit: () => context.read<EditCompetitionBloc>().add(EditCompetitionEvents.deleteTeamClass(id: data.id))
              ),
            ),
            icon: const Icon(
              Icons.delete,
              color: Colors.red,
            )
          ),
        )
      ],
    )
  );
}