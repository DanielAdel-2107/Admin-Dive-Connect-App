import 'package:dive_admin/core/utilies/colors/app_colors.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class RatingProgressRow extends StatelessWidget {
  final int stars;
  final BuildContext context;

  const RatingProgressRow({
    super.key,
    required this.stars,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Text(
            _getRatingText(stars),
            style: AppTextStyles.title16White400,
          ),
          SizedBox(width: SizeConfig.width * 0.02),
          Expanded(
            child: LinearProgressIndicator(
              value: _getProgressValue(stars),
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(
                AppColors.kPrimaryColor,
              ),
            ),
          ),
          SizedBox(width: SizeConfig.width * 0.02),
          Text(
            "${_getCount(stars)}",
            style: AppTextStyles.title16White400,
          ),
        ],
      ),
    );
  }

  String _getRatingText(int stars) {
    switch (stars) {
      case 5:
        return "$stars ★";
      case 4:
        return "$stars ★";
      case 3:
        return "$stars ★";
      case 2:
        return "$stars ★";
      case 1:
        return "$stars ★";
      default:
        return "$stars ★";
    }
  }

  double _getProgressValue(int stars) {
    return 0.7; // Example
  }

  int _getCount(int stars) {
    return 25; // Example
  }
}
