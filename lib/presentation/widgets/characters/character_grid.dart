import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rickandmortycharacterslistsa/data/api/characters/models/response/character_response.dart';
import 'character_card.dart';

class CharacterGrid extends StatelessWidget {
  final List<Character> characters;
  final VoidCallback? onCharacterTap;
  final Function(Character)? onFavoriteToggle;
  final bool showFavoriteButtons;

  const CharacterGrid({
    super.key,
    required this.characters,
    this.onCharacterTap,
    this.onFavoriteToggle,
    this.showFavoriteButtons = true,
  });

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.all(16.w),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16.w,
          mainAxisSpacing: 16.h,
          childAspectRatio: 0.65,
        ),
        delegate: SliverChildBuilderDelegate((context, index) {
          final character = characters[index];
          return CharacterCard(
            character: character,
            onTap: onCharacterTap,
            onFavoriteToggle: onFavoriteToggle != null
                ? () => onFavoriteToggle!(character)
                : null,
            showFavoriteButton: showFavoriteButtons,
          );
        }, childCount: characters.length),
      ),
    );
  }
}
