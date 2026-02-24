import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../logic/blocs/driver/driver_bloc.dart';
import '../../../../logic/blocs/driver/driver_event.dart';
import '../../../../logic/blocs/driver/driver_state.dart';
import '../../../maps/map_route_widget.dart';
import 'incoming_booking_screen.dart';

class DriverHomeScreen extends StatefulWidget {
  const DriverHomeScreen({super.key});

  @override
  State<DriverHomeScreen> createState() => _DriverHomeScreenState();
}

class _DriverHomeScreenState extends State<DriverHomeScreen> {
  final MapController _mapController = MapController();
  LatLng _currentPos =
      const LatLng(AppConstants.defaultLat, AppConstants.defaultLng);
  bool _showIncomingRequest = true; // Mock incoming request

  @override
  void initState() {
    super.initState();
    context.read<DriverBloc>().add(const LoadDriverProfileEvent('DRV001'));
    _trackLocation();
  }

  Future<void> _trackLocation() async {
    try {
      final permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
      Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 10,
        ),
      ).listen((pos) {
        if (!mounted) return;
        setState(() {
          _currentPos = LatLng(pos.latitude, pos.longitude);
        });
        context.read<DriverBloc>().add(
              UpdateDriverLocationEvent(lat: pos.latitude, lng: pos.longitude),
            );
        _mapController.move(_currentPos, AppConstants.defaultZoom);
      });
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DriverBloc, DriverState>(
      builder: (context, state) {
        final driver = state is DriverProfileLoaded ? state.driver : null;
        final isOnline = driver?.isOnline ?? false;

        return Scaffold(
          body: Stack(
            children: [
              // Map
              MapRouteWidget(
                center: _currentPos,
                controller: _mapController,
                pickupPoint: _currentPos,
              ),
              // Top bar
              SafeArea(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Column(
                    children: [
                      _DriverTopBar(
                        driverName: driver?.name ?? 'Driver',
                        isOnline: isOnline,
                        onToggle: () => context
                            .read<DriverBloc>()
                            .add(const ToggleAvailabilityEvent()),
                        onEarnings: () => context.push('/driver/earnings'),
                      ),
                    ],
                  ),
                ),
              ),
              // Incoming request sheet
              if (_showIncomingRequest)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: IncomingBookingScreen(
                    onAccept: () {
                      setState(() => _showIncomingRequest = false);
                      context.push('/driver/trip/active');
                    },
                    onReject: () =>
                        setState(() => _showIncomingRequest = false),
                  ),
                )
              else
                // Bottom status bar
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 32,
                  child: _StatusBar(isOnline: isOnline),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _DriverTopBar extends StatelessWidget {
  final String driverName;
  final bool isOnline;
  final VoidCallback onToggle;
  final VoidCallback onEarnings;

  const _DriverTopBar({
    required this.driverName,
    required this.isOnline,
    required this.onToggle,
    required this.onEarnings,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 12)
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppTheme.navyBlue,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  driverName,
                  style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: AppTheme.textPrimary),
                ),
                Text(
                  isOnline ? 'Online · Accepting trips' : 'Offline',
                  style: TextStyle(
                    fontSize: 11,
                    color: isOnline ? AppTheme.successGreen : AppTheme.textHint,
                  ),
                ),
              ],
            ),
          ),
          // Availability toggle
          GestureDetector(
            onTap: onToggle,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 56,
              height: 28,
              decoration: BoxDecoration(
                color: isOnline ? AppTheme.successGreen : AppTheme.divider,
                borderRadius: BorderRadius.circular(14),
              ),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 300),
                alignment:
                    isOnline ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: 22,
                  height: 22,
                  decoration: const BoxDecoration(
                      color: Colors.white, shape: BoxShape.circle),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          // Earnings button
          GestureDetector(
            onTap: onEarnings,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.primaryOrange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.account_balance_wallet_rounded,
                  size: 18, color: AppTheme.primaryOrange),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusBar extends StatelessWidget {
  final bool isOnline;
  const _StatusBar({required this.isOnline});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: isOnline ? AppTheme.successGreen : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 12)
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isOnline ? Icons.wifi : Icons.wifi_off,
            color: isOnline ? Colors.white : AppTheme.textHint,
            size: 18,
          ),
          const SizedBox(width: 8),
          Text(
            isOnline
                ? 'Online • Waiting for trip requests...'
                : 'You are offline. Toggle to go online.',
            style: TextStyle(
              color: isOnline ? Colors.white : AppTheme.textSecondary,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
