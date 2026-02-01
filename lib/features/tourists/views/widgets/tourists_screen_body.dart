import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/features/home/views/screens/home_screen.dart';
import 'package:dive_admin/features/tourists/views/widgets/custom_background.dart';
import 'package:dive_admin/features/tourists/views/widgets/custom_divider.dart';
import 'package:dive_admin/features/tourists/views/widgets/tourists_list.dart';
import 'package:flutter/material.dart';

class TouristsScreenBody extends StatelessWidget {
  const TouristsScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomBackground(
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.width * 0.03,
            vertical: SizeConfig.height * 0.01,
          ),
          child: Column(
            children: [
              CustopAppBar(title: "Users"),
              CustomDivider(),
              SizedBox(height: SizeConfig.height * 0.01),
              TouristsList(),
              SizedBox(height: SizeConfig.height * 0.01),
              CustomDivider(),
              SizedBox(height: SizeConfig.height * 0.01),
              Expanded(
                child: TripsChart(
                  title: "Users",
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
