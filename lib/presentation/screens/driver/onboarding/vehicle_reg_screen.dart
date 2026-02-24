import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class VehicleRegScreen extends StatefulWidget {
  const VehicleRegScreen({super.key});

  @override
  State<VehicleRegScreen> createState() => _VehicleRegScreenState();
}

class _VehicleRegScreenState extends State<VehicleRegScreen> {
  String _selectedType = 'mini_truck';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vehicle Details'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tell us about your vehicle',
              style: TextStyle(fontSize: 16, color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 32),
            DropdownButtonFormField<String>(
              value: _selectedType,
              decoration: const InputDecoration(labelText: 'Vehicle Type'),
              items: const [
                DropdownMenuItem(
                    value: 'mini_truck', child: Text('Mini Truck (Tata Ace)')),
                DropdownMenuItem(
                    value: 'pickup', child: Text('Pickup (Mahindra Bolero)')),
                DropdownMenuItem(value: 'truck', child: Text('Large Truck')),
              ],
              onChanged: (val) => setState(() => _selectedType = val!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Vehicle Model',
                hintText: 'e.g. Tata Ace Gold 2023',
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Vehicle Number',
                hintText: 'e.g. TN 45 AB 1234',
              ),
              textCapitalization: TextCapitalization.characters,
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Payload Capacity (kg)',
                hintText: 'e.g. 750',
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: () => _showSuccess(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryOrange,
              ),
              child: const Text('Complete Registration'),
            ),
          ],
        ),
      ),
    );
  }

  void _showSuccess() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            const Icon(Icons.verified_rounded,
                color: AppTheme.successGreen, size: 64),
            const SizedBox(height: 24),
            const Text(
              'Application Submitted!',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Our team will verify your documents within 24-48 hours.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go('/mode-select'),
              child: const Text('Back to Home'),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
