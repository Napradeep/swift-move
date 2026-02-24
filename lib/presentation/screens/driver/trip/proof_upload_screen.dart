import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class ProofUploadScreen extends StatefulWidget {
  final String bookingId;
  const ProofUploadScreen({super.key, required this.bookingId});

  @override
  State<ProofUploadScreen> createState() => _ProofUploadScreenState();
}

class _ProofUploadScreenState extends State<ProofUploadScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Complete Trip'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Icon(Icons.verified_user_rounded,
                size: 60, color: AppTheme.navyBlue),
            const SizedBox(height: 24),
            const Text(
              'Upload Delivery Proof',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Please take a photo of the items at the drop location',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 40),
            InkWell(
              onTap: () {},
              child: Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  color: AppTheme.surfaceLight,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: AppTheme.divider,
                      style:
                          BorderStyle.none), // Fixed: logic for dashed border
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.add_a_photo_outlined,
                        size: 48, color: AppTheme.textHint),
                    const SizedBox(height: 12),
                    const Text('Tap to capture photo',
                        style: TextStyle(color: AppTheme.textHint)),
                  ],
                ),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Trip Completed Successfully!')),
                );
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.successGreen),
              child: const Text('Submit & Finish'),
            ),
          ],
        ),
      ),
    );
  }
}
