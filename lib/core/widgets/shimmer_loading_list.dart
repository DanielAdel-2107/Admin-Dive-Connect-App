import 'package:flutter/material.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';

class ShimmerLoadingList extends StatelessWidget {
  final int itemCount;
  final Widget Function(BuildContext, int) itemBuilder;

  const ShimmerLoadingList({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: SizeConfig.height * 0.26,
      child: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.03),
        scrollDirection: Axis.horizontal,
        itemCount: itemCount, // Number of shimmer items to display
        itemBuilder: itemBuilder,
      ),
    );
  }
}
