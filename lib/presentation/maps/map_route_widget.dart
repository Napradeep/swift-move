import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';

/// Reusable flutter_map widget with optional route polyline and markers.
class MapRouteWidget extends StatefulWidget {
  final LatLng center;
  final double zoom;
  final LatLng? pickupPoint;
  final LatLng? dropPoint;
  final LatLng? driverPoint;
  final List<LatLng> routePoints;
  final MapController? controller;
  final Function(LatLng)? onTap;
  final bool showUserLocation;

  const MapRouteWidget({
    super.key,
    required this.center,
    this.zoom = AppConstants.defaultZoom,
    this.pickupPoint,
    this.dropPoint,
    this.driverPoint,
    this.routePoints = const [],
    this.controller,
    this.onTap,
    this.showUserLocation = true,
  });

  @override
  State<MapRouteWidget> createState() => _MapRouteWidgetState();
}

class _MapRouteWidgetState extends State<MapRouteWidget> {
  late final MapController _mapController;

  @override
  void initState() {
    super.initState();
    _mapController = widget.controller ?? MapController();
  }

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialCenter: widget.center,
        initialZoom: widget.zoom,
        minZoom: 5,
        maxZoom: 18,
        onTap:
            widget.onTap != null ? (_, latLng) => widget.onTap!(latLng) : null,
      ),
      children: [
        // OSM Tile Layer
        TileLayer(
          urlTemplate: AppConstants.osmTileUrl,
          userAgentPackageName: AppConstants.osmUserAgent,
          maxZoom: 19,
        ),
        // Route polyline
        if (widget.routePoints.isNotEmpty)
          PolylineLayer(
            polylines: [
              Polyline(
                points: widget.routePoints,
                strokeWidth: 4.0,
                color: AppTheme.primaryOrange,
              ),
            ],
          ),
        // Markers
        MarkerLayer(
          markers: [
            if (widget.pickupPoint != null)
              _buildMarker(
                widget.pickupPoint!,
                Icons.location_on,
                AppTheme.successGreen,
                'Pickup',
              ),
            if (widget.dropPoint != null)
              _buildMarker(
                widget.dropPoint!,
                Icons.flag_rounded,
                AppTheme.errorRed,
                'Drop',
              ),
            if (widget.driverPoint != null)
              _buildDriverMarker(widget.driverPoint!),
          ],
        ),
      ],
    );
  }

  Marker _buildMarker(LatLng point, IconData icon, Color color, String label) {
    return Marker(
      point: point,
      width: 48,
      height: 64,
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: color.withOpacity(0.35), blurRadius: 8),
              ],
            ),
            padding: const EdgeInsets.all(8),
            child: Icon(icon, color: Colors.white, size: 18),
          ),
          Container(
            width: 2,
            height: 14,
            color: color,
          ),
        ],
      ),
    );
  }

  Marker _buildDriverMarker(LatLng point) {
    return Marker(
      point: point,
      width: 50,
      height: 50,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.navyBlue,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2),
          boxShadow: [
            BoxShadow(
                color: AppTheme.navyBlue.withOpacity(0.4), blurRadius: 10),
          ],
        ),
        child: const Icon(Icons.local_shipping, color: Colors.white, size: 22),
      ),
    );
  }
}
