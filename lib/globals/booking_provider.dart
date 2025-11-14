import 'package:flutter/material.dart';
import 'package:a/models/booking_model.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:a/booking_status.dart';
import 'package:provider/provider.dart';

@NowaGenerated()
class BookingProvider extends ChangeNotifier {
  BookingProvider();

  factory BookingProvider.of(BuildContext context) {
    return Provider.of<BookingProvider>(context, listen: false);
  }

  List<BookingModel> _bookings = [];

  bool _isLoading = false;

  String? _errorMessage;

  List<BookingModel> get bookings {
    return _bookings;
  }

  bool get isLoading {
    return _isLoading;
  }

  String? get errorMessage {
    return _errorMessage;
  }

  /// Get bookings by customer
  List<BookingModel> getCustomerBookings(String customerId) {
    return _bookings.where((b) => b.customerId == customerId).toList();
  }

  /// Get bookings by provider
  List<BookingModel> getProviderBookings(String providerId) {
    return _bookings.where((b) => b.providerId == providerId).toList();
  }

  /// Get bookings by status
  List<BookingModel> getBookingsByStatus(BookingStatus status) {
    return _bookings.where((b) => b.status == status).toList();
  }

  /// Fetch all bookings for user
  Future<void> fetchBookings(String userId, {bool isProvider = false}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      await Future.delayed(const Duration(seconds: 1));
      _bookings = _generateMockBookings(userId, isProvider);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Create new booking
  Future<String?> createBooking({
    required String serviceId,
    required String customerId,
    required String providerId,
    required DateTime bookingDate,
    required String bookingTime,
    required int durationHours,
    required double totalAmount,
    String? customerNote,
    String? customerAddress,
    String? customerPhone,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      final newBooking = BookingModel(
        id: 'booking_${DateTime.now().millisecondsSinceEpoch}',
        serviceId: serviceId,
        customerId: customerId,
        providerId: providerId,
        bookingDate: bookingDate,
        bookingTime: bookingTime,
        durationHours: durationHours,
        totalAmount: totalAmount,
        status: BookingStatus.pending,
        customerNote: customerNote,
        customerAddress: customerAddress,
        customerPhone: customerPhone,
        createdAt: DateTime.now(),
      );
      _bookings.insert(0, newBooking);
      _isLoading = false;
      notifyListeners();
      return newBooking.id;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }

  /// Update booking status
  Future<bool> updateBookingStatus({
    required String bookingId,
    required BookingStatus status,
    String? providerNote,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      final index = _bookings.indexWhere((b) => b.id == bookingId);
      if (index != -1) {
        _bookings[index] = BookingModel(
          id: _bookings[index].id,
          serviceId: _bookings[index].serviceId,
          customerId: _bookings[index].customerId,
          providerId: _bookings[index].providerId,
          bookingDate: _bookings[index].bookingDate,
          bookingTime: _bookings[index].bookingTime,
          durationHours: _bookings[index].durationHours,
          totalAmount: _bookings[index].totalAmount,
          status: status,
          customerNote: _bookings[index].customerNote,
          providerNote: providerNote ?? _bookings[index].providerNote,
          createdAt: _bookings[index].createdAt,
          updatedAt: DateTime.now(),
          customerAddress: _bookings[index].customerAddress,
          customerPhone: _bookings[index].customerPhone,
        );
      }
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

  /// Cancel booking
  Future<bool> cancelBooking({
    required String bookingId,
    required String cancellationReason,
  }) async {
    return updateBookingStatus(
      bookingId: bookingId,
      status: BookingStatus.cancelled,
      providerNote: cancellationReason,
    );
  }

  /// Calculate earnings for provider
  double calculateTotalEarnings(String providerId) {
    return _bookings
        .where(
          (b) =>
              b.providerId == providerId && b.status == BookingStatus.completed,
        )
        .fold(0, (sum, booking) => sum + booking.totalAmount);
  }

  /// Get earnings by month
  Map<String, double> getMonthlyEarnings(String providerId) {
    final completedBookings = _bookings.where(
      (b) => b.providerId == providerId && b.status == BookingStatus.completed,
    );
    final Map<String, double> monthlyEarnings = {};
    for (var booking in completedBookings) {
      final monthKey =
          '${booking.bookingDate.year}-${booking.bookingDate.month.toString().padLeft(2, '0')}';
      monthlyEarnings[monthKey] =
          (monthlyEarnings[monthKey] ?? 0) + booking.totalAmount;
    }
    return monthlyEarnings;
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  /// Mock data generator
  List<BookingModel> _generateMockBookings(String userId, bool isProvider) {
    return [
      BookingModel(
        id: 'booking_1',
        serviceId: 'service_1',
        customerId: isProvider ? 'customer_1' : userId,
        providerId: isProvider ? userId : 'provider_1',
        bookingDate: DateTime.now().add(const Duration(days: 2)),
        bookingTime: '10:00 AM',
        durationHours: 3,
        totalAmount: 24,
        status: BookingStatus.confirmed,
        customerNote: 'Please bring cleaning supplies',
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
        customerAddress: 'Building 12, Abdoun',
        customerPhone: '+962789123456',
        serviceName: 'Home Cleaning Service',
        serviceNameAr: 'خدمة تنظيف منزلي',
        customerName: 'Ahmad Khaled',
        providerName: 'Sara Ahmad',
      ),
      BookingModel(
        id: 'booking_2',
        serviceId: 'service_2',
        customerId: isProvider ? 'customer_2' : userId,
        providerId: isProvider ? userId : 'provider_2',
        bookingDate: DateTime.now().subtract(const Duration(days: 1)),
        bookingTime: '4:00 PM',
        durationHours: 2,
        totalAmount: 24,
        status: BookingStatus.completed,
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
        customerAddress: 'Street 45, Sweifieh',
        customerPhone: '+962787654321',
        serviceName: 'Math Tutoring',
        serviceNameAr: 'تدريس رياضيات',
        customerName: 'Layla Mohammad',
        providerName: 'Mohammad Ali',
      ),
    ];
  }
}
