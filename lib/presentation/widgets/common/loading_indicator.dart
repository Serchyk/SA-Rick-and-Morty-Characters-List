import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rickandmortycharacterslistsa/generated/l10n.dart';
import 'package:rickandmortycharacterslistsa/presentation/ui_kit/theme/app_theme_data.dart';

class LoadingIndicator extends StatelessWidget {
  final String? message;

  const LoadingIndicator({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final appTextTheme = context.appTextTheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            strokeWidth: 2.w,
            valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
          ),
          SizedBox(height: 16.h),
          Text(
            message ?? S.of(context).commonLoading,
            style: appTextTheme.bodyLarge?.copyWith(color: colors.textSecond),
          ),
        ],
      ),
    );
  }
}
