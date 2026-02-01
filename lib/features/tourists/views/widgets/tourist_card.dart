import 'package:dive_admin/core/utilies/colors/app_colors.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:dive_admin/features/trips_requests/models/user_model.dart';
import 'package:flutter/material.dart';

class TouristCard extends StatelessWidget {
  const TouristCard({
    super.key,
    required this.userModel,
  });
  final UserModel userModel;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: SizeConfig.width * 0.4,
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.02,
        vertical: SizeConfig.height * 0.01,
      ),
      margin: EdgeInsets.only(right: SizeConfig.width * 0.02),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 0.5),
        borderRadius: BorderRadius.circular(30),
        color: AppColors.thirdColor.withOpacity(0.8),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: SizeConfig.height * 0.04,
            backgroundImage: NetworkImage(userModel.image),
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          Text(userModel.name,
              style: AppTextStyles.title16WhiteBold,
              maxLines: 1,
              overflow: TextOverflow.ellipsis),
          Text(userModel.phone!,
              style: AppTextStyles.title14White400,
              maxLines: 1,
              overflow: TextOverflow.ellipsis),
          Text("Egypt",
              style: AppTextStyles.title14White400,
              maxLines: 1,
              overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}
