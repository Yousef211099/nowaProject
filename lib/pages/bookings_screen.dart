import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:a/globals/auth_provider.dart';
import 'package:a/globals/booking_provider.dart';
import 'package:provider/provider.dart';
import 'package:a/models/booking_model.dart';
import 'package:a/booking_status.dart';
import 'package:a/components/booking_card.dart';

@NowaGenerated()
class BookingsScreen extends StatefulWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() {
    return _BookingsScreenState();
  }
}

@NowaGenerated()
class _BookingsScreenState extends State<BookingsScreen> {
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadBookings();
    });
  }

  Future<void> _loadBookings() async {
    final authProvider = AuthProvider.of(context);
    final bookingProvider = BookingProvider.of(context);
    if (authProvider.currentUser != null) {
      await bookingProvider.fetchBookings(
        authProvider.currentUser!.id,
        isProvider: authProvider.isProvider,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final authProvider = Provider.of<AuthProvider>(context);
    final bookingProvider = Provider.of<BookingProvider>(context);
    final List<String> tabs = ['قيد الانتظار', 'مؤكد', 'مكتمل', 'الكل'];
    return Scaffold(
      appBar: AppBar(
        title: Text(authProvider.isProvider ? 'حجوزات عملائي' : 'حجوزاتي'),
      ),
      body: Column(
        children: [
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: tabs.length,
              itemBuilder: (context, index) {
                final isSelected = _selectedTabIndex == index;
                return Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: ChoiceChip(
                    label: Text(tabs[index]),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() => _selectedTabIndex = index);
                    },
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: bookingProvider.isLoading && bookingProvider.bookings.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
                    onRefresh: _loadBookings,
                    child: _buildBookingsList(bookingProvider),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingsList(BookingProvider bookingProvider) {
    List<BookingModel> bookingsToShow;
    switch (_selectedTabIndex) {
      case 0:
        bookingsToShow = bookingProvider.getBookingsByStatus(
          BookingStatus.pending,
        );
        break;
      case 1:
        bookingsToShow = bookingProvider.getBookingsByStatus(
          BookingStatus.confirmed,
        );
        break;
      case 2:
        bookingsToShow = bookingProvider.getBookingsByStatus(
          BookingStatus.completed,
        );
        break;
      case 3:
      default:
        bookingsToShow = bookingProvider.bookings;
    }
    if (bookingsToShow.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.calendar_today_outlined,
              size: 64,
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'لا توجد حجوزات',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: bookingsToShow.length,
      itemBuilder: (context, index) {
        final booking = bookingsToShow[index];
        return BookingCard(booking: booking);
      },
    );
  }
}
