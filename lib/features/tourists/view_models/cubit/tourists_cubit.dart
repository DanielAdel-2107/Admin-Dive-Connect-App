import 'package:bloc/bloc.dart';
import 'package:dive_admin/core/network/supabase/database/get_data_with_spacific_id.dart';
import 'package:dive_admin/features/trips_requests/models/user_model.dart';
import 'package:meta/meta.dart';

part 'tourists_state.dart';

class TouristsCubit extends Cubit<TouristsState> {
  TouristsCubit() : super(TouristsInitial()) {
    getTourists();
  }
  // var
  List<UserModel> touristsList = [];
  // get tourists
  getTourists() async {
    try {
      emit(GetTouristsLoading());
      final response = await getDataWithSpacificId(
        tableName: "users",
        id: "tourist",
        primaryKey: "role",
      );
      touristsList =
          response.map<UserModel>((e) => UserModel.fromJson(e)).toList();
      emit(GetTouristsSuccess());
    } catch (e) {
      emit(GetTouristsFailure(errorMessage: e.toString()));
    }
  }
}
