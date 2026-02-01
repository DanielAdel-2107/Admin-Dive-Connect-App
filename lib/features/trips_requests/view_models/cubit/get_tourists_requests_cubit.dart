import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:dive_admin/core/di/dependancy_injection.dart';
import 'package:dive_admin/core/network/supabase/database/get_data_with_multiple_ids.dart';
import 'package:dive_admin/core/network/supabase/database/get_stream_data.dart';
import 'package:dive_admin/core/notifications/fcm_notification.dart';
import 'package:dive_admin/features/trips_requests/models/booking_trip_model.dart';
import 'package:dive_admin/features/trips_requests/models/user_model.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'get_tourists_requests_state.dart';

class GetTouristRequestsCubit extends Cubit<GetTouristRequestsState> {
  GetTouristRequestsCubit() : super(GetTouristRequestsLoading()) {
    fetchRequests();
  }

  List<BookingTripModel> bookings = [];
  Map<String, List<BookingTripModel>> bookingsByStatus = {};
  StreamSubscription? _streamSubscription;

  Future<void> fetchRequests() async {
    emit(GetTouristRequestsLoading());
    try {
      _streamSubscription?.cancel();
      _streamSubscription = streamData(tableName: "bookings").listen(
        (event) async {
          if (event.isEmpty) {
            emit(GetTouristRequestsFailure(message: "No Requests Found"));
            return;
          }

          bookings = event.map((e) => BookingTripModel.fromJson(e)).toList();

          // اجلب كل المستخدمين مرة واحدة لتقليل الـ queries
          final userIds = bookings.map((b) => b.userId).toSet().toList();
          final diverIds = bookings.map((b) => b.diverId).whereType<String>().toSet().toList();

          final usersFuture = getDataWithMultipleIds(
            tableName: "users",
            primaryKey: "id",
            ids: userIds,
          );
          final diversFuture = getDataWithMultipleIds(
            tableName: "users",
            primaryKey: "id",
            ids: diverIds,
          );

          final responses = await Future.wait([usersFuture, diversFuture]);
          final usersMap = {for (var u in responses[0]) u['id']: UserModel.fromJson(u)};
          final diversMap = {for (var d in responses[1]) d['id']: UserModel.fromJson(d)};

          bookings = bookings.map((b) {
            return b.copyWith(
              touristModel: usersMap[b.userId],
              diverModel: diversMap[b.diverId],
            );
          }).toList();

          _groupBookingsByStatus();
          emit(GetTouristRequestsSuccess());
        },
        onError: (error) => emit(GetTouristRequestsFailure(message: error.toString())),
      );
    } catch (e) {
      emit(GetTouristRequestsFailure(message: e.toString()));
    }
  }

  Future<void> updateRequestStatus(BookingTripModel trip, String newStatus) async {
    emit(UpdateRequestsLoading());
    try {
      await getIt<SupabaseClient>()
          .from("bookings")
          .update({'status': newStatus})
          .eq("id", trip.id);

      final user = trip.touristModel;
      final diver = trip.diverModel;

      if (user != null) {
        await Future.wait((user.tokens ?? []).map((token) =>
            getIt<NotificationsHelper>().sendNotification(
                  title: newStatus == 'waiting_for_diver' ? 'Request Accepted' : 'Request Rejected',
                  body: newStatus == 'waiting_for_diver'
                      ? 'Diver (${diver?.name}) has accepted your request'
                      : 'Admin rejected your request',
                  imageUrl: newStatus == 'waiting_for_diver' ? diver?.image : null,
                  token: token,
                )));
      }

      if (newStatus == "waiting_for_diver" && diver != null) {
        await Future.wait((diver.tokens ?? []).map((token) =>
            getIt<NotificationsHelper>().sendNotification(
                  title: "New Request",
                  body: "Request from Tourist (${user?.name})",
                  imageUrl: newStatus == 'waiting_for_diver' ? user?.image : null,
                  token: token,
                )));
      }

      emit(UpdateRequestsSuccess());
    } catch (e) {
      emit(GetTouristRequestsFailure(message: "Failed to update status: $e"));
    }
  }

  void _groupBookingsByStatus() {
    bookingsByStatus.clear();
    for (var booking in bookings) {
      bookingsByStatus.putIfAbsent(booking.status, () => []).add(booking);
    }
  }

  List<BookingTripModel> getPendingBookings() => bookingsByStatus['pending'] ?? [];
  List<BookingTripModel> getWaitingForDiverBookings() => bookingsByStatus['waiting_for_diver'] ?? [];
  List<BookingTripModel> getActiveBookings() => bookingsByStatus['active'] ?? [];
  List<BookingTripModel> getCompletedBookings() => bookingsByStatus['completed'] ?? [];
  List<BookingTripModel> getDeclinedBookings() =>
      (bookingsByStatus['rejected'] ?? []) + (bookingsByStatus['cancelled'] ?? []);

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
