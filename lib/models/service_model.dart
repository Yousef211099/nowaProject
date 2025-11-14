import 'package:a/service_category.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
class ServiceModel {
  ServiceModel({
    required this.id,
    required this.providerId,
    required this.title,
    required this.titleAr,
    required this.description,
    required this.descriptionAr,
    required this.category,
    required this.pricePerHour,
    this.fixedPrice,
    this.imageUrls = const [],
    this.isActive = true,
    required this.createdAt,
    this.updatedAt,
    this.city,
    this.area,
    this.rating,
    this.totalBookings,
    this.totalReviews,
    this.providerName,
    this.providerImageUrl,
    this.providerRating,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'] as String,
      providerId: json['provider_id'] as String,
      title: json['title'] as String,
      titleAr: json['title_ar'] as String,
      description: json['description'] as String,
      descriptionAr: json['description_ar'] as String,
      category: ServiceCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => ServiceCategory.other,
      ),
      pricePerHour: (json['price_per_hour'] as num).toDouble(),
      fixedPrice: json['fixed_price'] as String?,
      imageUrls: json['image_urls'] != null
          ? List<String>.from(json['image_urls'] as List)
          : [],
      isActive: json['is_active'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
      city: json['city'] as String?,
      area: json['area'] as String?,
      rating: json['rating'] != null
          ? (json['rating'] as num).toDouble()
          : null,
      totalBookings: json['total_bookings'] as int?,
      totalReviews: json['total_reviews'] as int?,
      providerName: json['provider_name'] as String?,
      providerImageUrl: json['provider_image_url'] as String?,
      providerRating: json['provider_rating'] != null
          ? (json['provider_rating'] as num).toDouble()
          : null,
    );
  }

  final String id;

  final String providerId;

  final String title;

  final String titleAr;

  final String description;

  final String descriptionAr;

  final ServiceCategory category;

  final double pricePerHour;

  final String? fixedPrice;

  final List<String> imageUrls;

  final bool isActive;

  final DateTime createdAt;

  final DateTime? updatedAt;

  final String? city;

  final String? area;

  final double? rating;

  final int? totalBookings;

  final int? totalReviews;

  /// Provider details (joined from user table)
  final String? providerName;

  final String? providerImageUrl;

  final double? providerRating;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'provider_id': providerId,
      'title': title,
      'title_ar': titleAr,
      'description': description,
      'description_ar': descriptionAr,
      'category': category.name,
      'price_per_hour': pricePerHour,
      'fixed_price': fixedPrice,
      'image_urls': imageUrls,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'city': city,
      'area': area,
      'rating': rating,
      'total_bookings': totalBookings,
      'total_reviews': totalReviews,
    };
  }
}
