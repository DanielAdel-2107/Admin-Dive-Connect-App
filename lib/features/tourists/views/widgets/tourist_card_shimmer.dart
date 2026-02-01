import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';

class TouristCardShimmer extends StatelessWidget {
  const TouristCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: SizeConfig.width * 0.3,
      margin: EdgeInsets.only(right: SizeConfig.width * 0.02),
      padding: EdgeInsets.all(SizeConfig.width * 0.02),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: Colors.white.withOpacity(0.1),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade400,
        highlightColor: Colors.grey.shade100,
        child: Column(
          children: [
            CircleAvatar(
              radius: SizeConfig.height * 0.04,
            ),
            SizedBox(height: SizeConfig.height * 0.03),
            Container(
              height: SizeConfig.height * 0.007,
              width: SizeConfig.width * 0.25,
              color: Colors.white,
            ),
            SizedBox(height: SizeConfig.height * 0.008),
            Container(
              height: SizeConfig.height * 0.007,
              width: SizeConfig.width * 0.20,
              color: Colors.white,
            ),
            SizedBox(height: SizeConfig.height * 0.008),
            Container(
              height: SizeConfig.height * 0.007,
              width: SizeConfig.width * 0.15,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
