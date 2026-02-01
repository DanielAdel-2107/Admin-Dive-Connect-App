import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:flutter/material.dart';

class DiverImage extends StatelessWidget {
  const DiverImage({super.key, required this.diverImage});
  final String diverImage;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: SizeConfig.height * 0.15,
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white,
            width: 3,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
          image: DecorationImage(image: NetworkImage(diverImage))),
    );
  }
}
