import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class RatingsScreen extends StatefulWidget {
  final String bookingId;
  const RatingsScreen({super.key, required this.bookingId});

  @override
  State<RatingsScreen> createState() => _RatingsScreenState();
}

class _RatingsScreenState extends State<RatingsScreen> {
  int _rating = 0;
  final _commentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rate Your Trip'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Hero(
              tag: 'driver_avatar',
              child: CircleAvatar(
                radius: 50,
                backgroundColor: AppTheme.surfaceLight,
                child: Icon(Icons.person, size: 60, color: AppTheme.navyBlue),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'How was your ride with',
              style: TextStyle(color: AppTheme.textSecondary),
            ),
            const Text(
              'Murugan V.',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                5,
                (index) => IconButton(
                  onPressed: () => setState(() => _rating = index + 1),
                  icon: Icon(
                    index < _rating
                        ? Icons.star_rounded
                        : Icons.star_outline_rounded,
                    color: index < _rating
                        ? AppTheme.warningAmber
                        : AppTheme.divider,
                    size: 48,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            TextField(
              controller: _commentController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Add a comment (optional)',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: _rating == 0
                  ? null
                  : () {
                      _showThanks();
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryOrange,
              ),
              child: const Text('Submit Feedback'),
            ),
          ],
        ),
      ),
    );
  }

  void _showThanks() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Thank you for your feedback!'),
        backgroundColor: AppTheme.successGreen,
        behavior: SnackBarBehavior.floating,
      ),
    );
    context.go('/customer/home');
  }
}
