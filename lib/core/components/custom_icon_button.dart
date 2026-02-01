
import 'package:flutter/material.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';

class CustomIconButton extends StatelessWidget {
  const CustomIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.iconColor,
    this.iconSize,
    this.weight,
    this.backgroundColor,
  });

  final IconData icon;
  final Function()? onPressed;
  final Color? iconColor;
  final double? iconSize;
  final double? weight;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.only(
            right: SizeConfig.height * 0.015,
            bottom: SizeConfig.height * 0.008),
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Icon(
            icon,
            size: iconSize ?? SizeConfig.width * 0.07,
            color: iconColor ?? Colors.white,
            weight: weight,
          ),
        ),
      ),
    );
  }
}
