import 'package:flutter/material.dart';
import 'package:vika_admin/components/core/utils/task_utils.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/widgets/additional_actions_section.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/widgets/allow_pass_without_code_checkbox.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/widgets/alternative_briefing_field.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/widgets/audios_section.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/widgets/conditions_section.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/widgets/ending_checkbox.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/widgets/enemy_info_field.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/widgets/formal_briefing_field.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/widgets/hidden_briefing_section.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/widgets/location_field.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/widgets/main_briefing_field.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/widgets/pass_code_field.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/widgets/photos_section.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/widgets/previous_tasks_section.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/widgets/serial_number_field.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/common/widgets/task_name_field.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';

part 'mobile/edit_task_form_mobile_layout.dart';
part 'desktop/edit_task_form_desktop_layout.dart';

class EditTaskForm extends StatelessWidget {

  const EditTaskForm({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => constraints.maxWidth > 600
      ? const EditTaskFormDesktopLayout()
      : const EditTaskFormMobileLayout()
    );
  }
}