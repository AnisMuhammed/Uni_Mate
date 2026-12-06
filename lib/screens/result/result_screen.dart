import 'package:flutter/material.dart';

import '../../core/app_theme.dart';
import '../../data/app_data.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/course_model.dart';
import '../../models/result_model.dart';
import '../../widgets/app_bell_button.dart';
import '../../widgets/app_progress.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/page_header.dart';
import '../../widgets/responsive.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _numberController = TextEditingController();
  bool _verified = false;

  @override
  void dispose() {
    _emailController.dispose();
    _numberController.dispose();
    super.dispose();
  }

  void _showResult() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() => _verified = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 240),
          child: _verified
              ? _buildResult(context)
              : _buildVerification(context),
        ),
      ),
    );
  }

  Widget _buildVerification(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      key: const ValueKey<String>('verification'),
      padding: const EdgeInsets.only(bottom: 28),
      child: ResponsiveCenter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SizedBox(height: 14),
            PageHeader(title: loc.resultTitle, subtitle: loc.resultSubtitle),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(26),
                border: Border.all(color: theme.dividerColor),
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  children: <Widget>[
                    IconTile(
                      icon: Icons.lock_outline_rounded,
                      color: theme.colorScheme.primary,
                      size: 82,
                      radius: 24,
                      iconSize: 36,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      loc.verifyIdentity,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: theme.textTheme.bodyLarge!.color,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      loc.verifySubtitle,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.7,
                        color: theme.textTheme.bodyMedium!.color,
                      ),
                    ),
                    const SizedBox(height: 26),
                    CustomTextField(
                      label: loc.universityEmail,
                      hintText: loc.resultEmailHint,
                      icon: Icons.mail_outline_rounded,
                      fillColor: theme.colorScheme.surfaceContainerHighest,
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return loc.emailRequired;
                        }
                        if (!RegExp(
                          r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                        ).hasMatch(value)) {
                          return loc.emailInvalid;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 18),
                    CustomTextField(
                      label: loc.universityNumber,
                      hintText: loc.universityNumberHint,
                      icon: Icons.badge_outlined,
                      fillColor: theme.colorScheme.surfaceContainerHighest,
                      controller: _numberController,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _showResult(),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return loc.universityNumberRequired;
                        }
                        if (value.trim().length < 4) {
                          return loc.invalidStudentData;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),
                    CustomButton(
                      label: loc.showResult,
                      trailingIcon: Icons.arrow_forward_ios_rounded,
                      onPressed: _showResult,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Icon(
                  Icons.shield_outlined,
                  size: 18,
                  color: theme.textTheme.bodyMedium!.color,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    loc.resultPrivacy,
                    style: TextStyle(
                      fontSize: 11.5,
                      height: 1.7,
                      color: theme.textTheme.bodyMedium!.color,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResult(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final languageCode = loc.localeName;

    return SingleChildScrollView(
      key: const ValueKey<String>('result'),
      padding: const EdgeInsets.only(bottom: 28),
      child: ResponsiveCenter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SizedBox(height: 14),
            PageHeader(
              title: loc.myResult,
              subtitle: loc.myResultSubtitle,
              trailing: _HideButton(
                label: loc.hide,
                onTap: () => setState(() => _verified = false),
              ),
            ),
            const SizedBox(height: 20),
            _StudentCard(languageCode: languageCode),
            const SizedBox(height: 16),
            for (final result in AppData.results) ...<Widget>[
              _ResultCard(
                result: result,
                course: AppData.courseByCode(result.courseCode),
                languageCode: languageCode,
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}

class _HideButton extends StatelessWidget {
  const _HideButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: theme.cardColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: theme.dividerColor),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: theme.textTheme.bodyLarge!.color,
                ),
              ),
              const SizedBox(width: 7),
              Icon(
                Icons.lock_open_rounded,
                size: 18,
                color: theme.textTheme.bodyLarge!.color,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StudentCard extends StatelessWidget {
  const _StudentCard({required this.languageCode});

  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.darkPanel,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: <Widget>[
          CircleAvatar(
            radius: 29,
            backgroundColor: AppTheme.amber,
            child: Text(
              AppData.studentInitial(languageCode),
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: AppTheme.darkPanel,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  AppData.studentName(languageCode),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 3),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    '${AppData.studentMajor(languageCode)} · '
                    '${loc.levelValue(AppData.studentLevel)}',
                    maxLines: 1,
                    style: const TextStyle(
                      fontSize: 11.5,
                      height: 1.35,
                      color: Colors.white70,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                Text(
                  loc.universityNumber,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 10.5, color: Colors.white70),
                ),
                const SizedBox(height: 3),
                Text(
                  AppData.studentNumber,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({
    required this.result,
    required this.course,
    required this.languageCode,
  });

  final ResultModel result;
  final CourseModel course;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              AccentDot(color: course.color),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  course.name(languageCode),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: theme.textTheme.bodyLarge!.color,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              AppPill(label: course.code, fontSize: 13),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: <Widget>[
              Expanded(
                child: _ScoreBox(label: loc.midterm, value: result.midterm),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ScoreBox(label: loc.practical, value: result.practical),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ScoreBox extends StatelessWidget {
  const _ScoreBox({required this.label, required this.value});

  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final secondary = theme.textTheme.bodyMedium!.color!;

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(label, style: TextStyle(fontSize: 13.5, color: secondary)),
          const SizedBox(height: 3),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: <Widget>[
                Text(
                  '$value',
                  style: TextStyle(
                    fontSize: 32,
                    height: 1.1,
                    fontWeight: FontWeight.w700,
                    color: theme.textTheme.bodyLarge!.color,
                  ),
                ),
                Text(
                  ' / ${ResultModel.maxScore}',
                  style: TextStyle(fontSize: 14, color: secondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          AppProgressBar(
            value: value / ResultModel.maxScore,
            color: theme.colorScheme.primary,
            height: 6,
          ),
        ],
      ),
    );
  }
}
