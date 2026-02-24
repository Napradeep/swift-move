import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/app_utils.dart';
import '../../../../data/models/booking_model.dart';
import '../../../../logic/blocs/booking/booking_bloc.dart';
import '../../../../logic/blocs/booking/booking_event.dart';
import '../../../../logic/blocs/booking/booking_state.dart';
import '../../../../logic/blocs/auth/auth_bloc.dart';
import '../../../../logic/blocs/auth/auth_state.dart';

class BookingHistoryScreen extends StatefulWidget {
  const BookingHistoryScreen({super.key});

  @override
  State<BookingHistoryScreen> createState() => _BookingHistoryScreenState();
}

class _BookingHistoryScreenState extends State<BookingHistoryScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authState = context.read<AuthBloc>().state;
      if (authState is AuthAuthenticated) {
        context.read<BookingBloc>().add(
              LoadBookingHistoryEvent(authState.user.id),
            );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceLight,
      appBar: AppBar(
        title: const Text(AppStrings.bookingHistory),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocBuilder<BookingBloc, BookingState>(
        builder: (context, state) {
          if (state is BookingLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is BookingHistoryLoaded) {
            if (state.bookings.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.local_shipping_outlined,
                        size: 64, color: AppTheme.textHint),
                    const SizedBox(height: 16),
                    const Text(AppStrings.noBookings,
                        style: TextStyle(
                            color: AppTheme.textSecondary, fontSize: 16)),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () => context.go('/customer/home'),
                      child: const Text('Book Your First Trip'),
                    ),
                  ],
                ),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.bookings.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) => _BookingTile(booking: state.bookings[i]),
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}

class _BookingTile extends StatelessWidget {
  final BookingModel booking;
  const _BookingTile({required this.booking});

  @override
  Widget build(BuildContext context) {
    final statusColor = _statusColor(booking.status);
    final vehicleIcon = _vehicleIcon(booking.vehicleType);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppTheme.primaryOrange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child:
                    Icon(vehicleIcon, color: AppTheme.primaryOrange, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking.id,
                      style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: AppTheme.textPrimary),
                    ),
                    Text(
                      AppUtils.formatDate(booking.createdAt),
                      style: const TextStyle(
                          fontSize: 11, color: AppTheme.textSecondary),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  AppUtils.bookingStatusLabel(booking.status),
                  style: TextStyle(
                      color: statusColor,
                      fontSize: 10,
                      fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),
          // Route
          _RouteRow(
            prefix: 'A',
            color: AppTheme.successGreen,
            address: booking.pickupAddress,
          ),
          const SizedBox(height: 6),
          _RouteRow(
            prefix: 'B',
            color: AppTheme.errorRed,
            address: booking.dropAddress,
          ),
          const SizedBox(height: 12),
          // Bottom stats
          Row(
            children: [
              _Stat(
                  label: 'Fare',
                  value: AppUtils.formatCurrency(booking.totalFare)),
              _Stat(
                  label: 'Distance',
                  value: AppUtils.formatDistance(booking.distanceKm)),
              _Stat(
                  label: 'Payment',
                  value: booking.paymentMethod == 'cash' ? 'Cash' : 'Online'),
              if (booking.rating != null)
                _Stat(
                    label: 'Rating',
                    value: '⭐ ${booking.rating!.toStringAsFixed(1)}'),
            ],
          ),
        ],
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'completed':
        return AppTheme.successGreen;
      case 'cancelled':
        return AppTheme.errorRed;
      case 'in_progress':
        return AppTheme.accentBlue;
      default:
        return AppTheme.warningAmber;
    }
  }

  IconData _vehicleIcon(String type) {
    switch (type) {
      case 'bike':
        return Icons.two_wheeler;
      case 'mini_truck':
        return Icons.local_shipping;
      default:
        return Icons.fire_truck;
    }
  }
}

class _RouteRow extends StatelessWidget {
  final String prefix;
  final Color color;
  final String address;
  const _RouteRow(
      {required this.prefix, required this.color, required this.address});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: Text(
            prefix,
            style: const TextStyle(
                color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            address,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, color: AppTheme.textPrimary),
          ),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;
  const _Stat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(fontSize: 9, color: AppTheme.textHint)),
          Text(value,
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary)),
        ],
      ),
    );
  }
}
