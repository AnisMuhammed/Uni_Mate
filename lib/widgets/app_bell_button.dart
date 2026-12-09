import 'package:flutter/material.dart';

/// White circular bell button with an optional orange notification badge.
class AppBellButton extends StatefulWidget {
  const AppBellButton({
    super.key,
    required this.onPressed,
    this.count = 0,
    this.size = 46,
  });

  final VoidCallback onPressed;
  final int count;
  final double size;

  @override
  State<AppBellButton> createState() => _AppBellButtonState();
}

class _AppBellButtonState extends State<AppBellButton> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Material(
            color: theme.cardColor,
            shape: CircleBorder(side: BorderSide(color: theme.dividerColor)),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: widget.onPressed,
              child: SizedBox(
                width: widget.size,
                height: widget.size,
                child: Icon(
                  Icons.notifications_none_rounded,
                  color: theme.textTheme.bodyLarge!.color,
                  size: widget.size * 0.48,
                ),
              ),
            ),
          ),
          if (widget.count > 0)
            PositionedDirectional(
              top: -2,
              end: -2,
              child: TweenAnimationBuilder<double>(
                // A new key whenever the count changes, so the badge pops in
                // every time a notification raises the number.
                key: ValueKey<int>(widget.count),
                tween: Tween<double>(begin: 0.45, end: 1),
                duration: const Duration(milliseconds: 420),
                curve: Curves.elasticOut,
                builder: (context, scale, child) =>
                    Transform.scale(scale: scale, child: child),
                child: Container(
                  constraints: const BoxConstraints(
                    minWidth: 19,
                    minHeight: 19,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: theme.cardColor, width: 1.5),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '${widget.count}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      height: 1,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Small orange accent dot used in cards and legends.
class AccentDot extends StatelessWidget {
  const AccentDot({super.key, required this.color, this.size = 9});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

/// Soft tinted rounded square used behind icons.
class IconTile extends StatelessWidget {
  const IconTile({
    super.key,
    this.icon,
    this.iconWidget,
    required this.color,
    this.size = 58,
    this.radius = 16,
    this.iconSize,
  }) : assert(icon != null || iconWidget != null);

  final IconData? icon;

  /// Custom glyph that replaces [icon] when provided.
  final Widget? iconWidget;
  final Color color;
  final double size;
  final double radius;
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(radius),
      ),
      child:
          iconWidget ?? Icon(icon, color: color, size: iconSize ?? size * 0.46),
    );
  }
}

/// Neutral pill used for course codes and counters.
class AppPill extends StatelessWidget {
  const AppPill({
    super.key,
    required this.label,
    this.color,
    this.backgroundColor,
    this.fontSize = 12,
  });

  final String label;
  final Color? color;
  final Color? backgroundColor;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: backgroundColor ?? theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
          color: color ?? theme.textTheme.bodyLarge!.color,
        ),
      ),
    );
  }
}
