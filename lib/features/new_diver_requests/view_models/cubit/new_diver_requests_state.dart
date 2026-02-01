part of 'new_diver_requests_cubit.dart';

@immutable
sealed class NewDiverRequestsState {}

final class NewDiverRequestsInitial extends NewDiverRequestsState {}

final class GetNewDiverRequestsLoading extends NewDiverRequestsState {}

final class GetNewDiverRequestsSuccess extends NewDiverRequestsState {}

final class GetNewDiverRequestsFailure extends NewDiverRequestsState {
  final String errorMessage;
  GetNewDiverRequestsFailure({required this.errorMessage});
}

//
final class ChangeRequestStatusLoading extends NewDiverRequestsState {
  final String diverId;
  final DiverRequestAction action;

  ChangeRequestStatusLoading({
    required this.diverId,
    required this.action,
  });
}

final class ChangeRequestStatusSuccess extends NewDiverRequestsState {}

final class ChangeRequestStatusFailure extends NewDiverRequestsState {
  final String errorMessage;
  ChangeRequestStatusFailure({required this.errorMessage});
}
