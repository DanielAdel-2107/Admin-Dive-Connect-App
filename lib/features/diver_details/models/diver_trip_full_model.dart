// lib/features/diver_profile/models/diver_trip_with_tourist_model.dart

import 'package:dive_admin/features/trips/models/trip_model.dart';
import 'package:dive_admin/features/trips_requests/models/user_model.dart';

class DiverTripWithTouristModel {
  final String bookingId;
  final String status;
  final DateTime scheduledDate;
  final String? notes;
  final DateTime createdAt;
  final UserModel tourist;
  final TripModel trip;

  DiverTripWithTouristModel({
    required this.bookingId,
    required this.status,
    required this.scheduledDate,
    this.notes,
    required this.createdAt,
    required this.tourist,
    required this.trip,
  });

  factory DiverTripWithTouristModel.fromJson(Map<String, dynamic> json) {
    return DiverTripWithTouristModel(
      bookingId: json['booking_id'] as String,
      status: json['booking_status'] as String,
      scheduledDate: DateTime.parse(json['scheduled_date'] as String),
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['booking_created_at'] as String),
      tourist: UserModel(
        id: json['tourist_id'] as String,
        name: json['tourist_name'] as String,
        email: json['tourist_email'] as String,
        phone: (json['tourist_phone'] as String?) ?? '',
        image: (json['tourist_image'] as String?) ?? '',
        role: 'tourist',
        tokens: [],
        createdAt: DateTime.now(), // مش مهم هنا
      ),
      trip: TripModel(
        id: json['trip_id'] as String,
        name: json['trip_name'] as String,
        description: (json['trip_description'] as String?) ?? '',
        imageUrl: (json['trip_image_url'] as String?) ?? '',
        price: (json['trip_price'] as num).toDouble(),
        tripLat: (json['trip_lat'] as num).toDouble(),
        tripLng: (json['trip_lng'] as num).toDouble(),
        tripLocation: json['trip_location'] as String,
        averageRating: (json['average_rating'] as num?)?.toDouble() ?? 0.0,
        createdAt: DateTime.now(),
      ),
    );
  }
}