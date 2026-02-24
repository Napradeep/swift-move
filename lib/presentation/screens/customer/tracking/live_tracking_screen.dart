import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latlong2/latlong.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../logic/blocs/tracking/tracking_bloc.dart';
import '../../../../logic/blocs/tracking/tracking_event.dart';
import '../../../../logic/blocs/tracking/tracking_state.dart';
import '../../../../logic/blocs/booking/booking_state.dart';
import '../../../../logic/blocs/booking/booking_bloc.dart';
import '../../../../data/models/driver_model.dart';
import '../../../maps/map_route_widget.dart';
import '../../../../core/constants/app_constants.dart';

class LiveTrackingScreen extends StatefulWidget {
  final String bookingId;
  const LiveTrackingScreen({super.key, required this.bookingId});

  @override
  State<LiveTrackingScreen> createState() => _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen> {
  final _mockDriver = DriverModel(
    id: 'DRV001',
    name: 'Murugan V.',
    phone: '9876543210',
    vehicleType: 'mini_truck',
    vehicleNumber: 'TN 45 AB 1234',
    vehicleModel: 'Tata Ace',
    currentLat: AppConstants.defaultLat + 0.01,
    currentLng: AppConstants.defaultLng + 0.01,
    createdAt: DateTime.now().subtract(const Duration(days: 90)),
    rating: 4.8,
    totalTrips: 312,
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final state = context.read<BookingBloc>().state;
      if (state is BookingConfirmedState) {
        final drop = LatLng(state.booking.dropLat, state.booking.dropLng);
        context.read<TrackingBloc>().add(
              StartTrackingEvent(driverId: 'DRV001', destination: drop),
            );
      }
    });
  }

  @override
  void dispose() {
    context.read<TrackingBloc>().add(const StopTrackingEvent());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bookingState = context.watch<BookingBloc>().state;
    if (bookingState is! BookingConfirmedState) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    final booking = bookingState.booking;
    final pickupLatLng = LatLng(booking.pickupLat, booking.pickupLng);
    final dropLatLng = LatLng(booking.dropLat, booking.dropLng);

    return BlocBuilder<TrackingBloc, TrackingState>(
      builder: (context, trackingState) {
        final driverPos = trackingState is TrackingActive
            ? trackingState.driverLocation
            : LatLng(_mockDriver.currentLat, _mockDriver.currentLng);

        return Scaffold(
          body: Stack(
            children: [
              // Map
              MapRouteWidget(
                center: driverPos,
                pickupPoint: pickupLatLng,
                dropPoint: dropLatLng,
                driverPoint: driverPos,
                routePoints: [driverPos, dropLatLng],
              ),

              // Top Overlay
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      _CircleButton(
                        icon: Icons.arrow_back_ios_new,
                        onTap: () => context.pop(),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 10)
                            ],
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.timer_outlined,
                                  size: 18, color: AppTheme.primaryOrange),
                              const SizedBox(width: 8),
                              Text(
                                'Arriving in 8 mins',
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.bold, fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Draggable Bottom Sheet
              DraggableScrollableSheet(
                initialChildSize: 0.35,
                minChildSize: 0.35,
                maxChildSize: 0.8,
                builder: (context, scrollController) {
                  return Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(32)),
                      boxShadow: [
                        BoxShadow(color: Colors.black12, blurRadius: 20)
                      ],
                    ),
                    child: SingleChildScrollView(
                      controller: scrollController,
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Container(
                                width: 40,
                                height: 4,
                                decoration: BoxDecoration(
                                    color: AppTheme.divider,
                                    borderRadius: BorderRadius.circular(2))),
                          ),
                          const SizedBox(height: 24),

                          // Driver Card
                          Row(
                            children: [
                              Container(
                                width: 56,
                                height: 56,
                                decoration: BoxDecoration(
                                  color: AppTheme.surfaceLight,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.person,
                                    color: AppTheme.textHint, size: 32),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(_mockDriver.name,
                                        style: GoogleFonts.outfit(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold)),
                                    Text(_mockDriver.vehicleNumber,
                                        style: GoogleFonts.inter(
                                            fontSize: 13,
                                            color: AppTheme.textSecondary)),
                                  ],
                                ),
                              ),
                              _CircleButton(
                                icon: Icons.call,
                                color: AppTheme.successGreen,
                                onTap: () {},
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          const Divider(),
                          const SizedBox(height: 24),

                          // Status Timeline
                          Text('Order Status',
                              style: GoogleFonts.outfit(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 20),
                          _StatusStep(
                            title: 'Booking Confirmed',
                            time: '14:05',
                            isCompleted: true,
                            isLast: false,
                          ),
                          _StatusStep(
                            title: 'Driver Assigned',
                            time: '14:10',
                            isCompleted: true,
                            isLast: false,
                          ),
                          _StatusStep(
                            title: 'On the way to Pickup',
                            time: 'ETA 14:25',
                            isActive: true,
                            isLast: false,
                          ),
                          _StatusStep(
                            title: 'Order Delivered',
                            time: '--:--',
                            isCompleted: false,
                            isLast: true,
                          ),

                          const SizedBox(height: 24),
                          const Divider(),
                          const SizedBox(height: 24),

                          // Order Summary
                          Text('Order Details',
                              style: GoogleFonts.outfit(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 16),
                          _OrderInfoRow(label: 'Vehicle', value: 'Mini Truck'),
                          _OrderInfoRow(label: 'Payment', value: 'Google Pay'),
                          _OrderInfoRow(
                              label: 'Total Fare',
                              value: '₹450.00',
                              isOrange: true),

                          const SizedBox(height: 32),
                          OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppTheme.errorRed,
                              side: const BorderSide(color: AppTheme.errorRed),
                              minimumSize: const Size(double.infinity, 54),
                            ),
                            child: const Text('Cancel Order'),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;
  const _CircleButton({required this.icon, required this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: color?.withOpacity(0.1) ?? Colors.white,
          shape: BoxShape.circle,
          boxShadow: color == null
              ? [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8)]
              : null,
          border:
              color != null ? Border.all(color: color!.withOpacity(0.2)) : null,
        ),
        child: Icon(icon, size: 20, color: color ?? AppTheme.textPrimary),
      ),
    );
  }
}

class _StatusStep extends StatelessWidget {
  final String title;
  final String time;
  final bool isCompleted;
  final bool isActive;
  final bool isLast;

  const _StatusStep({
    required this.title,
    required this.time,
    this.isCompleted = false,
    this.isActive = false,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                color: isCompleted
                    ? AppTheme.successGreen
                    : (isActive ? AppTheme.primaryOrange : Colors.white),
                shape: BoxShape.circle,
                border: Border.all(
                    color:
                        isCompleted ? AppTheme.successGreen : AppTheme.divider,
                    width: 2),
              ),
            ),
            if (!isLast)
              Container(
                  width: 2,
                  height: 40,
                  color:
                      isCompleted ? AppTheme.successGreen : AppTheme.divider),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: (isActive || isCompleted)
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: (isActive || isCompleted)
                          ? AppTheme.textPrimary
                          : AppTheme.textSecondary)),
              Text(time,
                  style: GoogleFonts.inter(
                      fontSize: 12, color: AppTheme.textHint)),
            ],
          ),
        ),
      ],
    );
  }
}

class _OrderInfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isOrange;
  const _OrderInfoRow(
      {required this.label, required this.value, this.isOrange = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: GoogleFonts.inter(
                  fontSize: 14, color: AppTheme.textSecondary)),
          Text(value,
              style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isOrange
                      ? AppTheme.primaryOrange
                      : AppTheme.textPrimary)),
        ],
      ),
    );
  }
}
