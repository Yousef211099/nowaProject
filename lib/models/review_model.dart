import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
class ReviewModel {
  ReviewModel({
    required this.id,
    required this.bookingId,
    required this.serviceId,
    required this.customerId,
    required this.providerId,
    required this.rating,
    this.comment,
    required this.createdAt,
    this.customerName,
    this.customerImageUrl,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'] as String,
      bookingId: json['booking_id'] as String,
      serviceId: json['service_id'] as String,
      customerId: json['customer_id'] as String,
      providerId: json['provider_id'] as String,
      rating: (json['rating'] as num).toDouble(),
      comment: json['comment'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      customerName: json['customer_name'] as String?,
      customerImageUrl: json['customer_image_url'] as String?,
    );
  }

  final String id;

  final String bookingId;

  final String serviceId;

  final String customerId;

  final String providerId;

  final double rating;

  final String? comment;

  final DateTime createdAt;

  /// Joined data
  final String? customerName;

  final String? customerImageUrl;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'booking_id': bookingId,
      'service_id': serviceId,
      'customer_id': customerId,
      'provider_id': providerId,
      'rating': rating,
      'comment': comment,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
