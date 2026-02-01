import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:dive_admin/core/helper/pick_image.dart';
import 'package:dive_admin/core/network/supabase/database/add_data.dart';
import 'package:dive_admin/core/network/supabase/storage/upload_file.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';
part 'add_course_state.dart';

class AddCourseCubit extends Cubit<AddCourseState> {
  AddCourseCubit() : super(AddCourseInitial());
  // var
  File? image;
  bool isFreeCourse = false;
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final discountController = TextEditingController();
  final priceController = TextEditingController();
  final durationController = TextEditingController();
  final numberOfLecturesController = TextEditingController();
  final levelController = TextEditingController();
  final outcomeController = TextEditingController();
  final requirementController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  List<String> courseOutcomes = [];
  List<String> requirements = [];
  // functions
  // -- pick course image
  void pickCourseImage() async {
    try {
      await pickImage(source: ImageSource.gallery).then(
        (pickedImage) {
          if (pickedImage != null) {
            image = File(pickedImage.path);
            emit(PickImageSuccess());
          } else {
            emit(PickImageFailure("No image selected"));
          }
        },
      );
    } catch (e) {
      emit(PickImageFailure(e.toString()));
    }
  }

  // -- toggle paid course
  void togglePaidCourse(bool? value) {
    isFreeCourse = value ?? false;
    emit(TogglePaidCourseState());
  }

  // -- add course outcome
  void addCourseOutcome() {
    if (outcomeController.text.isNotEmpty) {
      courseOutcomes.add(outcomeController.text);
      outcomeController.clear();
      emit(AddCourseOutcomeState());
    }
  }

  // -- remove course outcome
  void removeCourseOutcome(String outcome) {
    courseOutcomes.remove(outcome);
    emit(RemoveCourseOutcomeState());
  }

  // -- add requirement
  void addRequirement() {
    if (requirementController.text.isNotEmpty) {
      requirements.add(requirementController.text);
      requirementController.clear();
      emit(AddRequirementState());
    }
  }

  // -- remove requirement
  void removeRequirement(String requirement) {
    requirements.remove(requirement);
    emit(RemoveRequirementState());
  }

  // -- submit course
  submitCourse() async {
    try {
      emit(SubmitCourseInProgress());
      await addData(tableName: "courses", data: {
        "title": titleController.text,
        "description": descriptionController.text,
        "image_url": await uploadFileToSupabaseStorage(file: image!),
        "lectures_count": int.tryParse(numberOfLecturesController.text) ?? 0,
        "duration": durationController.text,
        "level": levelController.text,
        "requirements": requirements,
        "outcomes": courseOutcomes,
        "price":
            isFreeCourse ? 0.0 : double.tryParse(priceController.text) ?? 0.0,
        "discount": isFreeCourse
            ? 0.0
            : double.tryParse(discountController.text) ?? 0.0,
        "is_free": isFreeCourse,
      });
      emit(SubmitCourseSuccess());
    } catch (e) {
      emit(SubmitCourseFailure(errorMessage: e.toString()));
    }
  }
}
