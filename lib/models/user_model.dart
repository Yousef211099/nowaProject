import 'package:a/user_role.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
class UserModel {
  UserModel({
    required this.id,
    required this.email,
    required this.fullName,
    required this.phoneNumber,
    required this.role,
    this.profileImageUrl,
    this.bio,
    this.rating,
    this.totalReviews,
    required this.createdAt,
    this.isVerified = false,
    this.city,
    this.area,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      fullName: json['full_name'] as String,
      phoneNumber: json['phone_number'] as String,
      role: UserRole.values.firstWhere(
        (e) => e.name == json['role'],
        orElse: () => UserRole.customer,
      ),
      profileImageUrl: json['profile_image_url'] as String?,
      bio: json['bio'] as String?,
      rating: json['rating'] != null
          ? (json['rating'] as num).toDouble()
          : null,
      totalReviews: json['total_reviews'] as int?,
      createdAt: DateTime.parse(json['created_at'] as String),
      isVerified: json['is_verified'] as bool? ?? false,
      city: json['city'] as String?,
      area: json['area'] as String?,
    );
  }

  final String id;

  final String email;

  final String fullName;

  final String phoneNumber;

  final UserRole role;

  final String? profileImageUrl;

  final String? bio;

  final double? rating;

  final int? totalReviews;

  final DateTime createdAt;

  final bool isVerified;

  final String? city;

  final String? area;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'full_name': fullName,
      'phone_number': phoneNumber,
      'role': role.name,
      'profile_image_url': profileImageUrl,
      'bio': bio,
      'rating': rating,
      'total_reviews': totalReviews,
      'created_at': createdAt.toIso8601String(),
      'is_verified': isVerified,
      'city': city,
      'area': area,
    };
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? fullName,
    String? phoneNumber,
    UserRole? role,
    String? profileImageUrl,
    String? bio,
    double? rating,
    int? totalReviews,
    DateTime? createdAt,
    bool? isVerified,
    String? city,
    String? area,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      role: role ?? this.role,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      bio: bio ?? this.bio,
      rating: rating ?? this.rating,
      totalReviews: totalReviews ?? this.totalReviews,
      createdAt: createdAt ?? this.createdAt,
      isVerified: isVerified ?? this.isVerified,
      city: city ?? this.city,
      area: area ?? this.area,
    );
  }
}
