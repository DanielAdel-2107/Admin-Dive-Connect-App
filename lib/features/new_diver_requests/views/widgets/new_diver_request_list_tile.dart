import 'package:dive_admin/core/app_route/route_names.dart';
import 'package:dive_admin/core/utilies/colors/app_colors.dart';
import 'package:dive_admin/core/utilies/extensions/app_extensions.dart';
import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/features/new_diver_requests/view_models/cubit/new_diver_requests_cubit.dart';
import 'package:dive_admin/features/new_diver_requests/views/widgets/diver_actions.dart';
import 'package:dive_admin/features/new_diver_requests/views/widgets/diver_details.dart';
import 'package:dive_admin/features/trips_requests/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NewDiverRequestListTile extends StatelessWidget {
  const NewDiverRequestListTile({
    super.key,
    required this.diver,
    required this.onApprove,
    required this.onReject,
  });

  final UserModel diver;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        context.pushScreen(
          RouteNames.diverDetailsScreen,
          arguments: diver.id,
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.04,
          vertical: SizeConfig.height * 0.02,
        ),
        margin: EdgeInsets.only(
          bottom: SizeConfig.height * 0.013,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColors.thirdColor.withOpacity(0.85),
          border: Border.all(
            color: Colors.white.withOpacity(0.25),
          ),
        ),
        child: Column(
          children: [
            DiverDetails(diver: diver),
            SizedBox(height: SizeConfig.height * 0.02),
            Divider(
              color: Colors.white.withOpacity(0.15),
              height: 1,
            ),
            SizedBox(height: SizeConfig.height * 0.015),
            BlocBuilder<NewDiverRequestsCubit, NewDiverRequestsState>(
              buildWhen: (previous, current) =>
                  current is ChangeRequestStatusLoading ||
                  previous is ChangeRequestStatusLoading,
              builder: (context, state) {
                final isApproveLoading = state is ChangeRequestStatusLoading &&
                    state.diverId == diver.id &&
                    state.action == DiverRequestAction.approve;

                final isRejectLoading = state is ChangeRequestStatusLoading &&
                    state.diverId == diver.id &&
                    state.action == DiverRequestAction.reject;
                return DiverActions(
                  onApprove:
                      state is ChangeRequestStatusLoading ? null : onApprove,
                  onReject:
                      state is ChangeRequestStatusLoading ? null : onReject,
                  approveLoading: isApproveLoading,
                  rejectLoading: isRejectLoading,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
