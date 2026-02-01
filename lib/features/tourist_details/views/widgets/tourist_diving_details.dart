import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/features/tourist_details/models/tourist_profile_model.dart';
import 'package:dive_admin/features/tourist_details/views/widgets/info_row.dart';
import 'package:flutter/material.dart';

class TouristDivingDetails extends StatelessWidget {
  const TouristDivingDetails({
    super.key,
    required this.tourist,
  });

  final TouristModel tourist;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.2),
            Colors.white.withOpacity(0.1)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: Colors.white.withOpacity(0.25)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.05,
          vertical: SizeConfig.height * 0.02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InfoRow(
              icon: Icons.scuba_diving,
              title: "Diving Level",
              value: tourist.divingLevel ?? "Not Specified",
            ),
            const Divider(color: Colors.white54),
            InfoRow(
              icon: Icons.waves,
              title: "Preferred Diving Type",
              value:
                  tourist.divingTypePreferred ?? "Not Specified",
            ),
            const Divider(color: Colors.white54),
            InfoRow(
              icon: Icons.health_and_safety,
              title: "Health Conditions",
              value: tourist.healthConditions ?? "None",
            ),
            const Divider(color: Colors.white54),
            InfoRow(
              icon: Icons.verified,
              title: "Diving Certificate",
              value: tourist.hasDivingCertificate
                  ? "Yes"
                  : "No",
              color: tourist.hasDivingCertificate
                  ? Colors.greenAccent
                  : Colors.redAccent,
            ),
            const Divider(color: Colors.white54),
            InfoRow(
              icon: Icons.insert_chart_outlined_rounded,
              title: "Diving Insurance",
              value: tourist.hasDivingInsurance
                  ? "Yes"
                  : "No",
              color: tourist.hasDivingInsurance
                  ? Colors.greenAccent
                  : Colors.redAccent,
            ),
          ],
        ),
      ),
    );
  }
}
