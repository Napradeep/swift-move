import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/app_utils.dart';

class InvoiceScreen extends StatelessWidget {
  final Map<String, dynamic> tripDetails; // Mock trip data

  const InvoiceScreen({super.key, required this.tripDetails});

  @override
  Widget build(BuildContext context) {
    final fare = tripDetails['fare'] ?? 0.0;
    final tax = fare * 0.18;
    final total = fare + tax;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Trip Invoice'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Icon(Icons.receipt_long_rounded,
                size: 64, color: AppTheme.navyBlue),
            const SizedBox(height: 16),
            const Text(
              'Thanks for riding with us!',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            _InvoiceCard(
              children: [
                _InvoiceRow(
                    label: 'Booking ID', value: tripDetails['id'] ?? '#SM1234'),
                const Divider(height: 32),
                _InvoiceRow(
                    label: 'Trip Fare', value: AppUtils.formatCurrency(fare)),
                _InvoiceRow(
                    label: 'GST (18%)', value: AppUtils.formatCurrency(tax)),
                const Divider(height: 32),
                _InvoiceRow(
                  label: 'Total Amount',
                  value: AppUtils.formatCurrency(total),
                  isTotal: true,
                ),
              ],
            ),
            const SizedBox(height: 32),
            _InvoiceCard(
              children: [
                _TripDetail(
                  icon: Icons.location_on,
                  label: 'Pickup',
                  value: tripDetails['pickup'] ?? 'Rathna Theatre Rd, Karur',
                  color: AppTheme.successGreen,
                ),
                const SizedBox(height: 16),
                _TripDetail(
                  icon: Icons.location_on,
                  label: 'Drop',
                  value: tripDetails['drop'] ?? 'Collectorate, Karur',
                  color: AppTheme.errorRed,
                ),
              ],
            ),
            const SizedBox(height: 48),
            ElevatedButton.icon(
              onPressed: () {
                // Mock download
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Downloading invoice...')),
                );
              },
              icon: const Icon(Icons.download_rounded),
              label: const Text('Download Invoice PDF'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.navyBlue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InvoiceCard extends StatelessWidget {
  final List<Widget> children;
  const _InvoiceCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.divider),
      ),
      child: Column(children: children),
    );
  }
}

class _InvoiceRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isTotal;

  const _InvoiceRow({
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  color: AppTheme.textSecondary, fontSize: isTotal ? 16 : 14)),
          Text(
            value,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.w800 : FontWeight.bold,
              fontSize: isTotal ? 20 : 14,
              color: isTotal ? AppTheme.navyBlue : AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _TripDetail extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _TripDetail({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style:
                      const TextStyle(fontSize: 10, color: AppTheme.textHint)),
              Text(value,
                  style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ],
    );
  }
}
