import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rickandmortycharacterslistsa/data/api/characters/models/response/character_response.dart';
import 'package:rickandmortycharacterslistsa/presentation/ui_kit/theme/app_theme_data.dart';

class FavoriteButton extends StatefulWidget {
  final Character character;
  final VoidCallback onTap;
  final double size;

  const FavoriteButton({
    super.key,
    required this.character,
    required this.onTap,
    this.size = 16,
  });

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _pulseAnimation;
  late Animation<Color?> _colorAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(
          begin: 1.0,
          end: 1.3,
        ).chain(CurveTween(curve: Curves.elasticOut)),
        weight: 40.0,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.3,
          end: 0.95,
        ).chain(CurveTween(curve: Curves.bounceOut)),
        weight: 20.0,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 0.95,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.elasticOut)),
        weight: 40.0,
      ),
    ]).animate(_controller);

    _pulseAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.0), weight: 50.0),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 50.0),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _colorAnimation = ColorTween(
      begin: const Color(0xFFFFD166),
      end: const Color(0xFF00B5CC),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _glowAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (!_controller.isAnimating) {
      _controller.forward().then((_) {
        widget.onTap();
        _controller.reset();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final glowColor = colors.primary.withOpacity(
          _glowAnimation.value * 0.5,
        );

        return Stack(
          alignment: Alignment.center,
          children: [
            if (_glowAnimation.value > 0)
              Container(
                width: (widget.size + 12).w,
                height: (widget.size + 12).w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: glowColor,
                  boxShadow: [
                    BoxShadow(
                      color: glowColor,
                      blurRadius: 8.w,
                      spreadRadius: 2.w,
                    ),
                  ],
                ),
              ),

            Transform.scale(
              scale: _scaleAnimation.value,
              child: GestureDetector(
                onTap: _handleTap,
                child: Container(
                  padding: EdgeInsets.all(6.w),
                  decoration: BoxDecoration(
                    color: widget.character.isFavorite
                        ? _colorAnimation.value ?? colors.secondary
                        : colors.primary.withOpacity(0.9),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 6.w,
                        offset: const Offset(0, 3),
                      ),
                      if (widget.character.isFavorite)
                        BoxShadow(
                          color: colors.secondary.withOpacity(
                            _pulseAnimation.value * 0.8,
                          ),
                          blurRadius: 8.w,
                          spreadRadius: 2.w,
                        ),
                    ],
                    gradient: widget.character.isFavorite
                        ? LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              colors.secondary,
                              colors.secondary.withOpacity(0.8),
                            ],
                          )
                        : LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              colors.primary,
                              colors.primary.withOpacity(0.7),
                            ],
                          ),
                  ),
                  child: Icon(
                    widget.character.isFavorite
                        ? Icons.star_rounded
                        : Icons.star_border_rounded,
                    size: widget.size.w,
                    color: widget.character.isFavorite
                        ? Colors.black
                        : Colors.white,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
