import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:dive_admin/features/trips_requests/models/user_model.dart';
import 'package:flutter/material.dart';

class DiverDetails extends StatelessWidget {
  const DiverDetails({
    super.key,
    required this.diver,
  });

  final UserModel diver;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: SizeConfig.width * 0.08,
          backgroundColor: Colors.grey.shade400,
          backgroundImage:
              diver.image.isNotEmpty ? NetworkImage(diver.image) : null,
          child: diver.image.isEmpty
              ? const Icon(Icons.person, color: Colors.white)
              : null,
        ),
        SizedBox(width: SizeConfig.width * 0.02),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                diver.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.title18WhiteW500,
              ),
              Text(
                diver.phone,
                style: AppTextStyles.title14White70,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
