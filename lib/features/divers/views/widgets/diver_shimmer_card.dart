import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/colors/app_colors.dart';

class DiverCardShimmer extends StatelessWidget {
  const DiverCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade400,
      highlightColor: Colors.grey.shade100,
      child: Container(
        margin: EdgeInsets.only(right: SizeConfig.width * 0.02),
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.02,
          vertical: SizeConfig.height * 0.008,
        ),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white, width: 0.5),
          borderRadius: BorderRadius.circular(30),
          color: AppColors.thirdColor.withOpacity(0.6),
        ),
        child: Row(
          children: [
            // الدائرة مكان الصورة
            Container(
              width: SizeConfig.width * 0.16,
              height: SizeConfig.width * 0.16,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),

            SizedBox(width: SizeConfig.width * 0.02),

            // 2 خطوط مكان الاسم والرقم
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: SizeConfig.width * 0.25,
                  height: SizeConfig.height * 0.015,
                  color: Colors.white,
                ),
                SizedBox(height: SizeConfig.height * 0.01),
                Container(
                  width: SizeConfig.width * 0.18,
                  height: SizeConfig.height * 0.013,
                  color: Colors.white,
                ),
              ],
            ),

            SizedBox(width: SizeConfig.width * 0.07),
          ],
        ),
      ),
    );
  }
}
