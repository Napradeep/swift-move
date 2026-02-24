import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Wallet'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.navyBlueDark, AppTheme.navyBlue],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  const Text(
                    'Available Balance',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '₹3,250.00',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppTheme.navyBlue,
                    ),
                    child: const Text('Withdraw to Bank'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Recent Transactions',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            _TransactionTile(
              title: 'Trip Payout - ID #SM1234',
              date: 'Today, 2:45 PM',
              amount: '₹450.00',
              isCredit: true,
            ),
            _TransactionTile(
              title: 'Withdrawal to Bank',
              date: 'Yesterday, 11:20 AM',
              amount: '-₹2,000.00',
              isCredit: false,
            ),
            _TransactionTile(
              title: 'Trip Payout - ID #SM1190',
              date: '18 Feb, 6:30 PM',
              amount: '₹320.00',
              isCredit: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  final String title;
  final String date;
  final String amount;
  final bool isCredit;

  const _TransactionTile({
    required this.title,
    required this.date,
    required this.amount,
    required this.isCredit,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: (isCredit ? AppTheme.successGreen : AppTheme.errorRed)
              .withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          isCredit ? Icons.add_rounded : Icons.call_made_rounded,
          color: isCredit ? AppTheme.successGreen : AppTheme.errorRed,
          size: 20,
        ),
      ),
      title: Text(title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
      subtitle: Text(date,
          style: const TextStyle(fontSize: 12, color: AppTheme.textHint)),
      trailing: Text(
        amount,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: isCredit ? AppTheme.successGreen : AppTheme.textPrimary,
        ),
      ),
    );
  }
}
