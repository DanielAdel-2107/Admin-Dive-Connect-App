import 'package:dive_admin/core/utilies/colors/app_colors.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:dive_admin/features/diver_details/models/diver_model.dart';
import 'package:flutter/material.dart';

class DiverSummarySection extends StatelessWidget {
  final DiverModel diver;
  final BuildContext context;

  const DiverSummarySection({
    super.key,
    required this.diver,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Summary",
              style: AppTextStyles.title20WhiteBold,
            ),
            Text(
              "About Diver",
              style: AppTextStyles.title16White500,
            ),
          ],
        ),
        Container(
          width: double.infinity,
          height: SizeConfig.height * 0.1,
          margin: EdgeInsets.only(
            top: SizeConfig.height * 0.01,
            right: SizeConfig.width * 0.03,
            left: SizeConfig.width * 0.03,
            bottom: SizeConfig.height * 0.02,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.width * 0.05,
            vertical: SizeConfig.height * 0.02,
          ),
          decoration: BoxDecoration(
            color: AppColors.thirdColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white, width: 0.6),
          ),
          child: Text(
            diver.summary!,
            style: AppTextStyles.title18White,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
