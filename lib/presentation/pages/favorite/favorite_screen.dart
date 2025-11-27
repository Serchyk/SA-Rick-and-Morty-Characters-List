import 'package:flutter/material.dart' hide ErrorWidget;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rickandmortycharacterslistsa/data/api/characters/models/response/character_response.dart';
import 'package:rickandmortycharacterslistsa/data/utils/favorite_sort_type.dart';
import 'package:rickandmortycharacterslistsa/domain/controllers/favorite/favorite_controller.dart';
import 'package:rickandmortycharacterslistsa/generated/l10n.dart';
import 'package:rickandmortycharacterslistsa/presentation/ui_kit/theme/app_theme_data.dart';
import 'package:rickandmortycharacterslistsa/presentation/widgets/common/empty_state.dart';
import 'package:rickandmortycharacterslistsa/presentation/widgets/characters/character_grid.dart';
import 'package:rickandmortycharacterslistsa/presentation/widgets/common/error_widget.dart';
import 'package:rickandmortycharacterslistsa/presentation/widgets/common/loading_indicator.dart';

class FavoriteScreen extends GetView<FavoriteController> {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final appTextTheme = context.appTextTheme;

    return Scaffold(
      backgroundColor: colors.backgroundPrimary,
      appBar: AppBar(
        title: Obx(
          () => Text(
            '${S.of(context).favoriteScreenTitle} (${controller.favoritesCount})',
            style: appTextTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.textBlack,
            ),
          ),
        ),
        centerTitle: true,
        foregroundColor: colors.textBlack,
        elevation: 0,
        iconTheme: IconThemeData(color: colors.textBlack),
        actions: [_buildSortButton(context)],
      ),
      body: controller.obx(
        (favorites) => _buildContent(favorites ?? [], context),
        onLoading: LoadingIndicator(
          message: S.of(context).favoriteScreenLoadingFavorites,
        ),
        onError: (error) => ErrorWidget(
          message: error ?? S.of(context).favoriteScreenFailedToLoadFavorites,
          onRetry: () => controller.loadFavorites(),
        ),
        onEmpty: EmptyState(
          icon: Icons.star_border_outlined,
          title: S.of(context).favoriteScreenNoFavorites,
          message: S.of(context).favoriteScreenAddFavoritesHint,
        ),
      ),
    );
  }

  Widget _buildSortButton(BuildContext context) {
    final colors = context.colors;
    final appTextTheme = context.appTextTheme;

    return PopupMenuButton<FavoriteSortType>(
      icon: Obx(
        () => Badge(
          isLabelVisible:
              controller.sortType.value != FavoriteSortType.dateAddedNewest,
          backgroundColor: colors.secondary,
          textColor: colors.black,
          child: Icon(Icons.sort, size: 22.w, color: colors.textBlack),
        ),
      ),
      onSelected: (sortType) {
        controller.changeSortType(sortType);
      },
      itemBuilder: (context) => FavoriteSortType.values.map((sortType) {
        return PopupMenuItem<FavoriteSortType>(
          value: sortType,
          child: Row(
            children: [
              Obx(
                () => Icon(
                  controller.sortType.value == sortType
                      ? Icons.check
                      : Icons.radio_button_unchecked,
                  size: 20.w,
                  color: controller.sortType.value == sortType
                      ? colors.primary
                      : colors.textSecond.withOpacity(0.6),
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                sortType.getDisplayName(context),
                style: appTextTheme.bodyMedium?.copyWith(
                  color: colors.textBlack,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildContent(List<Character> favorites, BuildContext context) {
    final colors = context.colors;

    return Column(
      children: [
        _buildSortInfo(context),
        Expanded(
          child: RefreshIndicator(
            color: colors.primary,
            backgroundColor: colors.backgroundPrimary,
            onRefresh: () async => controller.loadFavorites(),
            child: CustomScrollView(
              slivers: [
                CharacterGrid(
                  characters: favorites,
                  onFavoriteToggle: controller.toggleFavorite,
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 16)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSortInfo(BuildContext context) {
    final colors = context.colors;
    final appTextTheme = context.appTextTheme;

    return Obx(() {
      if (controller.sortType.value == FavoriteSortType.dateAddedNewest) {
        return const SizedBox();
      }

      return Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: colors.primary.withOpacity(0.1),
          border: Border(
            bottom: BorderSide(color: colors.primary.withOpacity(0.3)),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.sort, size: 16.w, color: colors.primary),
            SizedBox(width: 8.w),
            Text(
              '${S.of(context).commonSort}: ${controller.sortType.value.getDisplayName(context)}',
              style: appTextTheme.bodySmall?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(width: 8.w),
            GestureDetector(
              onTap: () =>
                  controller.changeSortType(FavoriteSortType.dateAddedNewest),
              child: Container(
                padding: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  color: colors.primary.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.close, size: 14.w, color: colors.primary),
              ),
            ),
          ],
        ),
      );
    });
  }
}
