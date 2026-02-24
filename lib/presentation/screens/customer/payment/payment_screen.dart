import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_theme.dart';

class PaymentScreen extends StatefulWidget {
  final double amount;
  const PaymentScreen({super.key, required this.amount});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _selectedMethod = 'upi';
  bool _insuranceEnabled = true;
  final TextEditingController _nameController =
      TextEditingController(text: 'John Doe');
  final TextEditingController _phoneController =
      TextEditingController(text: '+91 98765 43210');
  final TextEditingController _emailController =
      TextEditingController(text: 'john@example.com');

  @override
  Widget build(BuildContext context) {
    final insurancePrice = _insuranceEnabled ? 99.0 : 0.0;
    final totalAmount = widget.amount + insurancePrice;

    return Scaffold(
      backgroundColor: AppTheme.surfaceLight,
      appBar: AppBar(
        title: Text(
          'Confirm & Pay',
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: AppTheme.textPrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Contact Details
            _SectionTitle(title: 'Contact Details'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.divider),
              ),
              child: Column(
                children: [
                  _InfoField(
                      label: 'Name',
                      controller: _nameController,
                      icon: Icons.person_outline),
                  const Divider(height: 24),
                  _InfoField(
                      label: 'Phone',
                      controller: _phoneController,
                      icon: Icons.phone_android_outlined,
                      keyboardType: TextInputType.phone),
                  const Divider(height: 24),
                  _InfoField(
                      label: 'Email',
                      controller: _emailController,
                      icon: Icons.alternate_email_outlined,
                      keyboardType: TextInputType.emailAddress),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Price Breakdown
            _SectionTitle(title: 'Price Breakdown'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.divider),
              ),
              child: Column(
                children: [
                  _BreakdownRow(
                      label: 'Base Fare',
                      value: widget.amount - (widget.amount * 0.18)),
                  const SizedBox(height: 12),
                  _BreakdownRow(
                      label: 'GST (18%)', value: widget.amount * 0.18),
                  if (_insuranceEnabled) ...[
                    const SizedBox(height: 12),
                    _BreakdownRow(
                        label: 'Insurance', value: 99.0, isHighlight: true),
                  ],
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Payable',
                        style: GoogleFonts.inter(
                            fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '₹${totalAmount.toStringAsFixed(2)}',
                        style: GoogleFonts.outfit(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryOrange),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Insurance Upsell
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFBFDBFE)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.shield_outlined, color: Color(0xFF2563EB)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Secure your move',
                          style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF1E40AF)),
                        ),
                        Text(
                          'Insurance up to ₹50,000 for just ₹99',
                          style: GoogleFonts.inter(
                              fontSize: 12, color: const Color(0xFF1E40AF)),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: _insuranceEnabled,
                    onChanged: (v) => setState(() => _insuranceEnabled = v),
                    activeColor: const Color(0xFF2563EB),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Payment Methods
            _SectionTitle(title: 'Payment Method'),
            const SizedBox(height: 12),
            _PaymentTile(
              id: 'upi',
              title: 'UPI (GPay, PhonePe)',
              icon: Icons.account_balance_rounded,
              isSelected: _selectedMethod == 'upi',
              onTap: (v) => setState(() => _selectedMethod = v),
            ),
            const SizedBox(height: 8),
            _PaymentTile(
              id: 'card',
              title: 'Debit / Credit Card',
              icon: Icons.credit_card_rounded,
              isSelected: _selectedMethod == 'card',
              onTap: (v) => setState(() => _selectedMethod = v),
            ),
            const SizedBox(height: 8),
            _PaymentTile(
              id: 'cod',
              title: 'Cash on Delivery',
              icon: Icons.payments_rounded,
              isSelected: _selectedMethod == 'cod',
              onTap: (v) => setState(() => _selectedMethod = v),
            ),
            const SizedBox(height: 32),

            ElevatedButton(
              onPressed: () => _showSuccess(),
              child: Text('Confirm Booking'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showSuccess() {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      builder: (context) => Container(
        padding: const EdgeInsets.all(32),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle,
                color: AppTheme.successGreen, size: 72),
            const SizedBox(height: 24),
            Text(
              'Booking Confirmed!',
              style:
                  GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              'Your vehicle will arrive shortly.\nOrder ID: #SM-${DateTime.now().millisecond}',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => context.go('/customer/home'),
              child: const Text('Track Order'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: GoogleFonts.outfit(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: AppTheme.textPrimary),
    );
  }
}

class _InfoField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData icon;
  final TextInputType keyboardType;

  const _InfoField({
    required this.label,
    required this.controller,
    required this.icon,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppTheme.textHint),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: GoogleFonts.inter(
                      fontSize: 11, color: AppTheme.textHint)),
              TextField(
                controller: controller,
                keyboardType: keyboardType,
                style: GoogleFonts.inter(
                    fontSize: 14, fontWeight: FontWeight.w500),
                decoration: const InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.only(top: 4, bottom: 4),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  fillColor: Colors.transparent,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  final String label;
  final double value;
  final bool isHighlight;

  const _BreakdownRow(
      {required this.label, required this.value, this.isHighlight = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: GoogleFonts.inter(
                fontSize: 13,
                color: isHighlight
                    ? AppTheme.primaryOrange
                    : AppTheme.textSecondary,
                fontWeight: isHighlight ? FontWeight.w600 : FontWeight.normal)),
        Text('₹${value.toStringAsFixed(2)}',
            style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary)),
      ],
    );
  }
}

class _PaymentTile extends StatelessWidget {
  final String id;
  final String title;
  final IconData icon;
  final bool isSelected;
  final ValueChanged<String> onTap;

  const _PaymentTile({
    required this.id,
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTap(id),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.primaryOrange.withOpacity(0.05)
              : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: isSelected ? AppTheme.primaryOrange : AppTheme.divider,
              width: isSelected ? 2 : 1),
        ),
        child: Row(
          children: [
            Icon(icon,
                color: isSelected
                    ? AppTheme.primaryOrange
                    : AppTheme.textSecondary,
                size: 22),
            const SizedBox(width: 12),
            Text(
              title,
              style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500),
            ),
            const Spacer(),
            if (isSelected)
              const Icon(Icons.check_circle,
                  color: AppTheme.primaryOrange, size: 20),
          ],
        ),
      ),
    );
  }
}
