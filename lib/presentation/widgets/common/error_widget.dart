import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rickandmortycharacterslistsa/generated/l10n.dart';
import 'package:rickandmortycharacterslistsa/presentation/ui_kit/theme/app_theme_data.dart';

class ErrorWidget extends StatelessWidget {
  final String? title;
  final String message;
  final VoidCallback? onRetry;

  const ErrorWidget({
    super.key,
    this.title,
    required this.message,
    this.onRetry,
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
            Icon(
              Icons.error_outline,
              size: 80.w,
              color: colors.error.withOpacity(0.7),
            ),
            SizedBox(height: 24.h),
            Text(
              title ?? S.of(context).commonLoadingError,
              style: appTextTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: colors.textBlack,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              message,
              style: appTextTheme.bodyMedium?.copyWith(
                color: colors.textSecond,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              SizedBox(height: 24.h),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: colors.primary,
                  foregroundColor: colors.textBlack,
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 12.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                onPressed: onRetry,
                child: Text(
                  S.of(context).commonTryAgain,
                  style: appTextTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
