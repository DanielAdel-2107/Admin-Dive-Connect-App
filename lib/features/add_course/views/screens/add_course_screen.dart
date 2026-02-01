import 'package:dive_admin/features/add_course/views/widgets/add_screen_body.dart';
import 'package:flutter/material.dart';

class AddCourseScreen extends StatelessWidget {
  const AddCourseScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AddCourseScreenBody(),
    );
  }
}
