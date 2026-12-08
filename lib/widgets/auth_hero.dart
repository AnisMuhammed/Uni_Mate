import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../l10n/generated/app_localizations.dart';
import 'app_back_button.dart';
import 'app_logo.dart';

/// Dark rounded header shared by the login and activation screens.
class AuthHero extends StatelessWidget {
  const AuthHero({super.key, required this.height, this.showBack = false});

  final double height;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Container(
            decoration: const BoxDecoration(
              color: AppTheme.darkPanel,
              borderRadius: BorderRadiusDirectional.only(
                bottomStart: Radius.circular(40),
                bottomEnd: Radius.circular(40),
              ),
            ),
          ),
          PositionedDirectional(
            top: -80,
            end: -50,
            child: Container(
              width: 190,
              height: 190,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.035),
                shape: BoxShape.circle,
              ),
            ),
          ),
          PositionedDirectional(
            bottom: -70,
            start: -40,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.04),
                shape: BoxShape.circle,
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Stack(
              children: <Widget>[
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      const AppLogo(size: 84),
                      const SizedBox(height: 14),
                      Text(
                        AppLocalizations.of(context)!.appName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          height: 1.1,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                ),
                if (showBack)
                  PositionedDirectional(
                    top: 8,
                    start: 18,
                    child: AppBackButton(
                      onPressed: () => Navigator.maybePop(context),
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
