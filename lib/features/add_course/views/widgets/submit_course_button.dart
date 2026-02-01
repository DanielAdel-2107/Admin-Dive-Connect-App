import 'package:dive_admin/core/components/custom_elevated_button.dart';
import 'package:dive_admin/features/add_course/view_models/cubit/add_course_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SubmitCourseButton extends StatelessWidget {
  const SubmitCourseButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddCourseCubit, AddCourseState>(
      buildWhen: (previous, current) =>
          current is SubmitCourseInProgress ||
          previous is SubmitCourseInProgress,
      builder: (context, state) {
        return state is SubmitCourseInProgress
            ? Center(
              child: const CircularProgressIndicator(
                  color: Colors.white,
                ),
            )
            : CustomElevatedButton(
                name: "Add Course",
                onPressed: () {
                  context.read<AddCourseCubit>().submitCourse();
                },
              );
      },
    );
  }
}
