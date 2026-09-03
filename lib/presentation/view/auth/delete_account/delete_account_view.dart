import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/styles/app_styles.dart';
import 'package:elios_app/core/styles/theme/app_color.dart';
import 'package:elios_app/core/utils/validation_util.dart';
import 'package:elios_app/data/repositories/auth_repository/auth_repository.dart';
import 'package:elios_app/initializer.dart';
import 'package:flutter/material.dart';

class DeleteAccountView extends StatefulWidget {
  const DeleteAccountView({super.key});

  @override
  State<DeleteAccountView> createState() => _DeleteAccountViewState();
}

class _DeleteAccountViewState extends State<DeleteAccountView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _authRepository = sl<AuthRepository>();
  bool _isLoading = false;
  bool _isPasswordVisible = false;
  bool _isAccepted = false;
  String? _statusMessage;
  bool _statusIsSuccess = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _deleteAccount() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_isAccepted) {
      _showMessage('Please accept the confirmation to proceed.', false);
      return;
    }

    setState(() => _isLoading = true);
    final response = await _authRepository.loginAndDeleteAccount(
      email: _emailController.text,
      password: _passwordController.text,
    );
    if (!mounted) return;

    response.fold(
      (error) {
        _clearFormAndSession();
        _showMessage(error, false);
      },
      (_) {
        _clearFormAndSession();
        _showMessage('Account deleted successfully.', true);
      },
    );
  }

  void _showMessage(String message, bool success) {
    setState(() {
      _isLoading = false;
      _statusMessage = message;
      _statusIsSuccess = success;
    });
  }

  void _clearFormAndSession() {
    _emailController.clear();
    _passwordController.clear();
    localStorage.clear();
    setState(() {
      _isAccepted = false;
      _isPasswordVisible = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 550),
            child: Card(
              elevation: 4,
              color: AppColors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 36),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Image.asset(AppImages.logo, height: 76),
                      if (_statusMessage != null) ...[
                        const SizedBox(height: 20),
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: (_statusIsSuccess
                                    ? AppColors.greenText
                                    : AppColors.errors)
                                .withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: (_statusIsSuccess
                                      ? AppColors.greenText
                                      : AppColors.errors)
                                  .withValues(alpha: 0.25),
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                _statusIsSuccess
                                    ? Icons.check_circle_outline
                                    : Icons.error_outline,
                                color: _statusIsSuccess
                                    ? AppColors.greenText
                                    : AppColors.errors,
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  _statusMessage!,
                                  style: AppStyles.body(
                                    fontSize: 13,
                                    color: _statusIsSuccess
                                        ? AppColors.greenText
                                        : AppColors.errors,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 28),
                      Text('Delete Account',
                          textAlign: TextAlign.center,
                          style: AppStyles.heading2(
                              fontSize: 24, color: AppColors.themeTextDark2)),
                      const SizedBox(height: 12),
                      Text(
                        'This action cannot be undone. All your data will be permanently removed. Please proceed with caution.',
                        textAlign: TextAlign.center,
                        style: AppStyles.body(fontSize: 14),
                      ),
                      const SizedBox(height: 28),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.red,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.redText.withValues(alpha: 0.12)),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.warning_amber_rounded,
                                color: AppColors.redText, size: 20),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Deleting your account will permanently remove all your data and it cannot be recovered.',
                                style: AppStyles.body(
                                    fontSize: 13,
                                    color: AppColors.redText,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: _decoration('Enter Email Address', Icons.email_outlined),
                        validator: (value) => Validators.isValidEmail(value ?? '')
                            ? null
                            : 'Enter a valid email address',
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: !_isPasswordVisible,
                        decoration: _decoration('Enter Password', Icons.lock_outline).copyWith(
                          suffixIcon: IconButton(
                            onPressed: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
                            icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off),
                          ),
                        ),
                        validator: (value) => Validators.isValidEmptyPassword(value ?? '')
                            ? null
                            : 'Password is required',
                      ),
                      const SizedBox(height: 22),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Checkbox(
                            value: _isAccepted,
                            activeColor: AppColors.primary,
                            onChanged: (value) => setState(() => _isAccepted = value ?? false),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: Text(
                                'I understand that deleting my account is permanent and all my data will be lost forever.',
                                style: AppStyles.body(fontSize: 12),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        height: 54,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _deleteAccount,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          child: _isLoading
                              ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                              : const Text('Delete Account', style: TextStyle(fontWeight: FontWeight.w600)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _decoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: AppColors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.borderColor),
      ),
    );
  }
}