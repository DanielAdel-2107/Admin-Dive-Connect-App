part of 'add_course_cubit.dart';

@immutable
sealed class AddCourseState {}

final class AddCourseInitial extends AddCourseState {}
// -- pick course image
final class PickImageSuccess extends AddCourseState {}
final class PickImageFailure extends AddCourseState {
  final String errorMessage;
  PickImageFailure(this.errorMessage);
}
// -- toggle paid course
final class TogglePaidCourseState extends AddCourseState {}
// -- add course outcome
final class AddCourseOutcomeState extends AddCourseState {}
// -- remove course outcome
final class RemoveCourseOutcomeState extends AddCourseState {}
// -- add requirement
final class AddRequirementState extends AddCourseState {}
// -- remove requirement
final class RemoveRequirementState extends AddCourseState {}
// -- submit course
final class SubmitCourseInProgress extends AddCourseState {}
final class SubmitCourseSuccess extends AddCourseState {}
final class SubmitCourseFailure extends AddCourseState {
  final String errorMessage;
  SubmitCourseFailure({required this.errorMessage});
}