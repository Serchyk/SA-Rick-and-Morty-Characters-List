import 'package:flutter/material.dart' hide ErrorWidget;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rickandmortycharacterslistsa/domain/controllers/characters/characters_controller.dart';
import 'package:rickandmortycharacterslistsa/data/api/characters/models/response/character_response.dart';
import 'package:rickandmortycharacterslistsa/domain/controllers/theme/theme_controller.dart';
import 'package:rickandmortycharacterslistsa/generated/l10n.dart';
import 'package:rickandmortycharacterslistsa/presentation/ui_kit/theme/app_theme_data.dart';
import 'package:rickandmortycharacterslistsa/presentation/widgets/characters/character_grid.dart';
import 'package:rickandmortycharacterslistsa/presentation/widgets/common/empty_state.dart';
import 'package:rickandmortycharacterslistsa/presentation/widgets/common/error_widget.dart';
import 'package:rickandmortycharacterslistsa/presentation/widgets/common/loading_indicator.dart';

class CharactersScreen extends GetView<CharactersController> {
  const CharactersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return Obx(() {
      final colors = context.colors;
      final appTextTheme = context.appTextTheme;

      return Scaffold(
        backgroundColor: colors.backgroundPrimary,
        appBar: AppBar(
          title: Text(
            S.of(context).charactersScreenTitle,
            style: appTextTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.textBlack,
            ),
          ),
          centerTitle: true,
          foregroundColor: colors.textBlack,
          elevation: 0,
          iconTheme: IconThemeData(color: colors.textBlack),
          actions: [
            IconButton(
              icon: Icon(
                themeController.isDark ? Icons.light_mode : Icons.dark_mode,
                size: 22.w,
                color: colors.textBlack,
              ),
              onPressed: () => themeController.toggleTheme(),
            ),
          ],
        ),
        body: controller.obx(
          (characters) => _buildContent(context, characters ?? []),
          onLoading: LoadingIndicator(
            message: S.of(context).charactersScreenLoadingCharacters,
          ),
          onError: (error) => ErrorWidget(
            message: error ?? S.of(context).charactersScreenFailedToLoad,
            onRetry: () => controller.fetchCharactersList(),
          ),
          onEmpty: EmptyState(
            title: S.of(context).charactersScreenNoCharactersFound,
            message: S.of(context).charactersScreenTryChangingSearch,
          ),
        ),
      );
    });
  }

  Widget _buildContent(BuildContext context, List<Character> characters) {
    final colors = context.colors;

    return RefreshIndicator(
      backgroundColor: colors.backgroundPrimary,
      color: colors.primary,
      onRefresh: () => controller.refreshCharacters(),
      child: NotificationListener<ScrollNotification>(
        onNotification: (scrollNotification) {
          if (scrollNotification is ScrollEndNotification) {
            final metrics = scrollNotification.metrics;
            if (metrics.atEdge && metrics.pixels != 0) {
              if (controller.hasMorePages.value &&
                  !controller.isLoadingMore.value) {
                controller.loadMoreCharacters();
              }
            }
          }
          return false;
        },
        child: CustomScrollView(
          slivers: [
            CharacterGrid(
              characters: characters,
              onFavoriteToggle: (character) =>
                  controller.toggleFavorite(character),
            ),
            _buildLoadMoreIndicator(context),
            const SliverToBoxAdapter(child: SizedBox(height: 16)),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadMoreIndicator(BuildContext context) {
    final colors = context.colors;
    final appTextTheme = context.appTextTheme;

    return SliverToBoxAdapter(
      child: Obx(() {
        if (!controller.hasMorePages.value) {
          if (controller.charactersList.isNotEmpty) {
            return Container(
              padding: EdgeInsets.all(24.w),
              child: Center(
                child: Text(
                  S.of(context).charactersScreenAllCharactersLoaded,
                  style: appTextTheme.bodyMedium?.copyWith(
                    color: colors.textSecond,
                  ),
                ),
              ),
            );
          }
          return const SizedBox();
        }

        return Padding(
          padding: EdgeInsets.all(16.w),
          child: Center(
            child: controller.isLoadingMore.value
                ? Column(
                    children: [
                      CircularProgressIndicator(
                        strokeWidth: 2.w,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          colors.primary,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        S.of(context).charactersScreenLoading,
                        style: appTextTheme.bodySmall?.copyWith(
                          color: colors.textSecond,
                        ),
                      ),
                    ],
                  )
                : const SizedBox(),
          ),
        );
      }),
    );
  }
}
