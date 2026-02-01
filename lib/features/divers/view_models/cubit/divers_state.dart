part of 'divers_cubit.dart';

@immutable
sealed class DiversState {}

final class DiversInitial extends DiversState {}

final class GetDiversLoading extends DiversState {}

final class GetDiversSuccess extends DiversState {}

final class GetDiversFailure extends DiversState {
  final String errorMessage;
  GetDiversFailure({required this.errorMessage});
}
