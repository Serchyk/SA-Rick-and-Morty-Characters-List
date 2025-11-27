import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rickandmortycharacterslistsa/data/api/characters/models/response/character_response.dart';
import 'package:rickandmortycharacterslistsa/generated/l10n.dart';
import 'package:rickandmortycharacterslistsa/presentation/ui_kit/theme/app_color.dart';
import 'package:rickandmortycharacterslistsa/presentation/ui_kit/theme/app_theme_data.dart';

class StatusIndicator extends StatelessWidget {
  final Character character;

  const StatusIndicator({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final appTextTheme = context.appTextTheme;
    final l10n = S.of(context);
    final statusConfig = _getStatusConfig(character.status, colors, l10n);

    return Positioned(
      top: 8.w,
      right: 8.w,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
        decoration: BoxDecoration(
          color: statusConfig.color.withOpacity(0.9),
          borderRadius: BorderRadius.circular(8.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(statusConfig.icon, size: 10.w, color: statusConfig.textColor),
            SizedBox(width: 3.w),
            Text(
              statusConfig.text,
              style: appTextTheme.labelSmall?.copyWith(
                color: statusConfig.textColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  StatusConfig _getStatusConfig(String status, AppColors colors, S l10n) {
    switch (status.toLowerCase()) {
      case 'alive':
        return StatusConfig(
          color: Colors.green,
          icon: Icons.favorite,
          text: l10n.characterStatusAlive,
          textColor: Colors.white,
        );
      case 'dead':
        return StatusConfig(
          color: Colors.red,
          icon: Icons.cancel,
          text: l10n.characterStatusDead,
          textColor: Colors.white,
        );
      default:
        return StatusConfig(
          color: colors.secondary.withOpacity(0.7),
          icon: Icons.help,
          text: l10n.characterStatusUnknown,
          textColor: Colors.black,
        );
    }
  }
}

class StatusConfig {
  final Color color;
  final IconData icon;
  final String text;
  final Color textColor;

  StatusConfig({
    required this.color,
    required this.icon,
    required this.text,
    required this.textColor,
  });
}
