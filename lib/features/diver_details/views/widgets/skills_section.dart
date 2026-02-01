import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:dive_admin/features/diver_details/views/widgets/skill_chip.dart';
import 'package:flutter/material.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(SizeConfig.width * 0.03),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.star, color: Colors.amber),
              SizedBox(width: SizeConfig.width * 0.02),
              Text(
                "Diving Skills",
                style: AppTextStyles.title18WhiteW500,
              ),
            ],
          ),
          SizedBox(height: SizeConfig.height * 0.015),
          Wrap(
            spacing: SizeConfig.width * 0.02,
            runSpacing: SizeConfig.height * 0.015,
            children: [
              SkillChip(
                  skill: "Deep Diving", icon: Icons.arrow_downward, color: Colors.blueAccent),
              SkillChip(
                  skill: "Night Diving", icon: Icons.nightlight, color: Colors.purpleAccent),
              SkillChip(
                  skill: "Wreck Diving", icon: Icons.directions_boat, color: Colors.orangeAccent),
              SkillChip(
                  skill: "Underwater Navigation", icon: Icons.explore, color: Colors.greenAccent),
              SkillChip(
                  skill: "Nitrox Certified", icon: Icons.science, color: Colors.redAccent),
              SkillChip(skill: "Underwater Photography", icon: Icons.camera_alt,
                  color: Colors.tealAccent),
            ],
          ),
        ],
      ),
    );
  }
}
