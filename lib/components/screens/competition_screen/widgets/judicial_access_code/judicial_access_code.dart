import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vika_admin/components/screens/competition_screen/logic/bloc/edit_competition/edit_competition_bloc.dart';

class JudicialAccessCode extends StatefulWidget {
  final int code;

  const JudicialAccessCode({
    super.key,
    required this.code
  });

  @override
  State<JudicialAccessCode> createState() => _JudicialAccessCodeState();
}

class _JudicialAccessCodeState extends State<JudicialAccessCode> {
  final _formKey = GlobalKey<FormState>();
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(text: widget.code.toString());
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 10),
          const Text(
            'Судейский код выполнения задания',
            style: TextStyle(fontSize: 20),
          ),
          const SizedBox(height: 10),
          ListTile(
            contentPadding: const EdgeInsets.all(0),
            leading: _isExpanded
            ? IconButton(
              tooltip: 'Отмена',
              onPressed: () => setState(() => _isExpanded = false),
              icon: const Icon(Icons.cancel_outlined)
            )
            : null,
            title: _isExpanded
            ? TextFormField(
              autofocus: true,
              controller: controller,
              keyboardType: TextInputType.number,
              maxLength: 6,
              maxLines: 1,
              decoration: const InputDecoration(
                labelText: 'Судейский код выполнения заданий',
                border: OutlineInputBorder()
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Обязательное поле';
                } else if (int.tryParse(value) == null) {
                  return 'Должно быть целое число';
                }
                return null;
              },
            )
            : Text(widget.code.toString()),
            trailing: _isExpanded
            ? IconButton(
              tooltip: 'Сохранить',
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  context.read<EditCompetitionBloc>().add(EditCompetitionEvents.changeJudicialCode(code: int.parse(controller.value.text)));
                  setState(() => _isExpanded = false);
                }
              },
              icon: const Icon(Icons.done)
            )
            : IconButton(
              tooltip: 'Редактировать',
              onPressed: () => setState(() => _isExpanded = true),
              icon: const Icon(Icons.edit)
            )
          )
        ],
      )
    );
  }
}