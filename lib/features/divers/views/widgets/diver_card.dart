import 'package:dive_admin/core/utilies/colors/app_colors.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:dive_admin/features/trips_requests/models/user_model.dart';
import 'package:flutter/material.dart';

class DiverCard extends StatelessWidget {
  const DiverCard({
    super.key,
    required this.diver,
  });
  final UserModel diver;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: SizeConfig.width * 0.6,
      margin: EdgeInsets.only(right: SizeConfig.width * 0.02),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 0.5),
        borderRadius: BorderRadius.circular(30),
        color: AppColors.thirdColor.withOpacity(0.8),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage(diver.image),
            radius: SizeConfig.width * 0.08,
          ),
          SizedBox(width: SizeConfig.width * 0.02),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                diver.name,
                style: AppTextStyles.title16WhiteBold,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                diver.phone!,
                style: AppTextStyles.title14White400,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
          SizedBox(width: SizeConfig.width * 0.07),
        ],
      ),
    );
  }
}
