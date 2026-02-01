import 'package:bloc/bloc.dart';
import 'package:dive_admin/core/network/supabase/database/get_data_with_spacific_id.dart';
import 'package:dive_admin/features/trips_requests/models/user_model.dart';
import 'package:meta/meta.dart';

part 'divers_state.dart';

class DiversCubit extends Cubit<DiversState> {
  DiversCubit() : super(DiversInitial()){
    getDivers();
  }
  // var
  List<UserModel> diversList = [];
  // get divers
  void getDivers() async {
    try {
      emit(GetDiversLoading());
      final response = await getDataWithSpacificId(
        tableName: "users",
        id: "diver",
        primaryKey: "role",
      );
      diversList =
          response.map<UserModel>((e) => UserModel.fromJson(e)).toList();
      emit(GetDiversSuccess());
    } catch (e) {
      emit(GetDiversFailure(errorMessage: e.toString()));
    }
  }
}
