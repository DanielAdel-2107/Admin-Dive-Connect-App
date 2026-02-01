import 'package:dive_admin/core/components/quick_alert.dart';
import 'package:dive_admin/core/utilies/colors/app_colors.dart';
import 'package:dive_admin/core/utilies/extensions/app_extensions.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:dive_admin/features/trips_requests/views/widgets/custom_tab_bar.dart';
import 'package:dive_admin/features/trips_requests/models/booking_trip_model.dart';
import 'package:dive_admin/features/trips_requests/view_models/cubit/get_tourists_requests_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:quickalert/models/quickalert_type.dart';

class TripsRequestsScreen extends StatelessWidget {
  const TripsRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const TripsRequestsScreenBody(),
    );
  }
}

class TripsRequestsScreenBody extends StatelessWidget {
  const TripsRequestsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetTouristRequestsCubit(),
      child: BlocConsumer<GetTouristRequestsCubit, GetTouristRequestsState>(
        listener: (context, state) {
          if (state is GetTouristRequestsFailure) {
            quickAlert(type: QuickAlertType.error, text: state.message);
          } else if (state is UpdateRequestsSuccess) {
            context.popScreen();
            quickAlert(
              type: QuickAlertType.success,
              title: "Success",
              text: "Request status updated successfully",
              onConfirmBtnTap: () {
                Navigator.pop(context);
                context.read<GetTouristRequestsCubit>().fetchRequests();
              },
            );
          } else if (state is UpdateRequestsLoading) {
            quickAlert(
                type: QuickAlertType.loading, text: "Updating request...");
          }
        },
        builder: (context, state) {
          if (state is GetTouristRequestsLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: Colors.white,
              ),
            );
          }
          if (state is GetTouristRequestsFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    color: Colors.redAccent,
                    size: SizeConfig.width * 0.1,
                  ),
                  SizedBox(height: SizeConfig.height * 0.02),
                  Text(
                    state.message,
                    style: AppTextStyles.title20WhiteW500,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: SizeConfig.height * 0.02),
                  ElevatedButton(
                    onPressed: () => context.read<GetTouristRequestsCubit>()
                      ..fetchRequests(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.thirdColor,
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.width * 0.1,
                        vertical: SizeConfig.height * 0.01,
                      ),
                    ),
                    child: Text(
                      'Retry',
                      style: AppTextStyles.title16White500,
                    ),
                  ),
                ],
              ),
            );
          }
          final cubit = context.read<GetTouristRequestsCubit>();
          return DefaultTabController(
            length: 5,
            child: Column(
              children: [
                CustomTabBar(tabs: const [
                  "Pending",
                  "Waiting for Diver",
                  "Active",
                  "Completed",
                  "Rejected",
                ]),
                Expanded(
                  child: TabBarView(
                    children: [
                      _buildTripList(cubit.getPendingBookings(), context),
                      _buildTripList(cubit.getWaitingForDiverBookings(), context),
                      _buildTripList(cubit.getActiveBookings(), context),
                      _buildTripList(cubit.getCompletedBookings(), context),
                      _buildTripList(cubit.getDeclinedBookings(), context),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTripList(List<BookingTripModel> trips, BuildContext context) {
    if (trips.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.info_outline,
              color: Colors.grey,
              size: SizeConfig.width * 0.12,
            ),
            SizedBox(height: SizeConfig.height * 0.02),
            Text(
              'No requests found',
              style: AppTextStyles.title18Grey,
            ),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: EdgeInsets.all(SizeConfig.width * 0.04),
      itemCount: trips.length,
      itemBuilder: (context, index) {
        final trip = trips[index];
        return _TripRequestCard(trip: trip);
      },
    );
  }
}

class _TripRequestCard extends StatelessWidget {
  final BookingTripModel trip;

  const _TripRequestCard({required this.trip});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.only(bottom: SizeConfig.height * 0.02),
      color: AppColors.thirdColor.withOpacity(0.5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.04,
          vertical: SizeConfig.height * 0.02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(trip.touristModel!.name, style: AppTextStyles.title20WhiteW500),
                _buildStatusChip(trip.status),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Diver name: ${trip.diverModel!.name}',
              style: AppTextStyles.title14White400,
            ),
            SizedBox(height: SizeConfig.height * 0.005),
            Text(
              'Scheduled: ${DateFormat('dd MMM yyyy, hh:mm a').format(trip.scheduledDate)}',
              style: AppTextStyles.title14White400,
            ),
            if (trip.notes != null && trip.notes!.isNotEmpty) ...[
              SizedBox(height: SizeConfig.height * 0.01),
              Text(
                'Notes: ${trip.notes}',
                style: AppTextStyles.title14White400,
              ),
            ],
            SizedBox(height: SizeConfig.height * 0.015),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (trip.status == 'pending') ...[
                  TextButton(
                    onPressed: () {
                      context
                          .read<GetTouristRequestsCubit>()
                          .updateRequestStatus(
                            trip,
                            'waiting_for_diver',
                          );
                    },
                    child: const Text(
                      'Accept',
                      style: TextStyle(color: Colors.green),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      context
                          .read<GetTouristRequestsCubit>()
                          .updateRequestStatus(
                            trip,
                            'rejected',
                          );
                    },
                    child: const Text(
                      'Reject',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showStatusBottomSheet(BuildContext context, BookingTripModel trip) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.kSecondryColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Update Request Status',
                style: AppTextStyles.title20WhiteW500,
              ),
              const SizedBox(height: 16),
              ..._buildStatusOptions(context, trip.id),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _buildStatusOptions(BuildContext context, String tripId) {
    final cubit = context.read<GetTouristRequestsCubit>();
    final List<String> statuses = [
      'pending',
      'waiting_for_diver',
      'active',
      'completed',
      'rejected',
      'cancelled',
    ];

    return statuses
        .map(
          (status) => ListTile(
            title: Text(
              status.capitalize(),
              style: AppTextStyles.title16White500,
            ),
            trailing: _buildStatusChip(status),
            onTap: () {
              cubit.updateRequestStatus(trip, status);
            },
          ),
        )
        .toList();
  }

  Widget _buildStatusChip(String status) {
    Color color;
    switch (status) {
      case 'pending':
        color = Colors.orange;
        break;
      case 'waiting_for_diver':
        color = Colors.blueAccent;
        break;
      case 'active':
        color = Colors.lightGreen;
        break;
      case 'completed':
        color = Colors.green;
        break;
      case 'rejected':
        color = Colors.red;
        break;
      case 'cancelled':
        color = Colors.grey;
        break;
      default:
        color = AppColors.thirdColor;
    }
    return Chip(
      label: Text(
        status.capitalize(),
        style: AppTextStyles.title12WhiteBold,
      ),
      backgroundColor: color,
    );
  }
}

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }
}
