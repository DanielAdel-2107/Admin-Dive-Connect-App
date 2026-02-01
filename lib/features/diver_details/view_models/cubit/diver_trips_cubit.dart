import 'package:bloc/bloc.dart';
import 'package:dive_admin/features/diver_details/models/diver_trip_full_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'diver_trips_state.dart';

class DiverTripsCubit extends Cubit<DiverTripsState> {
  DiverTripsCubit() : super(DiverTripsInitial());

  // الكيوبت هو اللي ماسك الليست، مش الـ state
  final List<DiverTripWithTouristModel> _trips = [];

  List<DiverTripWithTouristModel> get trips => List.unmodifiable(_trips);

  Future<void> fetchDiverTrips({required String diverId}) async {
    try {
      emit(DiverTripsLoading());

      final response = await Supabase.instance.client
          .from('diver_bookings_with_details') // تأكد إن الـ View موجود بالاسم ده
          .select()
          .eq('diver_id', diverId)
          .order('scheduled_date', ascending: false);

      final List data = response as List;

      _trips.clear();
      _trips.addAll(
        data.map((json) => DiverTripWithTouristModel.fromJson(json as Map<String, dynamic>)),
      );

      emit(DiverTripsLoaded());
    } on PostgrestException catch (e) {
      emit(DiverTripsError(message: e.message));
    } catch (e) {
      emit(DiverTripsError(message: 'حدث خطأ غير متوقع'));
    }
  }

  // لو عايز تعمل ريفريش
  Future<void> refresh(String diverId) async {
    await fetchDiverTrips(diverId: diverId);
  }
}