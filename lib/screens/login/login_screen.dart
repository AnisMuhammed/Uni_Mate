import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/student_state.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../widgets/auth_hero.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/responsive.dart';
import '../../widgets/social_button.dart';
import '../activation/activation_screen.dart';
import '../forgot_password/forgot_password_screen.dart';
import '../layout/main_layout.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    FocusScope.of(context).unfocus();

    final state = context.read<StudentState>();
    final error = await state.login(
      identifier: _identifierController.text.trim(),
      password: _passwordController.text,
    );

    if (!mounted) {
      return;
    }

    if (error != null) {
      _showMessage(error.firstError);
      return;
    }

    _showMessage(AppLocalizations.of(context)!.loginSuccess);
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute<void>(builder: (context) => const MainLayout()),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context)!;
    final busy = context.watch<StudentState>().isBusy;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final headerHeight = (screenHeight * 0.34).clamp(210.0, 310.0);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 28),
        child: Column(
          children: <Widget>[
            AuthHero(height: headerHeight),
            const SizedBox(height: 24),
            ResponsiveCenter(
              maxWidth: 520,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Text(
                      loc.welcomeBack,
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.w700,
                        color: theme.textTheme.bodyLarge!.color,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      loc.loginSubtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: theme.textTheme.bodyMedium!.color,
                      ),
                    ),
                    const SizedBox(height: 28),
                    CustomTextField(
                      label: loc.loginIdentifierLabel,
                      hintText: loc.loginIdentifierHint,
                      icon: Icons.person_outline_rounded,
                      controller: _identifierController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return loc.loginIdentifierRequired;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 18),
                    CustomTextField(
                      label: loc.passwordLabel,
                      hintText: '••••••••',
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _handleLogin(),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: theme.textTheme.bodyMedium!.color,
                          size: 20,
                        ),
                      ),
                      icon: Icons.lock_outline_rounded,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return loc.passwordRequired;
                        }
                        if (value.length < 6) {
                          return loc.passwordMin;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: <Widget>[
                        Flexible(
                          child: TextButton(
                            onPressed: busy
                                ? null
                                : () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute<void>(
                                        builder: (context) =>
                                            const ActivationScreen(),
                                      ),
                                    );
                                  },
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              loc.activateAccount,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: theme.textTheme.bodyLarge!.color,
                                fontWeight: FontWeight.w700,
                                fontSize: 12.5,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Flexible(
                          child: TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (context) =>
                                      const ForgotPasswordScreen(),
                                ),
                              );
                            },
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              loc.forgotPassword,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.end,
                              style: TextStyle(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w700,
                                fontSize: 12.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    CustomButton(
                      label: loc.signIn,
                      onPressed: busy ? null : _handleLogin,
                    ),
                    const SizedBox(height: 28),
                    _DividerLabel(label: loc.orSignInWith),
                    const SizedBox(height: 20),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final showLabels = constraints.maxWidth >= 330;
                        return Row(
                          children: <Widget>[
                            Expanded(
                              child: SocialButton(
                                label: 'Apple',
                                icon: Icons.apple_rounded,
                                iconColor: theme.textTheme.bodyLarge!.color!,
                                showLabel: showLabels,
                                onPressed: () => _showMessage(loc.comingSoon),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: SocialButton(
                                label: 'Facebook',
                                icon: Icons.facebook_rounded,
                                iconColor: const Color(0xFF1877F2),
                                showLabel: showLabels,
                                onPressed: () => _showMessage(loc.comingSoon),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: SocialButton(
                                label: 'Google',
                                icon: Icons.g_mobiledata_rounded,
                                iconColor: const Color(0xFFEA4335),
                                iconSize: 26,
                                showLabel: showLabels,
                                onPressed: () => _showMessage(loc.comingSoon),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DividerLabel extends StatelessWidget {
  const _DividerLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: <Widget>[
        Expanded(child: Divider(color: theme.dividerColor, thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            label,
            style: TextStyle(
              color: theme.textTheme.bodyMedium!.color,
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(child: Divider(color: theme.dividerColor, thickness: 1)),
      ],
    );
  }
}
