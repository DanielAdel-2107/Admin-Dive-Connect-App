part of 'tourists_cubit.dart';

@immutable
sealed class TouristsState {}

final class TouristsInitial extends TouristsState {}

final class GetTouristsLoading extends TouristsState {}

final class GetTouristsSuccess extends TouristsState {}

final class GetTouristsFailure extends TouristsState {
  final String errorMessage;
  GetTouristsFailure({required this.errorMessage});
}
