import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rickandmortycharacterslistsa/presentation/ui_kit/theme/app_theme_data.dart';

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;

  const EmptyState({
    super.key,
    this.icon = Icons.search_off,
    required this.title,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final appTextTheme = context.appTextTheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 80.w, color: colors.primary.withOpacity(0.5)),
            SizedBox(height: 24.h),
            Text(
              title,
              style: appTextTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: colors.textBlack,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12.h),
            Text(
              message,
              style: appTextTheme.bodyMedium?.copyWith(
                color: colors.textSecond,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
