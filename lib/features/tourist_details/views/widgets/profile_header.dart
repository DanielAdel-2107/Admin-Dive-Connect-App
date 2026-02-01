import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.touristName,
    required this.touristNationality,
    this.touristImage,
  });
  final String touristName;
  final String touristNationality;
  final String? touristImage;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.4),
                  blurRadius: 12,
                  spreadRadius: 3,
                ),
              ],
            ),
            child: CircleAvatar(
              radius: SizeConfig.width * 0.18,
              backgroundImage:
                  touristImage != null ? NetworkImage(touristImage!) : null,
              child: touristImage == null
                  ? Icon(Icons.person,
                      size: SizeConfig.width * 0.12, color: Colors.white)
                  : null,
            ),
          ),
          SizedBox(height: SizeConfig.height * 0.02),
          Text( touristName,
            style: AppTextStyles.title28WhiteW500,
          ),
          Text(touristNationality, style: AppTextStyles.title20White70W400),
        ],
      ),
    );
  }
}
