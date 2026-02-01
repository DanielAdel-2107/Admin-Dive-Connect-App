import 'package:dive_admin/core/utilies/assets/images/app_images.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:flutter/material.dart';

class CustomDecorationBackground extends StatelessWidget {
  const CustomDecorationBackground({
    super.key,
    required this.child,
  });
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.03,
        vertical: SizeConfig.height * 0.01,
      ),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.backgroundImage),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: SafeArea(child: child),
    );
  }
}
