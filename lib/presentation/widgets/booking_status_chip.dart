import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class BookingStatusChip extends StatelessWidget {
  final String status;

  const BookingStatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    String text;

    switch (status.toLowerCase()) {
      case 'accepted':
        color = AppTheme.accentBlue;
        text = 'Accepted';
        break;
      case 'arrived':
        color = AppTheme.warningAmber;
        text = 'Arrived';
        break;
      case 'picked_up':
      case 'in_progress':
        color = AppTheme.primaryOrange;
        text = 'In Transit';
        break;
      case 'completed':
        color = AppTheme.successGreen;
        text = 'Completed';
        break;
      case 'cancelled':
        color = AppTheme.errorRed;
        text = 'Cancelled';
        break;
      default:
        color = AppTheme.textHint;
        text = status;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.2), width: 1),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
