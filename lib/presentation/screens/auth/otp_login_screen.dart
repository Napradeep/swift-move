import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../logic/blocs/auth/auth_bloc.dart';
import '../../../logic/blocs/auth/auth_event.dart';
import '../../../logic/blocs/auth/auth_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/app_utils.dart';
import '../../widgets/otp_input_widget.dart';

class OtpLoginScreen extends StatefulWidget {
  final String mode; // 'customer' or 'driver'
  const OtpLoginScreen({super.key, this.mode = 'customer'});

  @override
  State<OtpLoginScreen> createState() => _OtpLoginScreenState();
}

class _OtpLoginScreenState extends State<OtpLoginScreen> {
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  final _phoneFocus = FocusNode();
  final _otpFocus = FocusNode();

  bool _otpSent = false;
  String _sentToPhone = '';
  int _resendSeconds = 30;

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    _phoneFocus.dispose();
    _otpFocus.dispose();
    super.dispose();
  }

  void _sendOtp() {
    final phone = _phoneController.text.trim();
    if (!AppUtils.isValidPhone(phone)) {
      _showError(AppStrings.invalidPhone);
      return;
    }
    context.read<AuthBloc>().add(SendOtpEvent(phone));
  }

  void _verifyOtp() {
    final otp = _otpController.text.trim();
    if (otp.length != 6) {
      _showError(AppStrings.invalidOtp);
      return;
    }
    context.read<AuthBloc>().add(
          VerifyOtpEvent(
            phone: _sentToPhone,
            otp: otp,
            role: widget.mode,
          ),
        );
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: AppTheme.errorRed,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthOtpSent) {
          setState(() {
            _otpSent = true;
            _sentToPhone = state.phone;
          });
          _otpFocus.requestFocus();
          _startResendTimer();
        } else if (state is AuthAuthenticated) {
          final route =
              widget.mode == 'driver' ? '/driver/home' : '/customer/home';
          context.go(route);
        } else if (state is AuthError) {
          _showError(state.message);
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;
        return Scaffold(
          backgroundColor: AppTheme.surfaceLight,
          body: Stack(
            children: [
              // Top gradient hero
              Container(
                height: 250,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.navyBlueDark, AppTheme.navyBlue],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                ),
              ),
              SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      // Back button + title
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => context.go('/mode-select'),
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.arrow_back_ios_new,
                                  color: Colors.white, size: 18),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            widget.mode == 'driver'
                                ? 'Driver Login'
                                : 'Customer Login',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 60),
                      // White card
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Enter your\nphone number',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.textPrimary,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'We\'ll send a 6-digit OTP to verify',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 24),
                            // Phone field
                            TextFormField(
                              controller: _phoneController,
                              focusNode: _phoneFocus,
                              enabled: !_otpSent,
                              keyboardType: TextInputType.phone,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(10),
                              ],
                              decoration: InputDecoration(
                                prefixIcon: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text('🇮🇳',
                                          style: TextStyle(fontSize: 18)),
                                      SizedBox(width: 6),
                                      Text('+91',
                                          style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              color: AppTheme.textPrimary)),
                                    ],
                                  ),
                                ),
                                hintText: '10-digit mobile number',
                                suffixIcon: _otpSent
                                    ? const Icon(Icons.check_circle,
                                        color: AppTheme.successGreen)
                                    : null,
                              ),
                            ),
                            // OTP field
                            if (_otpSent) ...[
                              const SizedBox(height: 24),
                              OtpInputWidget(
                                isLoading: isLoading,
                                onCompleted: (otp) {
                                  _otpController.text = otp;
                                  _verifyOtp();
                                },
                              ),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${AppStrings.otpSentTo} +91 $_sentToPhone',
                                    style: const TextStyle(
                                        fontSize: 12,
                                        color: AppTheme.textSecondary),
                                  ),
                                  TextButton(
                                    onPressed:
                                        _resendSeconds == 0 ? _sendOtp : null,
                                    style: TextButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      minimumSize: Size.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                    child: Text(
                                      _resendSeconds > 0
                                          ? 'Resend (${_resendSeconds}s)'
                                          : 'Resend OTP',
                                      style: TextStyle(
                                        color: _resendSeconds > 0
                                            ? AppTheme.textHint
                                            : AppTheme.primaryOrange,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                            const SizedBox(height: 24),
                            // CTA button
                            ElevatedButton(
                              onPressed: isLoading
                                  ? null
                                  : (_otpSent ? _verifyOtp : _sendOtp),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.primaryOrange,
                                disabledBackgroundColor:
                                    AppTheme.primaryOrange.withOpacity(0.5),
                              ),
                              child: isLoading
                                  ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                          color: Colors.white, strokeWidth: 2),
                                    )
                                  : Text(
                                      _otpSent
                                          ? AppStrings.verifyOtp
                                          : AppStrings.sendOtp,
                                    ),
                            ),
                            const SizedBox(height: 16),
                            // Dev hint
                            Center(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFF3CD),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text(
                                  '🧪 Dev: Use OTP 123456',
                                  style: TextStyle(
                                      fontSize: 11, color: Color(0xFF856404)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _startResendTimer() {
    setState(() => _resendSeconds = 30);
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() {
        if (_resendSeconds > 0) _resendSeconds--;
      });
      return _resendSeconds > 0;
    });
  }
}
