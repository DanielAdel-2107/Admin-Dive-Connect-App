import 'dart:ui';

import 'package:dive_admin/core/constants/app_constants.dart';
import 'package:dive_admin/core/utilies/colors/app_colors.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class LevelDropdown extends StatelessWidget {
  const LevelDropdown({super.key, required this.controller});
  final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.width * 0.05,
            vertical: SizeConfig.height * 0.01,
          ),
          decoration: BoxDecoration(
            color: AppColors.glassBg,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.glassBorder),
          ),
          child: DropdownButtonFormField<String>(
            hint: Text(
              "Select Level",
              style: AppTextStyles.title18White,
            ),
            icon: Icon(
              Icons.keyboard_arrow_down_rounded,
              color: Colors.white,
              size: SizeConfig.width * 0.06,
            ),
            dropdownColor: AppColors.thirdColor.withOpacity(0.95),
            style: AppTextStyles.title18WhiteW500,
            decoration: const InputDecoration(
              labelText: "Course Level",
              labelStyle: TextStyle(color: Colors.white70),
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
            items: AppConstants.courseLevels
                .map((l) => DropdownMenuItem(value: l, child: Text(l)))
                .toList(),
            onChanged: (value) {
              controller.text = value ?? "";
            },
          ),
        ),
      ),
    );
  }
}
