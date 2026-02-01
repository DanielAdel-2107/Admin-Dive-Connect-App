// lib/features/diver_profile/cubit/diver_trips_state.dart

part of 'diver_trips_cubit.dart';

abstract class DiverTripsState {}

class DiverTripsInitial extends DiverTripsState {}

class DiverTripsLoading extends DiverTripsState {}

class DiverTripsLoaded extends DiverTripsState {}

class DiverTripsError extends DiverTripsState {
  final String message;
  DiverTripsError({required this.message});
}