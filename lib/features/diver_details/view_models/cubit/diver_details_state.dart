part of 'diver_details_cubit.dart';

@immutable
sealed class DiverDetailsState {}

final class DiverDetailsInitial extends DiverDetailsState {}
final class GetDiverDetailsLoading extends DiverDetailsState {}
final class GetDiverDetailsSuccess extends DiverDetailsState {}
final class GetDiverDetailsFailure extends DiverDetailsState {
  final String error;

  GetDiverDetailsFailure({required this.error});
}
