import 'package:flutter/material.dart';

import '../core/app_theme.dart';

/// Slim rounded progress bar. Fills from the start edge (right in RTL).
class AppProgressBar extends StatelessWidget {
  const AppProgressBar({
    super.key,
    required this.value,
    this.color = AppTheme.warmOrange,
    this.height = 8,
    this.trackColor,
  });

  final double value;
  final Color color;
  final double height;
  final Color? trackColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final clamped = value.clamp(0.0, 1.0);

    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: LinearProgressIndicator(
        value: clamped,
        minHeight: height,
        backgroundColor:
            trackColor ?? theme.dividerColor.withValues(alpha: 0.75),
        valueColor: AlwaysStoppedAnimation<Color>(color),
      ),
    );
  }
}

/// Circular percentage ring used in the home hero card.
class ProgressRing extends StatelessWidget {
  const ProgressRing({
    super.key,
    required this.value,
    this.size = 118,
    this.strokeWidth = 11,
    this.color = AppTheme.amber,
    this.trackColor = Colors.white24,
    this.label,
  });

  final double value;
  final double size;
  final double strokeWidth;
  final Color color;
  final Color trackColor;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: value.clamp(0.0, 1.0),
              strokeWidth: strokeWidth,
              strokeCap: StrokeCap.round,
              backgroundColor: trackColor,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                '${(value * 100).round()}%',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: size * 0.2,
                  fontWeight: FontWeight.w700,
                  height: 1.1,
                ),
              ),
              if (label != null)
                Text(
                  label!,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: size * 0.11,
                    fontWeight: FontWeight.w500,
                    height: 1.2,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
