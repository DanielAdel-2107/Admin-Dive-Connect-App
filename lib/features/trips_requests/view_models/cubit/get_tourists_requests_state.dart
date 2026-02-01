part of 'get_tourists_requests_cubit.dart';

@immutable
sealed class GetTouristRequestsState {}

final class GetTouristRequestsInitial extends GetTouristRequestsState {}
final class GetTouristRequestsLoading extends GetTouristRequestsState {}
final class GetTouristRequestsSuccess extends GetTouristRequestsState {}
final class GetTouristRequestsFailure extends GetTouristRequestsState {
  final String message;
  GetTouristRequestsFailure({required this.message});
}
final class UpdateRequestsLoading extends GetTouristRequestsState {}
final class UpdateRequestsSuccess extends GetTouristRequestsState {}
