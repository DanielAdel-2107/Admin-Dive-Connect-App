import 'package:dive_admin/features/diver_details/view_models/cubit/diver_trips_cubit.dart';
import 'package:dive_admin/features/diver_details/views/widgets/diver_trips_list_view.dart';
import 'package:dive_admin/features/tourist_details/views/widgets/loading_lottie.dart';
import 'package:dive_admin/features/tourists/views/widgets/custom_failure_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DiverTripsTab extends StatelessWidget {
  const DiverTripsTab({super.key, required this.diverId});
  final String diverId;
  @override
  Widget build(BuildContext context) {
    context.read<DiverTripsCubit>().fetchDiverTrips(diverId: diverId);
    return BlocBuilder<DiverTripsCubit, DiverTripsState>(
      builder: (context, state) {
        if (state is DiverTripsLoading) {
          return LoadingLottie();
        }
        if (state is DiverTripsError) {
          return CustomFailureMesage(
            errorMessage: state.message,
          );
        }
        final diverTrips = context.read<DiverTripsCubit>().trips;
        return DiverTripsListView(diverTrips:  diverTrips);
      },
    );
  }
}
