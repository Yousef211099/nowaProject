import 'package:flutter/material.dart';
import 'package:a/models/service_model.dart';
import 'package:a/service_category.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:provider/provider.dart';

@NowaGenerated()
class ServiceProvider extends ChangeNotifier {
  ServiceProvider();

  factory ServiceProvider.of(BuildContext context) {
    return Provider.of<ServiceProvider>(context, listen: false);
  }

  List<ServiceModel> _services = [];

  List<ServiceModel> _myServices = [];

  bool _isLoading = false;

  String? _errorMessage;

  ServiceCategory? _selectedCategory;

  String? _searchQuery;

  List<ServiceModel> get services {
    return _services;
  }

  List<ServiceModel> get myServices {
    return _myServices;
  }

  bool get isLoading {
    return _isLoading;
  }

  String? get errorMessage {
    return _errorMessage;
  }

  ServiceCategory? get selectedCategory {
    return _selectedCategory;
  }

  /// Get filtered services based on category and search
  List<ServiceModel> get filteredServices {
    var filtered = _services;
    if (_selectedCategory != null) {
      filtered = filtered
          .where((s) => s.category == _selectedCategory)
          .toList();
    }
    if (_searchQuery != null && _searchQuery!.isNotEmpty) {
      filtered = filtered
          .where(
            (s) =>
                s.title.toLowerCase().contains(_searchQuery!.toLowerCase()) ||
                s.titleAr.contains(_searchQuery!) ||
                s.description.toLowerCase().contains(
                  _searchQuery!.toLowerCase(),
                ) ||
                s.descriptionAr.contains(_searchQuery!),
          )
          .toList();
    }
    return filtered;
  }

  /// Fetch all services
  Future<void> fetchServices() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      await Future.delayed(const Duration(seconds: 1));
      _services = _generateMockServices();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Fetch services by provider
  Future<void> fetchMyServices(String providerId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      _myServices = _services.where((s) => s.providerId == providerId).toList();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Create new service
  Future<bool> createService({
    required String providerId,
    required String title,
    required String titleAr,
    required String description,
    required String descriptionAr,
    required ServiceCategory category,
    required double pricePerHour,
    String? fixedPrice,
    List<String>? imageUrls,
    String? city,
    String? area,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      final newService = ServiceModel(
        id: 'service_${DateTime.now().millisecondsSinceEpoch}',
        providerId: providerId,
        title: title,
        titleAr: titleAr,
        description: description,
        descriptionAr: descriptionAr,
        category: category,
        pricePerHour: pricePerHour,
        fixedPrice: fixedPrice,
        imageUrls: imageUrls ?? [],
        createdAt: DateTime.now(),
        city: city,
        area: area,
      );
      _myServices.insert(0, newService);
      _services.insert(0, newService);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Update existing service
  Future<bool> updateService({
    required String serviceId,
    String? title,
    String? titleAr,
    String? description,
    String? descriptionAr,
    ServiceCategory? category,
    double? pricePerHour,
    String? fixedPrice,
    bool? isActive,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Delete service
  Future<bool> deleteService(String serviceId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      _myServices.removeWhere((s) => s.id == serviceId);
      _services.removeWhere((s) => s.id == serviceId);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void setCategory(ServiceCategory? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  /// Mock data generator
  List<ServiceModel> _generateMockServices() {
    return [
      ServiceModel(
        id: 'service_1',
        providerId: 'provider_1',
        title: 'Home Cleaning Service',
        titleAr: 'خدمة تنظيف منزلي',
        description: 'Professional home cleaning with eco-friendly products',
        descriptionAr: 'تنظيف منزلي احترافي بمواد صديقة للبيئة',
        category: ServiceCategory.cleaning,
        pricePerHour: 8,
        imageUrls: [
          'https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=800',
        ],
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        city: 'Amman',
        area: 'Abdoun',
        rating: 4.8,
        totalBookings: 45,
        totalReviews: 38,
        providerName: 'Sara Ahmad',
        providerRating: 4.9,
      ),
      ServiceModel(
        id: 'service_2',
        providerId: 'provider_2',
        title: 'Math Tutoring',
        titleAr: 'تدريس رياضيات',
        description: 'Expert math tutoring for all levels',
        descriptionAr: 'تدريس رياضيات احترافي لجميع المستويات',
        category: ServiceCategory.tutoring,
        pricePerHour: 12,
        imageUrls: [
          'https://images.unsplash.com/photo-1509869175650-a1d97972541a?w=800',
        ],
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
        city: 'Amman',
        area: 'Sweifieh',
        rating: 5,
        totalBookings: 62,
        totalReviews: 55,
        providerName: 'Mohammad Ali',
        providerRating: 4.95,
      ),
      ServiceModel(
        id: 'service_3',
        providerId: 'provider_3',
        title: 'Home Appliance Repair',
        titleAr: 'إصلاح أجهزة منزلية',
        description: 'Fast and reliable appliance repair service',
        descriptionAr: 'خدمة إصلاح أجهزة سريعة وموثوقة',
        category: ServiceCategory.repair,
        pricePerHour: 10,
        imageUrls: [
          'https://images.unsplash.com/photo-1581092918484-8313e1b3b7e3?w=800',
        ],
        createdAt: DateTime.now().subtract(const Duration(days: 7)),
        city: 'Zarqa',
        area: 'New Zarqa',
        rating: 4.6,
        totalBookings: 28,
        totalReviews: 22,
        providerName: 'Khaled Hassan',
        providerRating: 4.7,
      ),
    ];
  }
}
