import 'package:flutter/material.dart';
import 'package:a/models/booking_model.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:a/globals/auth_provider.dart';
import 'package:provider/provider.dart';
import 'package:a/booking_status_extension.dart';
import 'package:a/booking_status.dart';
import 'package:a/globals/booking_provider.dart';

@NowaGenerated()
class BookingDetailsScreen extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const BookingDetailsScreen({super.key, required this.booking});

  final BookingModel booking;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final authProvider = Provider.of<AuthProvider>(context);
    final isProvider = authProvider.currentUser?.id == booking.providerId;
    return Scaffold(
      appBar: AppBar(title: const Text('تفاصيل الحجز')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: _getStatusColor(
                booking.status,
                colorScheme,
              ).withValues(alpha: 0.1),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Icon(
                      _getStatusIcon(booking.status),
                      size: 48,
                      color: _getStatusColor(booking.status, colorScheme),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      booking.status.nameAr,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: _getStatusColor(booking.status, colorScheme),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      booking.status.nameEn,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: _getStatusColor(
                          booking.status,
                          colorScheme,
                        ).withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const _SectionTitle(title: 'الخدمة'),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking.serviceNameAr ?? 'خدمة',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (booking.serviceName != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        booking.serviceName!,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurface.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const _SectionTitle(title: 'التاريخ والوقت'),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_rounded,
                          color: colorScheme.primary,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          '${booking.bookingDate.day}/${booking.bookingDate.month}/${booking.bookingDate.year}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time_rounded,
                          color: colorScheme.primary,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          booking.bookingTime,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.timer_outlined, color: colorScheme.primary),
                        const SizedBox(width: 12),
                        Text(
                          '${booking.durationHours} ساعة',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            _SectionTitle(title: isProvider ? 'العميل' : 'مزود الخدمة'),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      child: Text(
                        (isProvider
                                ? (booking.customerName ?? 'C')
                                : (booking.providerName ?? 'P'))[0]
                            .toUpperCase(),
                        style: const TextStyle(fontSize: 24),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isProvider
                                ? (booking.customerName ?? 'عميل')
                                : (booking.providerName ?? 'مزود خدمة'),
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          if (booking.customerPhone != null) ...[
                            const SizedBox(height: 4),
                            Text(
                              booking.customerPhone!,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: colorScheme.onSurface.withValues(
                                      alpha: 0.6,
                                    ),
                                  ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.message_outlined,
                        color: colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            if (booking.customerAddress != null) ...[
              const _SectionTitle(title: 'العنوان'),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          booking.customerAddress!,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
            if (booking.customerNote != null) ...[
              const _SectionTitle(title: 'ملاحظات العميل'),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    booking.customerNote!,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
            const _SectionTitle(title: 'التكلفة'),
            const SizedBox(height: 12),
            Card(
              color: colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'المبلغ الإجمالي',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onPrimaryContainer,
                      ),
                    ),
                    Text(
                      '${booking.totalAmount.toStringAsFixed(2)} د.أ',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onPrimaryContainer,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            if (isProvider) ..._buildProviderActions(context, colorScheme),
            if (!isProvider) ..._buildCustomerActions(context, colorScheme),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildProviderActions(
    BuildContext context,
    ColorScheme colorScheme,
  ) {
    if (booking.status == BookingStatus.pending) {
      return [
        FilledButton.icon(
          onPressed: () =>
              _updateBookingStatus(context, BookingStatus.confirmed),
          icon: const Icon(Icons.check_circle_outline),
          label: const Text('تأكيد الحجز'),
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () =>
              _updateBookingStatus(context, BookingStatus.cancelled),
          icon: const Icon(Icons.cancel_outlined),
          label: const Text('رفض الحجز'),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            foregroundColor: Colors.red,
          ),
        ),
      ];
    } else {
      if (booking.status == BookingStatus.confirmed) {
        return [
          FilledButton.icon(
            onPressed: () =>
                _updateBookingStatus(context, BookingStatus.inProgress),
            icon: const Icon(Icons.play_circle_outline),
            label: const Text('بدء العمل'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ];
      } else {
        if (booking.status == BookingStatus.inProgress) {
          return [
            FilledButton.icon(
              onPressed: () =>
                  _updateBookingStatus(context, BookingStatus.completed),
              icon: const Icon(Icons.check_circle),
              label: const Text('إكمال العمل'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.green,
              ),
            ),
          ];
        }
      }
    }
    return [];
  }

  List<Widget> _buildCustomerActions(
    BuildContext context,
    ColorScheme colorScheme,
  ) {
    if (booking.status == BookingStatus.pending ||
        booking.status == BookingStatus.confirmed) {
      return [
        OutlinedButton.icon(
          onPressed: () =>
              _updateBookingStatus(context, BookingStatus.cancelled),
          icon: const Icon(Icons.cancel_outlined),
          label: const Text('إلغاء الحجز'),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            foregroundColor: Colors.red,
          ),
        ),
      ];
    }
    return [];
  }

  Future<void> _updateBookingStatus(
    BuildContext context,
    BookingStatus newStatus,
  ) async {
    final bookingProvider = BookingProvider.of(context);
    final success = await bookingProvider.updateBookingStatus(
      bookingId: booking.id,
      status: newStatus,
    );
    if (!context.mounted) {
      return;
    }
    if (success) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم تحديث حالة الحجز'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(bookingProvider.errorMessage ?? 'فشل تحديث الحجز'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  Color _getStatusColor(BookingStatus status, ColorScheme colorScheme) {
    switch (status) {
      case BookingStatus.pending:
        return Colors.orange;
      case BookingStatus.confirmed:
        return Colors.blue;
      case BookingStatus.inProgress:
        return Colors.purple;
      case BookingStatus.completed:
        return Colors.green;
      case BookingStatus.cancelled:
        return Colors.red;
      case BookingStatus.disputed:
        return Colors.deepOrange;
    }
  }

  IconData _getStatusIcon(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending:
        return Icons.schedule_rounded;
      case BookingStatus.confirmed:
        return Icons.check_circle_outline;
      case BookingStatus.inProgress:
        return Icons.play_circle_outline;
      case BookingStatus.completed:
        return Icons.check_circle;
      case BookingStatus.cancelled:
        return Icons.cancel;
      case BookingStatus.disputed:
        return Icons.report_problem_outlined;
    }
  }
}

@NowaGenerated()
class _SectionTitle extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(
        context,
      ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
    );
  }
}
