import 'package:flutter/material.dart';
import '../../data/models/vehicle_model.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_utils.dart';

/// Vehicle selection card with icon, fare, and selection animation.
class VehicleCard extends StatelessWidget {
  final VehicleModel vehicle;
  final bool isSelected;
  final double? estimatedFare;
  final VoidCallback onTap;

  const VehicleCard({
    super.key,
    required this.vehicle,
    required this.isSelected,
    this.estimatedFare,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        margin: const EdgeInsets.symmetric(horizontal: 6),
        width: 140,
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryOrange : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppTheme.primaryOrange : AppTheme.divider,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppTheme.primaryOrange.withOpacity(0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  )
                ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Vehicle icon
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.white.withOpacity(0.2)
                    : AppTheme.surfaceLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                _vehicleIcon(vehicle.id),
                color: isSelected ? Colors.white : AppTheme.primaryOrange,
                size: 24,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              vehicle.name,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: isSelected ? Colors.white : AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              vehicle.capacity,
              style: TextStyle(
                fontSize: 11,
                color: isSelected
                    ? Colors.white.withOpacity(0.8)
                    : AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            if (estimatedFare != null)
              Text(
                AppUtils.formatCurrency(estimatedFare!),
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                  color: isSelected ? Colors.white : AppTheme.primaryOrange,
                ),
              ),
            if (estimatedFare == null)
              Text(
                '₹${vehicle.baseFare.toStringAsFixed(0)}+',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                  color: isSelected ? Colors.white : AppTheme.primaryOrange,
                ),
              ),
          ],
        ),
      ),
    );
  }

  IconData _vehicleIcon(String id) {
    switch (id) {
      case 'bike':
        return Icons.two_wheeler;
      case 'mini_truck':
        return Icons.local_shipping;
      case 'tempo':
        return Icons.fire_truck;
      default:
        return Icons.local_shipping;
    }
  }
}
