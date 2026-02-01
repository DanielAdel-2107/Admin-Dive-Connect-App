import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/features/divers/views/widgets/divers_list.dart';
import 'package:dive_admin/features/home/views/screens/home_screen.dart';
import 'package:dive_admin/features/tourists/views/widgets/custom_background.dart';
import 'package:dive_admin/features/tourists/views/widgets/custom_divider.dart';
import 'package:flutter/widgets.dart';

class DiversScreenBody extends StatelessWidget {
  const DiversScreenBody({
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
              CustopAppBar(
                title: "Divers",
              ),
              SizedBox(height: SizeConfig.height * 0.01),
              CustomDivider(),
              SizedBox(height: SizeConfig.height * 0.01),
              DiversList(),
              SizedBox(height: SizeConfig.height * 0.02),
              Expanded(
                child: TripsChart(
                  title: "Divers",
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
