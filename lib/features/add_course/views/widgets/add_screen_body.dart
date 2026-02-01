import 'package:dive_admin/core/components/quick_alert.dart';
import 'package:dive_admin/core/utilies/extensions/app_extensions.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/features/add_course/view_models/cubit/add_course_cubit.dart';
import 'package:dive_admin/features/add_course/views/widgets/add_course_form.dart';
import 'package:dive_admin/features/add_course/views/widgets/course_image_picker.dart';
import 'package:dive_admin/features/add_course/views/widgets/custom_header.dart';
import 'package:dive_admin/features/add_course/views/widgets/submit_course_button.dart';
import 'package:dive_admin/features/tourists/views/widgets/custom_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quickalert/models/quickalert_type.dart';

class AddCourseScreenBody extends StatelessWidget {
  const AddCourseScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddCourseCubit, AddCourseState>(
      listener: (context, state) {
        if (state is SubmitCourseSuccess) {
          context.popScreen();
          quickAlert(
              type: QuickAlertType.success,
              title: "Success",
              text: "Course added successfully");
        } else if (state is SubmitCourseFailure) {
          quickAlert(
              type: QuickAlertType.error,
              title: "Error",
              text: state.errorMessage);
        }
      },
      child: CustomBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.width * 0.03,
              vertical: SizeConfig.height * 0.01,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomHeader(
                  title: "Add New Course",
                ),
                SizedBox(height: SizeConfig.height * 0.02),
                const CourseImagePicker(),
                SizedBox(height: SizeConfig.height * 0.035),
                const AddCourseForm(),
                SubmitCourseButton(),
                SizedBox(height: SizeConfig.height * 0.01),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


