import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rickandmortycharacterslistsa/data/api/characters/models/response/character_response.dart';
import 'package:rickandmortycharacterslistsa/generated/l10n.dart';
import 'package:rickandmortycharacterslistsa/presentation/ui_kit/theme/app_theme_data.dart';
import 'package:rickandmortycharacterslistsa/presentation/widgets/characters/favorite_button.dart';
import 'package:rickandmortycharacterslistsa/presentation/widgets/characters/status_indicator.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CharacterCard extends StatelessWidget {
  final Character character;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteToggle;
  final bool showFavoriteButton;

  const CharacterCard({
    super.key,
    required this.character,
    this.onTap,
    this.onFavoriteToggle,
    this.showFavoriteButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final brightness = context.brightness;
    final isDark = brightness == Brightness.dark;

    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
        side: BorderSide(color: colors.primary.withOpacity(0.3), width: 1.5),
      ),
      color: isDark ? const Color(0xFF1E2A47) : Colors.white,
      shadowColor: colors.primary.withOpacity(0.4),
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20.r),
        splashColor: colors.primary.withOpacity(0.2),
        highlightColor: colors.primary.withOpacity(0.1),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.r),
          child: Stack(
            children: [
              _buildCardBackground(context),
              _buildCardGradientOverlay(context),
              _buildCardContent(context),
              StatusIndicator(character: character),
              if (showFavoriteButton && onFavoriteToggle != null)
                _buildFavoriteButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFavoriteButton() {
    return Positioned(
      top: 12.w,
      left: 12.w,
      child: FavoriteButton(
        character: character,
        onTap: onFavoriteToggle!,
        size: 16.w,
      ),
    );
  }

  Widget _buildCardBackground(BuildContext context) {
    final colors = context.colors;

    return CachedNetworkImage(
      imageUrl: character.image,
      width: double.infinity,
      height: double.infinity,
      fit: BoxFit.cover,
      placeholder: (context, url) => Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colors.rickBlue.withOpacity(0.2),
              colors.mortyYellow.withOpacity(0.1),
            ],
          ),
        ),
        child: Center(
          child: CircularProgressIndicator(
            strokeWidth: 3.w,
            valueColor: AlwaysStoppedAnimation<Color>(colors.rickBlue),
          ),
        ),
      ),
      errorWidget: (context, url, error) => Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colors.rickBlue.withOpacity(0.2),
              colors.mortyYellow.withOpacity(0.1),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.person,
                size: 40.w,
                color: colors.rickBlue.withOpacity(0.5),
              ),
              SizedBox(height: 8.h),
              Text(
                S.of(context).characterLoadError,
                style: TextStyle(
                  fontSize: 10.sp,
                  color: colors.rickBlue.withOpacity(0.7),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardGradientOverlay(BuildContext context) {
    final colors = context.colors;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            Colors.transparent,
            Colors.black.withOpacity(0.1),
            colors.rickBlue.withOpacity(0.9),
          ],
          stops: const [0.0, 0.4, 0.7, 1.0],
        ),
      ),
    );
  }

  Widget _buildCardContent(BuildContext context) {
    final appTextTheme = context.appTextTheme;

    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: EdgeInsets.only(bottom: 8.h),
              child: Text(
                character.name,
                style: appTextTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1.1,
                  shadows: [
                    Shadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 4,
                      offset: const Offset(1, 1),
                    ),
                  ],
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            _buildInfoRow(
              icon: Icons.category,
              text: '${character.species} • ${character.gender}',
            ),
            SizedBox(height: 4.h),
            _buildInfoRow(
              icon: Icons.location_on,
              text: _truncateLocation(character.location.name),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({required IconData icon, required String text}) {
    return Row(
      children: [
        Icon(icon, size: 12.w, color: Colors.white.withOpacity(0.9)),
        SizedBox(width: 6.w),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 11.sp,
              color: Colors.white.withOpacity(0.9),
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  String _truncateLocation(String location) {
    if (location.length > 35) {
      return '${location.substring(0, 32)}...';
    }
    return location;
  }
}
