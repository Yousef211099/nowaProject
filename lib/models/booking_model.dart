import 'package:a/booking_status.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
class BookingModel {
  BookingModel({
    required this.id,
    required this.serviceId,
    required this.customerId,
    required this.providerId,
    required this.bookingDate,
    required this.bookingTime,
    required this.durationHours,
    required this.totalAmount,
    required this.status,
    this.customerNote,
    this.providerNote,
    this.cancellationReason,
    required this.createdAt,
    this.updatedAt,
    this.customerAddress,
    this.customerPhone,
    this.serviceName,
    this.serviceNameAr,
    this.customerName,
    this.providerName,
    this.serviceImageUrl,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'] as String,
      serviceId: json['service_id'] as String,
      customerId: json['customer_id'] as String,
      providerId: json['provider_id'] as String,
      bookingDate: DateTime.parse(json['booking_date'] as String),
      bookingTime: json['booking_time'] as String,
      durationHours: json['duration_hours'] as int,
      totalAmount: (json['total_amount'] as num).toDouble(),
      status: BookingStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => BookingStatus.pending,
      ),
      customerNote: json['customer_note'] as String?,
      providerNote: json['provider_note'] as String?,
      cancellationReason: json['cancellation_reason'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
      customerAddress: json['customer_address'] as String?,
      customerPhone: json['customer_phone'] as String?,
      serviceName: json['service_name'] as String?,
      serviceNameAr: json['service_name_ar'] as String?,
      customerName: json['customer_name'] as String?,
      providerName: json['provider_name'] as String?,
      serviceImageUrl: json['service_image_url'] as String?,
    );
  }

  final String id;

  final String serviceId;

  final String customerId;

  final String providerId;

  final DateTime bookingDate;

  final String bookingTime;

  final int durationHours;

  final double totalAmount;

  final BookingStatus status;

  final String? customerNote;

  final String? providerNote;

  final String? cancellationReason;

  final DateTime createdAt;

  final DateTime? updatedAt;

  final String? customerAddress;

  final String? customerPhone;

  /// Joined data
  final String? serviceName;

  final String? serviceNameAr;

  final String? customerName;

  final String? providerName;

  final String? serviceImageUrl;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'service_id': serviceId,
      'customer_id': customerId,
      'provider_id': providerId,
      'booking_date': bookingDate.toIso8601String(),
      'booking_time': bookingTime,
      'duration_hours': durationHours,
      'total_amount': totalAmount,
      'status': status.name,
      'customer_note': customerNote,
      'provider_note': providerNote,
      'cancellation_reason': cancellationReason,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'customer_address': customerAddress,
      'customer_phone': customerPhone,
    };
  }
}
