import 'package:flutter/material.dart';

import '../core/app_theme.dart';

/// شعار التطبيق الرسمي (assets/icon/app_icon.png)
///
/// نلفّه بـ ClipRRect حتى لا تظهر أي حواف من الصورة الأصلية
/// مهما كان مقاس العرض المطلوب.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 80, this.borderRadius});

  /// طول وعرض الشعار (مربع)
  final double size;

  /// نصف قطر الحواف — افتراضياً مشتق من المقاس ليبقى متناسقاً
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius ?? size * 0.24),
      child: Image.asset(
        'assets/icon/app_icon.png',
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: size,
            height: size,
            color: AppTheme.darkPanel,
            child: Icon(
              Icons.school_outlined,
              color: Colors.white,
              size: size * 0.5,
            ),
          );
        },
      ),
    );
  }
}
