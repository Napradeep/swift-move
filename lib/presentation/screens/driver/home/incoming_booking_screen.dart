import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class IncomingBookingScreen extends StatefulWidget {
  final VoidCallback onAccept;
  final VoidCallback onReject;

  const IncomingBookingScreen({
    super.key,
    required this.onAccept,
    required this.onReject,
  });

  @override
  State<IncomingBookingScreen> createState() => _IncomingBookingScreenState();
}

class _IncomingBookingScreenState extends State<IncomingBookingScreen> {
  int _countdown = 30;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() => _countdown--);
      if (_countdown <= 0) {
        widget.onReject();
        return false;
      }
      return true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20)],
      ),
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                  color: AppTheme.divider,
                  borderRadius: BorderRadius.circular(2)),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.warningAmber.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.notification_important_rounded,
                        size: 14, color: AppTheme.warningAmber),
                    SizedBox(width: 4),
                    Text(
                      'New Trip Request',
                      style: TextStyle(
                          color: AppTheme.warningAmber,
                          fontWeight: FontWeight.w600,
                          fontSize: 12),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              _CountdownCircle(seconds: _countdown),
            ],
          ),
          const SizedBox(height: 14),
          // Route
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.surfaceLight,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Column(
              children: [
                _RequestRow(
                  prefix: 'A',
                  color: AppTheme.successGreen,
                  address: 'Rathna Theatre Rd, Karur',
                ),
                SizedBox(height: 6),
                _RequestRow(
                  prefix: 'B',
                  color: AppTheme.errorRed,
                  address: 'Collectorate, Karur',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Stats
          const Row(
            children: [
              _RequestStat(label: 'Distance', value: '3.2 km'),
              _RequestStat(label: 'Fare', value: '₹137'),
              _RequestStat(label: 'Vehicle', value: 'Mini Truck'),
            ],
          ),
          const SizedBox(height: 16),
          // Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: widget.onReject,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.errorRed,
                    side: const BorderSide(color: AppTheme.errorRed),
                  ),
                  child: const Text('Reject'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: widget.onAccept,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.successGreen,
                  ),
                  child: const Text('Accept Trip'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CountdownCircle extends StatelessWidget {
  final int seconds;
  const _CountdownCircle({required this.seconds});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 40,
          height: 40,
          child: CircularProgressIndicator(
            value: seconds / 30.0,
            strokeWidth: 3,
            valueColor: const AlwaysStoppedAnimation(AppTheme.primaryOrange),
            backgroundColor: AppTheme.divider,
          ),
        ),
        Text(
          '$seconds',
          style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 12,
              color: AppTheme.textPrimary),
        ),
      ],
    );
  }
}

class _RequestRow extends StatelessWidget {
  final String prefix;
  final Color color;
  final String address;
  const _RequestRow({
    required this.prefix,
    required this.color,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: Text(prefix,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 9,
                  fontWeight: FontWeight.w700)),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(address,
              style:
                  const TextStyle(fontSize: 12, color: AppTheme.textPrimary)),
        ),
      ],
    );
  }
}

class _RequestStat extends StatelessWidget {
  final String label;
  final String value;
  const _RequestStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(label,
              style: const TextStyle(fontSize: 10, color: AppTheme.textHint)),
          Text(value,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary)),
        ],
      ),
    );
  }
}
