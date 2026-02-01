import 'package:dive_admin/core/components/quick_alert.dart';
import 'package:dive_admin/features/diver_details/views/widgets/empty_lottie.dart';
import 'package:dive_admin/features/new_diver_requests/view_models/cubit/new_diver_requests_cubit.dart';
import 'package:dive_admin/features/new_diver_requests/views/widgets/new_diver_request_list_tile.dart';
import 'package:dive_admin/features/tourist_details/views/widgets/loading_lottie.dart';
import 'package:dive_admin/features/tourists/views/widgets/custom_failure_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quickalert/models/quickalert_type.dart';

class NewDiversRequestsListView extends StatelessWidget {
  const NewDiversRequestsListView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocConsumer<NewDiverRequestsCubit, NewDiverRequestsState>(
        buildWhen: (previous, current) =>
            current is GetNewDiverRequestsSuccess ||
            current is GetNewDiverRequestsLoading ||
            current is GetNewDiverRequestsFailure ||
            current is ChangeRequestStatusSuccess,
        listener: (context, state) {
          if (state is ChangeRequestStatusSuccess) {
            quickAlert(
                type: QuickAlertType.success,
                title: "Success",
                text: "Request status updated successfully");
          }
          if (state is ChangeRequestStatusFailure) {
            quickAlert(
                type: QuickAlertType.error,
                title: "Error",
                text: state.errorMessage);
          }
        },
        builder: (context, state) {
          if (state is GetNewDiverRequestsLoading) {
            return LoadingLottie();
          }
          if (state is GetNewDiverRequestsFailure) {
            return CustomFailureMesage(errorMessage: state.errorMessage);
          }
          var cubit = context.read<NewDiverRequestsCubit>();
          return cubit.filteredNewDiversRequests.isEmpty
              ? EmptyLottie()
              : ListView.builder(
                  itemCount: cubit.filteredNewDiversRequests.length,
                  itemBuilder: (context, index) {
                    return NewDiverRequestListTile(
                      key: ValueKey(cubit.filteredNewDiversRequests[index].id),
                      diver: cubit.filteredNewDiversRequests[index],
                      onApprove: () {
                        cubit.handleDiverRequest(
                          diver: cubit.filteredNewDiversRequests[index],
                          action: DiverRequestAction.approve,
                        );
                      },
                      onReject: () {
                        cubit.handleDiverRequest(
                          diver: cubit.filteredNewDiversRequests[index],
                          action: DiverRequestAction.reject,
                        );
                      },
                    );
                  },
                );
        },
      ),
    );
  }
}
