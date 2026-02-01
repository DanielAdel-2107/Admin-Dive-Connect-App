import 'package:dive_admin/core/components/custom_icon_button.dart';
import 'package:dive_admin/core/utilies/extensions/app_extensions.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,required this.title,
  });
  final String title;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CustomIconButton(
          icon: Icons.arrow_back_ios,
          iconSize: SizeConfig.width * 0.06,
          onPressed: () {
            context.popScreen();
          },
        ),
        Text(title, style: AppTextStyles.title24WhiteBold),
        SizedBox()
      ],
    );
  }
}
