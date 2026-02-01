import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/features/diver_details/models/diver_trip_full_model.dart';
import 'package:dive_admin/features/diver_details/views/widgets/diver_trip_card.dart';
import 'package:dive_admin/features/diver_details/views/widgets/empty_lottie.dart';
import 'package:flutter/material.dart';

class DiverTripsListView extends StatelessWidget {
  const DiverTripsListView({
    super.key,
    required this.diverTrips,
  });

  final List<DiverTripWithTouristModel> diverTrips;

  @override
  Widget build(BuildContext context) {
    return diverTrips.isEmpty
        ? EmptyLottie()
        : ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.02),
            itemCount: diverTrips.length,
            separatorBuilder: (context, index) =>
                SizedBox(height: SizeConfig.height * 0.02),
            itemBuilder: (context, index) {
              final diverTrip = diverTrips[index];
              return DiverTripCard(
                key: ValueKey(diverTrip.trip),
                diverTrip: diverTrip,
              );
            },
          );
  }
}
