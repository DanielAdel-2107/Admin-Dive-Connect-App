import 'dart:ui';
import 'package:dive_admin/core/utilies/colors/app_colors.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:dive_admin/features/add_course/view_models/cubit/add_course_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CourseImagePicker extends StatelessWidget {
  const CourseImagePicker({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<AddCourseCubit>();
    return GestureDetector(
      onTap: () {
        cubit.pickCourseImage();
      },
      child: BlocBuilder<AddCourseCubit, AddCourseState>(
        buildWhen: (previous, current) =>
            current is PickImageSuccess || current is PickImageFailure,
        builder: (context, state) {
          return Container(
            height: SizeConfig.height * 0.3,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: AppColors.glassBg,
              border: Border.all(color: AppColors.glassBorder, width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                )
              ],
              image: cubit.image != null
                  ? DecorationImage(
                      image: FileImage(cubit.image!), fit: BoxFit.cover)
                  : null,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: BackdropFilter(
                filter: ImageFilter.blur(
                    sigmaX: cubit.image == null ? 10 : 0,
                    sigmaY: cubit.image == null ? 10 : 0),
                child: cubit.image == null
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.add_photo_alternate_outlined,
                                size: SizeConfig.height * 0.06,
                                color: Colors.white),
                            SizedBox(height: SizeConfig.width * 0.02),
                            Text(
                              "Tap to add course image",
                              style: AppTextStyles.title18WhiteW500,
                            ),
                          ],
                        ),
                      )
                    : null,
              ),
            ),
          );
        },
      ),
    );
  }
}
