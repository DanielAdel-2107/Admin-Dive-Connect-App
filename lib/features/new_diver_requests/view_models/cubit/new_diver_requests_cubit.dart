import 'package:bloc/bloc.dart';
import 'package:dive_admin/core/di/dependancy_injection.dart';
import 'package:dive_admin/core/network/supabase/database/get_data_with_spacific_id.dart';
import 'package:dive_admin/core/notifications/fcm_notification.dart';
import 'package:dive_admin/features/trips_requests/models/user_model.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'new_diver_requests_state.dart';

enum DiverRequestAction {
  approve,
  reject,
}

class NewDiverRequestsCubit extends Cubit<NewDiverRequestsState> {
  NewDiverRequestsCubit() : super(GetNewDiverRequestsLoading()) {
    getNewDiverRequests();
  }
  //-- variables
  List<UserModel> newDiversRequests = [];
  List<UserModel> filteredNewDiversRequests = [];
  final supabase = getIt<SupabaseClient>();
  //-- functions

  getNewDiverRequests() async {
    try {
      emit(GetNewDiverRequestsLoading());
      final response = await getDataWithSpacificId(
        tableName: "users",
        primaryKey: "status",
        id: UserStatus.pending.name,
      );
      newDiversRequests = response.map((e) => UserModel.fromJson(e)).toList();
      filteredNewDiversRequests = newDiversRequests;
      emit(GetNewDiverRequestsSuccess());
    } catch (e) {
      emit(GetNewDiverRequestsFailure(
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> handleDiverRequest({
    required UserModel diver,
    required DiverRequestAction action,
  }) async {
    try {
      emit(ChangeRequestStatusLoading(
        diverId: diver.id,
        action: action,
      ));
      final status = action == DiverRequestAction.approve
          ? UserStatus.approved.name
          : UserStatus.rejected.name;

      final notificationData = _getNotificationContent(action);
      await supabase
          .from('users')
          .update({'status': status}).eq('id', diver.id);
      newDiversRequests.removeWhere((element) => element.id == diver.id);
      filteredNewDiversRequests
          .removeWhere((element) => element.id == diver.id);
      final tokens = diver.tokens ?? [];
      if (tokens.isNotEmpty) {
        await Future.wait(
          tokens.map(
            (token) => getIt<NotificationsHelper>().sendNotification(
              title: notificationData.title,
              body: notificationData.body,
              token: token,
            ),
          ),
        );
      }
      emit(ChangeRequestStatusSuccess());
    } catch (e) {
      emit(
        ChangeRequestStatusFailure(
          errorMessage: e.toString(),
        ),
      );
    }
  }

  ({String title, String body}) _getNotificationContent(
      DiverRequestAction action) {
    switch (action) {
      case DiverRequestAction.approve:
        return (
          title: "🎉 Request Approved",
          body:
              "Great news! The admin has approved your request. You can now access and view available diving trips.",
        );

      case DiverRequestAction.reject:
        return (
          title: "⚠️ Request Not Approved",
          body:
              "Thank you for your interest. Unfortunately, your request was not approved this time. You’re welcome to apply again later.",
        );
    }
  }

  // search diver requests
  searchDiversRequests({required String query}) {
    EasyDebounce.debounce(
      'searchNewDiversRequests',
      Duration(milliseconds: 500),
      () {
        if (query.isEmpty) {
          filteredNewDiversRequests = newDiversRequests;
        } else {
          filteredNewDiversRequests = newDiversRequests
              .where((element) =>
                  element.name.toLowerCase().contains(query.toLowerCase()))
              .toList();
        }
        emit(GetNewDiverRequestsSuccess());
      },
    );
  }
}
