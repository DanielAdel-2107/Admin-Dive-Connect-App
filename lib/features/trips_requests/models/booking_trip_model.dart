import 'package:dive_admin/features/trips_requests/models/user_model.dart';

class BookingTripModel {
  final String id;
  final String userId;
  final String diverId;
  final String tripId;
  final DateTime scheduledDate;
  final String status;
  final String? notes;
  final DateTime createdAt;
  final UserModel? touristModel;
  final UserModel? diverModel;

  BookingTripModel({
    required this.id,
    required this.userId,
    required this.tripId,
    required this.scheduledDate,
    required this.status,
    required this.createdAt,
    this.touristModel,
    this.diverModel,
    required this.diverId,
    this.notes,
  });

  factory BookingTripModel.fromJson(Map<String, dynamic> json) {
    return BookingTripModel(
      id: json['id'],
      userId: json['tourist_id'],
      diverId: json['diver_id'],
      tripId: json['trip_id'],
      scheduledDate: DateTime.parse(json['scheduled_date']),
      status: json['status'],
      notes: json['notes'] ?? "",
      createdAt: DateTime.parse(json['created_at']),
      diverModel:
          json['diver'] != null ? UserModel.fromJson(json['diver']) : null,
      touristModel:
          json['tourist'] != null ? UserModel.fromJson(json['tourist']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tourist_id': userId,
      'diver_id': diverId,
      'trip_id': tripId,
      'scheduled_date': scheduledDate.toIso8601String(),
      'status': status,
      'notes': notes,
      'created_at': createdAt.toIso8601String(),
      'diver': diverModel?.toJson(),
      'tourist': touristModel?.toJson(),
    };
  }

  BookingTripModel copyWith({
    String? id,
    String? userId,
    String? diverId,
    String? tripId,
    DateTime? scheduledDate,
    String? status,
    String? notes,
    DateTime? createdAt,
    UserModel? touristModel,
    UserModel? diverModel,
  }) {
    return BookingTripModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      diverId: diverId ?? this.diverId,
      tripId: tripId ?? this.tripId,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      touristModel: touristModel ?? this.touristModel,
      diverModel: diverModel ?? this.diverModel,
    );
  }
}
