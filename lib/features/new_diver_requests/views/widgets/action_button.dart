import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class ActionButton extends StatelessWidget {
  const ActionButton({
    required this.icon,
    required this.color,
    this.onTap,
    required this.label,
    this.isLoading = false,
  });

  final IconData icon;
  final Color color;
  final VoidCallback? onTap;
  final String label;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.03,
          vertical: SizeConfig.height * 0.01,
        ),
        decoration: BoxDecoration(
          color: color.withOpacity(0.45),
          borderRadius: BorderRadius.circular(12),
        ),
        child: isLoading
            ? SizedBox(
                height: SizeConfig.height * 0.03,
                width: SizeConfig.height * 0.03,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Row(
                children: [
                  Icon(
                    icon,
                    color: Colors.white,
                    size: SizeConfig.width * 0.05,
                  ),
                  SizedBox(width: SizeConfig.width * 0.02),
                  Text(label, style: AppTextStyles.title14WhiteBold),
                ],
              ),
      ),
    );
  }
}
