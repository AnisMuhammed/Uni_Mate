import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/responsive.dart';

/// Password recovery — three steps in one screen:
/// 0) email  1) verification code  2) new password.
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  static const int _otpLength = 4;
  static const int _resendSeconds = 60;

  /// Fixed demo code because the app has no real mail service yet.
  static const String _demoCode = '1234';

  int _step = 0;

  final _emailFormKey = GlobalKey<FormState>();
  final _passwordFormKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final List<TextEditingController> _otpControllers =
      List<TextEditingController>.generate(
        _otpLength,
        (_) => TextEditingController(),
      );
  final List<FocusNode> _otpFocusNodes = List<FocusNode>.generate(
    _otpLength,
    (_) => FocusNode(),
  );

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  Timer? _resendTimer;
  int _secondsLeft = 0;

  @override
  void dispose() {
    _resendTimer?.cancel();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    for (final controller in _otpControllers) {
      controller.dispose();
    }
    for (final node in _otpFocusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _goToStep(int step) {
    FocusScope.of(context).unfocus();
    setState(() => _step = step);
  }

  void _handleBack() {
    if (_step == 0) {
      Navigator.pop(context);
      return;
    }
    if (_step == 1) {
      _resendTimer?.cancel();
      setState(() => _secondsLeft = 0);
    }
    _goToStep(_step - 1);
  }

  void _handleSendCode() {
    if (!_emailFormKey.currentState!.validate()) {
      return;
    }
    final loc = AppLocalizations.of(context)!;
    _showMessage('${loc.codeSent} ($_demoCode)');
    _goToStep(1);
    _startResendTimer();
  }

  void _startResendTimer() {
    _resendTimer?.cancel();
    setState(() => _secondsLeft = _resendSeconds);
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsLeft <= 1) {
        timer.cancel();
        setState(() => _secondsLeft = 0);
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  void _handleResend() {
    for (final controller in _otpControllers) {
      controller.clear();
    }
    _otpFocusNodes.first.requestFocus();
    setState(() {});
    _showMessage(AppLocalizations.of(context)!.resendSent);
    _startResendTimer();
  }

  void _handleOtpChanged(int index, String value) {
    if (value.isNotEmpty && index < _otpLength - 1) {
      _otpFocusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _otpFocusNodes[index - 1].requestFocus();
    }
    setState(() {});
  }

  void _handleVerifyCode() {
    final loc = AppLocalizations.of(context)!;
    final code = _otpControllers.map((controller) => controller.text).join();
    if (code.length != _otpLength) {
      _showMessage(loc.enterFullCode);
      return;
    }
    if (code != _demoCode) {
      _showMessage(loc.invalidCode);
      return;
    }
    _resendTimer?.cancel();
    setState(() => _secondsLeft = 0);
    _goToStep(2);
  }

  void _handleSavePassword() {
    if (!_passwordFormKey.currentState!.validate()) {
      return;
    }
    FocusScope.of(context).unfocus();
    _showMessage(AppLocalizations.of(context)!.passwordChanged);
    Future<void>.delayed(const Duration(milliseconds: 700), () {
      if (mounted) {
        Navigator.pop(context);
      }
    });
  }

  void _handleChangeEmail() {
    _resendTimer?.cancel();
    for (final controller in _otpControllers) {
      controller.clear();
    }
    setState(() => _secondsLeft = 0);
    _goToStep(0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 28),
          child: ResponsiveCenter(
            maxWidth: 520,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    AppBackButton(onPressed: _handleBack),
                    const Spacer(),
                    const AppLogo(size: 52),
                  ],
                ),
                const SizedBox(height: 22),
                _StepIndicator(step: _step),
                const SizedBox(height: 30),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 240),
                  child: KeyedSubtree(
                    key: ValueKey<int>(_step),
                    child: _buildStepContent(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    return switch (_step) {
      0 => _buildEmailStep(),
      1 => _buildOtpStep(),
      _ => _buildNewPasswordStep(),
    };
  }

  Widget _buildEmailStep() {
    final loc = AppLocalizations.of(context)!;

    return Form(
      key: _emailFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          _StepHeader(
            icon: Icons.lock_reset_rounded,
            title: loc.forgotTitle,
            subtitle: loc.forgotSubtitle,
          ),
          const SizedBox(height: 30),
          CustomTextField(
            label: loc.emailLabel,
            hintText: loc.emailHint,
            icon: Icons.mail_outline_rounded,
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _handleSendCode(),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return loc.emailRequired;
              }
              if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value)) {
                return loc.emailInvalid;
              }
              return null;
            },
          ),
          const SizedBox(height: 26),
          CustomButton(label: loc.sendCode, onPressed: _handleSendCode),
          const SizedBox(height: 18),
          _FooterLink(
            text: loc.rememberPassword,
            actionText: loc.signInLink,
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _buildOtpStep() {
    final loc = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _StepHeader(
          icon: Icons.mark_email_read_rounded,
          title: loc.verificationCode,
          subtitle: '${loc.otpSubtitle}\n${_emailController.text.trim()}',
        ),
        const SizedBox(height: 30),
        LayoutBuilder(
          builder: (context, constraints) {
            const gap = 10.0;
            final boxWidth =
                (constraints.maxWidth - gap * (_otpLength - 1)) / _otpLength;
            return Row(
              children: <Widget>[
                for (var index = 0; index < _otpLength; index++) ...[
                  if (index > 0) const SizedBox(width: gap),
                  SizedBox(
                    width: boxWidth.clamp(44.0, 74.0),
                    height: 64,
                    child: _buildOtpBox(index),
                  ),
                ],
              ],
            );
          },
        ),
        const SizedBox(height: 22),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              loc.resendQuestion,
              style: TextStyle(
                color: Theme.of(context).textTheme.bodyMedium!.color,
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 6),
            GestureDetector(
              onTap: _secondsLeft == 0 ? _handleResend : null,
              child: Text(
                _secondsLeft == 0
                    ? loc.resend
                    : '${loc.resend} (${loc.otpTimer(_secondsLeft)})',
                style: TextStyle(
                  color: _secondsLeft == 0
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).textTheme.bodyMedium!.color,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 26),
        CustomButton(label: loc.verifyCode, onPressed: _handleVerifyCode),
        const SizedBox(height: 18),
        Center(
          child: GestureDetector(
            onTap: _handleChangeEmail,
            child: Text(
              loc.changeEmail,
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNewPasswordStep() {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Form(
      key: _passwordFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          _StepHeader(
            icon: Icons.lock_outline_rounded,
            title: loc.newPasswordTitle,
            subtitle: loc.newPasswordSubtitle,
          ),
          const SizedBox(height: 30),
          CustomTextField(
            label: loc.newPasswordLabel,
            hintText: '••••••••',
            controller: _passwordController,
            obscureText: _obscurePassword,
            textInputAction: TextInputAction.next,
            icon: Icons.lock_outline_rounded,
            suffixIcon: IconButton(
              onPressed: () =>
                  setState(() => _obscurePassword = !_obscurePassword),
              icon: Icon(
                _obscurePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: theme.textTheme.bodyMedium!.color,
                size: 20,
              ),
            ),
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
          const SizedBox(height: 16),
          CustomTextField(
            label: loc.confirmPasswordLabel,
            hintText: '••••••••',
            controller: _confirmPasswordController,
            obscureText: _obscureConfirmPassword,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _handleSavePassword(),
            icon: Icons.lock_outline_rounded,
            suffixIcon: IconButton(
              onPressed: () => setState(
                () => _obscureConfirmPassword = !_obscureConfirmPassword,
              ),
              icon: Icon(
                _obscureConfirmPassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: theme.textTheme.bodyMedium!.color,
                size: 20,
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return loc.confirmPasswordRequired;
              }
              if (value != _passwordController.text) {
                return loc.passwordsMismatch;
              }
              return null;
            },
          ),
          const SizedBox(height: 26),
          CustomButton(label: loc.savePassword, onPressed: _handleSavePassword),
        ],
      ),
    );
  }

  Widget _buildOtpBox(int index) {
    final theme = Theme.of(context);
    final isFilled = _otpControllers[index].text.isNotEmpty;
    final borderColor = isFilled
        ? theme.colorScheme.primary
        : theme.dividerColor;

    return TextFormField(
      controller: _otpControllers[index],
      focusNode: _otpFocusNodes[index],
      keyboardType: TextInputType.number,
      textAlign: TextAlign.center,
      maxLength: 1,
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.digitsOnly,
      ],
      style: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: theme.textTheme.bodyLarge!.color,
      ),
      cursorColor: theme.colorScheme.primary,
      decoration: InputDecoration(
        counterText: '',
        contentPadding: EdgeInsets.zero,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: borderColor),
        ),
      ),
      onChanged: (value) => _handleOtpChanged(index, value),
      onTap: () {
        final text = _otpControllers[index].text;
        _otpControllers[index].selection = TextSelection(
          baseOffset: 0,
          extentOffset: text.length,
        );
      },
    );
  }
}

class _StepIndicator extends StatelessWidget {
  const _StepIndicator({required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: <Widget>[
        for (var i = 0; i < 3; i++) ...<Widget>[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: Container(
              height: 4,
              decoration: BoxDecoration(
                color: i <= step
                    ? theme.colorScheme.primary
                    : theme.dividerColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _StepHeader extends StatelessWidget {
  const _StepHeader({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: <Widget>[
        Container(
          width: 88,
          height: 88,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: theme.colorScheme.primary, size: 38),
        ),
        const SizedBox(height: 18),
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: theme.textTheme.bodyLarge!.color,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: theme.textTheme.bodyMedium!.color,
            fontSize: 13,
            height: 1.7,
          ),
        ),
      ],
    );
  }
}

class _FooterLink extends StatelessWidget {
  const _FooterLink({
    required this.text,
    required this.actionText,
    required this.onTap,
  });

  final String text;
  final String actionText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Text(
          text,
          style: TextStyle(
            color: theme.textTheme.bodyMedium!.color,
            fontWeight: FontWeight.w500,
            fontSize: 13,
          ),
        ),
        const SizedBox(width: 4),
        GestureDetector(
          onTap: onTap,
          child: Text(
            actionText,
            style: TextStyle(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }
}
