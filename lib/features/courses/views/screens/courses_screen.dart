import 'package:dive_admin/core/app_route/route_names.dart';
import 'package:dive_admin/core/utilies/colors/app_colors.dart';
import 'package:dive_admin/core/utilies/extensions/app_extensions.dart';
import 'package:dive_admin/features/courses/views/widgets/courses_screen_body.dart';
import 'package:flutter/material.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CoursesScreenBody(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.kSecondryColor,
        onPressed: () {
          context.pushScreen(RouteNames.addCourseScreen);
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}



