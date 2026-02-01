import 'package:dive_admin/core/helper/get_responsive_font_size.dart';
import 'package:dive_admin/core/utilies/colors/app_colors.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:dive_admin/features/diver_details/models/diver_trip_full_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;

class DiverTripCard extends StatelessWidget {
  const DiverTripCard({
    super.key,
    required this.diverTrip,
  });

  final DiverTripWithTouristModel diverTrip;

  String get formattedDate =>
      intl.DateFormat('dd MMM yyyy • hh:mm a').format(diverTrip.scheduledDate.toLocal());

  Color get statusColor {
    switch (diverTrip.status) {
      case 'completed':
        return Colors.green;
      case 'active':
        return AppColors.kPrimaryColor;
      case 'rejected':
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String get statusTextAr {
    switch (diverTrip.status) {
      case 'completed':
        return 'completed';
      case 'active':
        return 'active';
      case 'rejected':
        return 'rejected';
      default:
        return 'pending';
    }
  }

  Widget _buildStars(double rating) {
    int full = rating.floor();
    bool hasHalf = (rating - full) >= 0.5;

    return Row(
      children: List.generate(5, (i) {
        if (i < full) {
          return const Icon(Icons.star, color: Colors.amber, size: 16);
        } else if (i == full && hasHalf) {
          return const Icon(Icons.star_half, color: Colors.amber, size: 16);
        } else {
          return const Icon(Icons.star_border, color: Colors.amber, size: 16);
        }
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final trip = diverTrip.trip;
    final tourist = diverTrip.tourist;

    return Card(
      elevation: 5,
      shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // صورة الرحلة + أفاتار السايح
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                child: Image.network(
                  trip.imageUrl,
                  height: SizeConfig.height * 0.23,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) =>
                      loadingProgress == null
                          ? child
                          : Container(
                              height: SizeConfig.height * 0.23,
                              color: Colors.grey[200],
                              child: const Center(child: CircularProgressIndicator()),
                            ),
                  errorBuilder: (_, __, ___) => Container(
                    height: SizeConfig.height * 0.23,
                    color: Colors.grey[300],
                    child: const Icon(Icons.image_not_supported, size: 50),
                  ),
                ),
              ),
              // أفاتار السايح
              Positioned(
                bottom: -15,
                left: 16,
                child: CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 29,
                    backgroundImage:
                        tourist.image.isNotEmpty ? NetworkImage(tourist.image) : null,
                    child: tourist.image.isEmpty
                        ? const Icon(Icons.person, size: 35, color: Colors.grey)
                        : null,
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: EdgeInsets.fromLTRB(
              SizeConfig.width * 0.04,
              SizeConfig.height * 0.03,
              SizeConfig.width * 0.04,
              SizeConfig.height * 0.02,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // اسم الرحلة
                Text(
                  trip.name,
                  style: AppTextStyles.title18BlackBold,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),

                // اسم السايح
                Row(
                  children: [
                    const Icon(Icons.person_outline, size: 18, color: Colors.grey),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        tourist.name,
                        style: AppTextStyles.title16BlackW500,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // التاريخ
                Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined, size: 18, color: Colors.grey),
                    const SizedBox(width: 8),
                    Text(
                      formattedDate,
                      style: AppTextStyles.title14Grey,
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // السعر + الحالة
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${trip.price.toStringAsFixed(0)} ج.م',
                      style: AppTextStyles.title20PrimaryColorW500,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: statusColor, width: 1.2),
                      ),
                      child: Text(
                        statusTextAr,
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.w600,
                          fontSize: getResponsiveFontSize(fontSize: 13),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // التقييم
                Row(
                  children: [
                    _buildStars(trip.averageRating),
                    const SizedBox(width: 8),
                    Text(
                      '(${trip.averageRating.toStringAsFixed(1)})',
                      style: AppTextStyles.title14Grey,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}