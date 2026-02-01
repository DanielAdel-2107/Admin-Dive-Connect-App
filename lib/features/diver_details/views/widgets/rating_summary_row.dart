import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class RatingSummaryRow extends StatelessWidget {
  const RatingSummaryRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.star, color: Colors.amber),
        Text(
          "4.9 . 52",
          style: AppTextStyles.title20WhiteBold,
        ),
        Text(
          "Reviews",
          style: AppTextStyles.title20WhiteBold,
        ),
        Spacer(),
        Text(
          "View all",
          style: AppTextStyles.title16White400,
        ),
      ],
    );
  }
}
