import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../maps/map_route_widget.dart';

class ActiveTripScreen extends StatefulWidget {
  const ActiveTripScreen({super.key});

  @override
  State<ActiveTripScreen> createState() => _ActiveTripScreenState();
}

class _ActiveTripScreenState extends State<ActiveTripScreen> {
  final MapController _mapController = MapController();
  // Mock data for demonstration
  final LatLng _pickup = const LatLng(10.9601, 78.0766);
  final LatLng _drop = const LatLng(10.9850, 78.0920);
  LatLng _currentPos = const LatLng(10.9601, 78.0766);

  String _tripStatus =
      'accepted'; // 'accepted', 'arrived', 'picked_up', 'in_progress'

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          MapRouteWidget(
            center: _currentPos,
            controller: _mapController,
            pickupPoint: _pickup,
            dropPoint: _drop,
            driverPoint: _currentPos,
            routePoints: [_currentPos, _drop],
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _TripStatusHeader(status: _tripStatus),
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _TripActionPanel(
              status: _tripStatus,
              onUpdate: (newStatus) {
                if (newStatus == 'completed') {
                  context.pop();
                } else {
                  setState(() => _tripStatus = newStatus);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TripStatusHeader extends StatelessWidget {
  final String status;
  const _TripStatusHeader({required this.status});

  @override
  Widget build(BuildContext context) {
    String text = 'Navigate to Pickup';
    if (status == 'arrived') text = 'At Pickup Point';
    if (status == 'picked_up' || status == 'in_progress') {
      text = 'En Route to Drop';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Row(
        children: [
          const Icon(Icons.navigation_rounded, color: AppTheme.accentBlue),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
          ),
        ],
      ),
    );
  }
}

class _TripActionPanel extends StatelessWidget {
  final String status;
  final Function(String) onUpdate;

  const _TripActionPanel({required this.status, required this.onUpdate});

  @override
  Widget build(BuildContext context) {
    String btnText = 'I Have Arrived';
    Color btnColor = AppTheme.warningAmber;
    if (status == 'arrived') {
      btnText = 'Start Trip (Picked Up)';
      btnColor = AppTheme.successGreen;
    } else if (status == 'picked_up' || status == 'in_progress') {
      btnText = 'Complete Trip';
      btnColor = AppTheme.navyBlue;
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: AppTheme.surfaceLight,
                child: Icon(Icons.person, color: AppTheme.navyBlue),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Suresh Kumar',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('Customer · 4.9⭐',
                        style: TextStyle(
                            fontSize: 12, color: AppTheme.textSecondary)),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.phone, color: AppTheme.successGreen),
              ),
            ],
          ),
          const Divider(height: 24),
          _AddressRow(
              label: 'Pickup',
              address: 'Rathna Theatre Rd, Karur',
              color: AppTheme.successGreen),
          const SizedBox(height: 12),
          _AddressRow(
              label: 'Drop',
              address: 'Collectorate, Karur',
              color: AppTheme.errorRed),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              if (status == 'accepted') {
                onUpdate('arrived');
              } else if (status == 'arrived') {
                onUpdate('picked_up');
              } else {
                onUpdate('completed');
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: btnColor),
            child: Text(btnText),
          ),
        ],
      ),
    );
  }
}

class _AddressRow extends StatelessWidget {
  final String label;
  final String address;
  final Color color;
  const _AddressRow(
      {required this.label, required this.address, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.location_on, color: color, size: 18),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style:
                      const TextStyle(fontSize: 10, color: AppTheme.textHint)),
              Text(address,
                  style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ],
    );
  }
}
