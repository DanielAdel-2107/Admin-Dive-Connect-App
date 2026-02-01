import 'package:bloc/bloc.dart';
import 'package:dive_admin/core/di/dependancy_injection.dart';
import 'package:dive_admin/features/diver_details/models/diver_model.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'diver_details_state.dart';

class DiverDetailsCubit extends Cubit<DiverDetailsState> {
  DiverDetailsCubit() : super(DiverDetailsInitial());
  DiverModel? diverModel;
  final supabase = getIt<SupabaseClient>();
  getDiverDetails({required String id}) async {
    try {
      emit(GetDiverDetailsLoading());
      final resonse = await supabase
          .from("divers_profiles")
          .select()
          .eq("user_id", id)
          .single();
      diverModel = DiverModel.fromJson(resonse);
      emit(GetDiverDetailsSuccess());
    } catch (e) {
      emit(GetDiverDetailsFailure(error: e.toString()));
    }
  }
}
