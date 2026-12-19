import 'package:flutter/material.dart';
import 'package:booking_system/core/localization/app_language_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../providers/auth_provider.dart';
import '../widgets/auth_header.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmPasswordCtrl = TextEditingController();

  final _nameFocus = FocusNode();
  final _phoneFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmFocus = FocusNode();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmPasswordCtrl.dispose();
    _nameFocus.dispose();
    _phoneFocus.dispose();
    _passwordFocus.dispose();
    _confirmFocus.dispose();
    super.dispose();
  }

  Future<void> _onRegister() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    await auth.register(
      name: _nameCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      password: _passwordCtrl.text,
    );
    if (!mounted) return;
    if (auth.isAuthenticated) {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<AppLanguageProvider>();
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spaceLg,
                vertical: AppConstants.spaceSm,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - (AppConstants.spaceSm * 2),
                ),
                child: IntrinsicHeight(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Header (no logo on sub-screens)
                        AuthHeader(
                          title: context.read<AppLanguageProvider>().translateText('Create account'),
                          subtitle: "Join Zeru' Booking and find services near you",
                          showLogo: false,
                        ),
                        const SizedBox(height: AppConstants.spaceXl),

                        // Error banner
                        Consumer<AuthProvider>(
                          builder: (context, auth, w) {
                            if (auth.error == null) return const SizedBox.shrink();
                            return Container(
                              margin: const EdgeInsets.only(bottom: AppConstants.spaceMd),
                              padding: const EdgeInsets.all(AppConstants.spaceMd),
                              decoration: BoxDecoration(
                                color: AppTheme.error.withAlpha(20),
                                borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                                border: Border.all(color: AppTheme.error.withAlpha(80)),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.error_outline, color: AppTheme.error, size: 18),
                                  const SizedBox(width: AppConstants.spaceSm),
                                  Expanded(
                                    child: Text(
                                      auth.error!,
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                            color: AppTheme.error,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),

                        // Full name
                        AppTextField(
                          controller: _nameCtrl,
                          focusNode: _nameFocus,
                          label: lang.translate('full_name'),
                          hint: lang.translate('full_name_hint'),
                          prefixIcon: Icons.person_outline_rounded,
                          keyboardType: TextInputType.name,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.name],
                          onFieldSubmitted: (_) =>
                              FocusScope.of(context).requestFocus(_phoneFocus),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) return lang.translate('name_required');
                            if (v.trim().length < 2) return lang.translate('name_min');
                            return null;
                          },
                        ),
                        const SizedBox(height: AppConstants.spaceMd),

                        // Phone
                        AppTextField(
                          controller: _phoneCtrl,
                          focusNode: _phoneFocus,
                          label: lang.translate('phone_number'),
                          hint: lang.translate('phone_hint'),
                          prefixIcon: Icons.phone_outlined,
                          keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.telephoneNumber],
                          onFieldSubmitted: (_) =>
                              FocusScope.of(context).requestFocus(_passwordFocus),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) return lang.translate('phone_required');
                            if (v.trim().length < 9) return lang.translate('phone_invalid');
                            return null;
                          },
                        ),
                        const SizedBox(height: AppConstants.spaceMd),

                        // Password
                        AppTextField(
                          controller: _passwordCtrl,
                          focusNode: _passwordFocus,
                          label: lang.translate('password'),
                          hint: lang.translate('password_min'),
                          prefixIcon: Icons.lock_outline_rounded,
                          obscureText: true,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.newPassword],
                          onFieldSubmitted: (_) =>
                              FocusScope.of(context).requestFocus(_confirmFocus),
                          validator: (v) {
                            if (v == null || v.isEmpty) return lang.translate('password_required');
                            if (v.length < 6) return lang.translate('password_min');
                            return null;
                          },
                        ),
                        const SizedBox(height: AppConstants.spaceMd),

                        // Confirm password
                        AppTextField(
                          controller: _confirmPasswordCtrl,
                          focusNode: _confirmFocus,
                          label: lang.translate('confirm_password'),
                          hint: lang.translate('confirm_password_hint'),
                          prefixIcon: Icons.lock_outline_rounded,
                          obscureText: true,
                          textInputAction: TextInputAction.done,
                          onFieldSubmitted: (_) => _onRegister(),
                          validator: (v) {
                            if (v == null || v.isEmpty) return lang.translate('password_required');
                            if (v != _passwordCtrl.text) return lang.translate('passwords_not_match');
                            return null;
                          },
                        ),
                        const SizedBox(height: AppConstants.spaceXl),

                        // Register button
                        Consumer<AuthProvider>(
                          builder: (context, auth, _) => AppButton(
                            label: lang.translate('create_account'),
                            isLoading: auth.isLoading,
                            onPressed: auth.isLoading ? null : _onRegister,
                          ),
                        ),
                        const SizedBox(height: AppConstants.spaceLg),

                        // Login link
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              lang.translate('already_have_account'),
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            GestureDetector(
                              onTap: () {
                                context.read<AuthProvider>().clearError();
                                context.pop();
                              },
                              child: Text(
                                lang.translate('login'),
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: AppTheme.primary,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
