import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vika_admin/components/core/widgets/custom_button/cancel_button.dart';
import 'package:vika_admin/components/core/widgets/custom_button/parent/positive_button.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/bloc/edit_competition/edit_competition_bloc.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/data/team_class/team_class_model.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/common/warning_alert.dart';
import 'package:vika_admin/components/screens/competition_screen/widgets/team_classes/widgets/team_row.dart';

class TeamClassesList extends StatelessWidget {
  final List<TeamClassModel> teamClasses;
  final bool enterWithoutTeamAccessCode;

  const TeamClassesList({
    super.key,
    required this.teamClasses,
    required this.enterWithoutTeamAccessCode
  });

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<EditCompetitionBloc>();
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          automaticallyImplyLeading: false,
          scrolledUnderElevation: 0,
          backgroundColor: Colors.white,
          title: Text(
            "Классы участников (${teamClasses.length})",
            style: const TextStyle(fontSize: 20)
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: CheckboxListTile(
              contentPadding: const EdgeInsets.all(0),
              title: const Text('Разрешить не вводить код допуска'),
              value: enterWithoutTeamAccessCode,
              onChanged: (value) {
                bloc.add(EditCompetitionEvents.changeEnterWithoutAccessCode(value: value!));
              }
            ),
          ),
          actions: [
            PopupMenuButton(
              tooltip: "Доступные действия",
              elevation: 8,
              itemBuilder: (context) => [
                PopupMenuItem(
                  onTap: () {
                    final controller = TextEditingController();
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text("Введите название класса участников"),
                        actions: [
                          const CancelButton(),
                          PositiveButton(
                            onPressed: () {
                              bloc.add(EditCompetitionEvents.addTeamClass(className: controller.value.text));
                              Navigator.of(context).pop('dialog');
                            },
                            text: 'Сохранить'
                          )
                        ],
                        content: TextField(
                          autofocus: true,
                          controller: controller,
                          decoration: const InputDecoration(
                            labelText: "Название класса участников",
                            border: OutlineInputBorder()
                          ),
                        ),
                      )
                    );
                  },
                  child: const ListTile(
                    leading: Icon(Icons.group_add_rounded),
                    title: Text("Добавить класс участников")
                  )
                ),
                if (teamClasses.isNotEmpty)
                  PopupMenuItem(
                    onTap: () => showDialog(
                      context: context,
                      builder: (context) => warningAlertDialog(
                        context: context,
                        titleText: "Вы действительно хотите удалить все классы участников?",
                        onSubmit: () => bloc.add(const EditCompetitionEvents.clearTeamClasses())
                      ),
                    ),
                    child: const ListTile(
                        leading: Icon(
                          Icons.delete_forever,
                          color: Colors.red,
                        ),
                        title: Text("Очистить")
                    ),
                  )
              ]
            )
          ],
        ),
        SliverList.builder(
          itemCount: teamClasses.length,
          itemBuilder: (context, index) => TeamRow(data: teamClasses[index])
        )
      ],
    );
  }
}