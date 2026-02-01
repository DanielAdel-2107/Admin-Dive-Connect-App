import 'package:dive_admin/core/utilies/colors/app_colors.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/features/add_course/view_models/cubit/add_course_cubit.dart';
import 'package:dive_admin/features/add_course/views/widgets/chip_section.dart';
import 'package:dive_admin/features/add_course/views/widgets/glass_text_field.dart';
import 'package:dive_admin/features/add_course/views/widgets/level_drop_down.dart';
import 'package:dive_admin/features/add_course/views/widgets/price_and_free_course.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddCourseForm extends StatelessWidget {
  const AddCourseForm({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<AddCourseCubit>();
    return Form(
      key: cubit.formKey,
      child: Column(
        children: [
          GlassTextField(
            label: "Course Title",
            hint: "e.g. Open Water Diver",
            icon: Icons.title,
            controller: cubit.titleController,
          ),
          SizedBox(height: SizeConfig.height * 0.02),
          GlassTextField(
            label: "Description",
            hint: "Write a brief description...",
            icon: Icons.description,
            maxLines: 3,
            controller: cubit.descriptionController,
          ),
          SizedBox(height: SizeConfig.height * 0.02),
          Row(
            children: [
              Expanded(
                child: GlassTextField(
                  label: "Lectures",
                  hint: "24",
                  icon: Icons.play_circle_outline,
                  keyboardType: TextInputType.number,
                  controller: cubit.numberOfLecturesController,
                ),
              ),
              SizedBox(width: SizeConfig.width * 0.02),
              Expanded(
                child: GlassTextField(
                  label: "Duration",
                  hint: "e.g. 20 hours",
                  icon: Icons.access_time,
                  controller: cubit.durationController,
                ),
              ),
            ],
          ),
          SizedBox(height: SizeConfig.height * 0.02),
          LevelDropdown(
            controller: cubit.levelController,
          ),
          SizedBox(height: SizeConfig.height * 0.02),
          PriceAndFreeRow(),
          SizedBox(height: SizeConfig.height * 0.02),
          BlocBuilder<AddCourseCubit, AddCourseState>(
            buildWhen: (previous, current) =>
                current is AddRequirementState ||
                current is RemoveRequirementState,
            builder: (context, state) {
              return ChipSection(
                title: "Requirements",
                hint: "Add requirement...",
                icon: Icons.check_circle_outline,
                chipColor: AppColors.thirdColor,
                items: cubit.requirements,
                onPressed: () {
                  cubit.addRequirement();
                },
                controller: cubit.requirementController,
              );
            },
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          BlocBuilder<AddCourseCubit, AddCourseState>(
            buildWhen: (previous, current) =>
                current is AddCourseOutcomeState ||
                current is RemoveCourseOutcomeState,
            builder: (context, state) {
              return ChipSection(
                title: "Learning Outcomes",
                hint: "Add outcome...",
                icon: Icons.lightbulb_outline,
                chipColor: AppColors.thirdColor,
                items: cubit.courseOutcomes,
                controller: cubit.outcomeController,
                onPressed: () {
                  cubit.addCourseOutcome();
                },
              );
            },
          ),
          SizedBox(height: SizeConfig.height * 0.02),
        ],
      ),
    );
  }
}
