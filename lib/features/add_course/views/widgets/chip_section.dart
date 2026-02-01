import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:dive_admin/features/add_course/views/widgets/glass_text_field.dart';
import 'package:flutter/material.dart';

class ChipSection extends StatelessWidget {
  final String title, hint;
  final IconData icon;
  final Color chipColor;
  final List<String> items;
  final TextEditingController? controller;
  final Function()? onPressed;
  const ChipSection({
    required this.title,
    required this.hint,
    required this.icon,
    required this.chipColor,
    required this.items,
    this.onPressed,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.title22WhiteBold),
        SizedBox(height: SizeConfig.height * 0.01),
        Row(
          children: [
            Expanded(
                child: GlassTextField(
                    label: "",
                    enableValidation: false,
                    hint: "Add requirement...",
                    controller: controller,
                    icon: Icons.check_circle_outline)),
            SizedBox(width: SizeConfig.width * 0.02),
            IconButton(
              icon:
                  Icon(Icons.add_circle_rounded, size: SizeConfig.width * 0.09),
              color: Colors.white,
              onPressed: onPressed,
            ),
          ],
        ),
        SizedBox(height: SizeConfig.height * 0.01),
        Wrap(
          spacing: SizeConfig.width * 0.02,
          runSpacing: SizeConfig.height * 0.002,
          children: items
              .map((item) => Chip(
                    backgroundColor: chipColor,
                    label: Text(item, style: AppTextStyles.title14WhiteBold),
                  ))
              .toList(),
        ),
      ],
    );
  }
}
