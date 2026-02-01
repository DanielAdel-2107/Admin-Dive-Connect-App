import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:dive_admin/core/helper/location_helper.dart';
import 'package:dive_admin/core/helper/pick_image.dart';
import 'package:dive_admin/core/network/supabase/database/add_data.dart';
import 'package:dive_admin/core/network/supabase/storage/upload_file.dart';
import 'package:dive_admin/features/pick_location/views/screens/pick_location_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
part 'add_trip_state.dart';

class AddTripCubit extends Cubit<AddTripState> {
  AddTripCubit() : super(AddTripInitial());
  final tripNameController = TextEditingController();
  final descriptionController = TextEditingController();
  final imageUrlController = TextEditingController();
  final priceController = TextEditingController();
  final tripLocationController = TextEditingController();
  double ? lat, lng;
  File? file;
  final formKey = GlobalKey<FormState>();

  Future<void> addTrip() async {
    if (!formKey.currentState!.validate() && file == null) {
      emit(AddTripFailure(errorMessage: "Please fill in all required fields."));
      return;
    }
    emit(AddTripLoading());
    try {
      await addData(
        tableName: "trips",
        data: {
          'name': tripNameController.text,
          'description': descriptionController.text,
          'image_url': await uploadFileToSupabaseStorage(file: file!),
          'price': double.tryParse(priceController.text) ?? 0.0,
          'trip_location': tripLocationController.text,
          'trip_lat': lat,
          'trip_lng': lng,
          'average_rating': 0,
        },
      );
      emit(AddTripSuccess());
    } catch (e) {
      emit(AddTripFailure(errorMessage: e.toString()));
    }
  }

  //
  pickTripImage() async {
    try {
      emit(PickImageLoading());
      final pickedFile = await pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        file = File(pickedFile.path);
        emit(PickImageSuccess());
      }
    } on Exception catch (e) {
      emit(PickImageFailure(errorMessage: e.toString()));
    }
  }

  //
  chooseLocation(
      {required BuildContext context, required String position}) async {
    LatLng? picked = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PickLocationScreen()),
    );
    if (picked != null) {
      print("Selected location: ${picked.latitude}, ${picked.longitude}");
      final cityName = await LocationHelper.getCityNameFromCoordinates(
        picked.latitude,
        picked.longitude,
      );
      lat = picked.latitude;
      lng = picked.longitude;
      tripLocationController.text = cityName!;
    }
  }
}
