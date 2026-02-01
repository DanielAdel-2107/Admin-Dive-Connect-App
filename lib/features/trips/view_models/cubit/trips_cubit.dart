import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:dive_admin/core/network/supabase/database/get_stream_data.dart';
import 'package:dive_admin/features/trips/models/trip_model.dart';
import 'package:meta/meta.dart';

part 'trips_state.dart';

class TripsCubit extends Cubit<TripsState> {
  TripsCubit() : super(TripsInitial());

  StreamSubscription? _streamSubscription;
  List<TripModel> trips = [];

  Future<void> fetchTrips() async {
    try {
      emit(TripsLoading());
      _streamSubscription = streamData(tableName: "trips").listen(
        (event) {
          trips = event.map((e) => TripModel.fromJson(e)).toList();
          emit(TripsSuccess(trips: trips));
        },
        onError: (error) {
          emit(TripsFailure(errorMessage: error.toString()));
        },
      );
    } catch (e) {
      emit(TripsFailure(errorMessage: e.toString()));
    }
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
