import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/features/tourist_details/models/tourist_profile_model.dart';
import 'package:dive_admin/features/tourist_details/views/widgets/info_row.dart';
import 'package:flutter/material.dart';

class TouristPersonalDetails extends StatelessWidget {
  const TouristPersonalDetails({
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
              icon: Icons.phone,
              title: "Phone Number",
              value: tourist.phoneNumber,
            ),
            const Divider(color: Colors.white54),
            InfoRow(
              icon: Icons.message,
              title: "Preferred Contact Method",
              value: tourist.preferredContactMethod,
            ),
            const Divider(color: Colors.white54),
            InfoRow(
              icon: Icons.location_on,
              title: "Current Location",
              value: tourist.currentLocation,
            ),
            if (tourist.languages != null && tourist.languages!.isNotEmpty) ...[
              const Divider(color: Colors.white54),
              InfoRow(
                icon: Icons.language,
                title: "Languages",
                value: tourist.languages!.join(", "),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
