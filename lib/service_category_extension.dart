import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
extension ServiceCategoryExtension on ServiceCategory {
  @NowaGenerated()
  String get nameAr {
    switch (this) {
      case ServiceCategory.cleaning:
        return 'تنظيف';
      case ServiceCategory.tutoring:
        return 'تدريس';
      case ServiceCategory.repair:
        return 'إصلاح';
      case ServiceCategory.delivery:
        return 'توصيل';
      case ServiceCategory.beauty:
        return 'تجميل';
      case ServiceCategory.photography:
        return 'تصوير';
      case ServiceCategory.tech:
        return 'تقنية';
      case ServiceCategory.cooking:
        return 'طبخ';
      case ServiceCategory.driving:
        return 'سواقة';
      case ServiceCategory.other:
        return 'أخرى';
    }
  }

  @NowaGenerated()
  String get nameEn {
    switch (this) {
      case ServiceCategory.cleaning:
        return 'Cleaning';
      case ServiceCategory.tutoring:
        return 'Tutoring';
      case ServiceCategory.repair:
        return 'Repair';
      case ServiceCategory.delivery:
        return 'Delivery';
      case ServiceCategory.beauty:
        return 'Beauty';
      case ServiceCategory.photography:
        return 'Photography';
      case ServiceCategory.tech:
        return 'Tech Support';
      case ServiceCategory.cooking:
        return 'Cooking';
      case ServiceCategory.driving:
        return 'Driving';
      case ServiceCategory.other:
        return 'Other';
    }
  }
}
