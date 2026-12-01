import 'dart:math' as math;
import 'package:flame/sprite.dart';
import 'package:flame/components.dart';
import 'package:flame/widgets.dart';
import 'package:flutter/material.dart';

import 'cutscene_stage.dart';

class CutsceneStageOverlay extends StatelessWidget {
  const CutsceneStageOverlay({super.key, required this.stage});

  final CutsceneStage stage;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: stage,
      builder: (context, _) {
        return IgnorePointer(
          child: Stack(
            fit: StackFit.expand,
            children: [
              const ColoredBox(color: Colors.black),
              _FxHost(effect: stage.effect, child: _Scene(stage: stage)),
              if (stage.darkness)
                Positioned.fill(
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(end: stage.spotlightRadius),
                    duration: stage.spotlightDuration,
                    builder: (context, radius, _) => DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: stage.spotlight,
                          radius: radius,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.96),
                            Colors.black,
                          ],
                          stops: const [0.0, 0.7, 1.0],
                        ),
                      ),
                    ),
                  ),
                ),
              if (stage.flashVisible &&
                  (stage.flashAnim != null || stage.flashAsset != null))
                Positioned.fill(
                  child: ColoredBox(
                    color: Colors.black,
                    child: stage.flashAnim != null
                        ? Center(
                      child: SizedBox(
                        width: 650,
                        height: 500,
                        child: SpriteAnimationWidget(
                          animation: stage.flashAnim!,
                          animationTicker: stage.flashAnim!.createTicker(),
                        ),
                      ),
                    )
                        : Image.asset(
                      'assets/images/${stage.flashAsset}',
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.none,
                      errorBuilder: (_, __, ___) =>
                      const ColoredBox(color: Color(0xFF8B0000)),
                    ),
                  ),
                ),
              if (stage.caption != null)
                Center(
                  child: Text(
                    stage.caption!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontFamily: 'Courier',
                      fontSize: 34,
                      letterSpacing: 8,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              AnimatedOpacity(
                opacity: stage.fade,
                duration: stage.fadeDuration,
                child: const ColoredBox(color: Colors.black),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Scene extends StatelessWidget {
  const _Scene({required this.stage});

  final CutsceneStage stage;

  @override
  Widget build(BuildContext context) {
    final bgAnim = stage.backgroundAnim;
    return Stack(
      fit: StackFit.expand,
      children: [
        AnimatedSwitcher(
          duration: stage.backgroundFade,
          child: bgAnim == null
              ? const SizedBox.expand(key: ValueKey('no_bg'))
              : SizedBox.expand(
            key: ValueKey(stage.backgroundKey),
            child: FittedBox(
              fit: stage.backgroundFit,
              clipBehavior: Clip.hardEdge,
              child: SizedBox(
                width: bgAnim.frames.first.sprite.srcSize.x,
                height: bgAnim.frames.first.sprite.srcSize.y,
                child: _ActorSprite(animation: bgAnim),
              ),
            ),
          ),
        ),
        LayoutBuilder(
          builder: (context, box) {
            return Stack(
              fit: StackFit.expand,
              children: [
                for (final a in stage.actors.values)
                  Positioned.fill(
                    key: ValueKey('actor_${a.id}'),
                    child: AnimatedAlign(
                      alignment: a.alignment,
                      duration: a.moveDuration,
                      curve: Curves.linear,
                      child: AnimatedOpacity(
                        opacity: a.opacity,
                        duration: a.fadeDuration,
                        child: SizedBox(
                          height: box.maxHeight * a.heightFactor,
                          width: box.maxHeight *
                              a.heightFactor *
                              a.frameSize.x /
                              a.frameSize.y,
                          child: _ActorSprite(animation: a.animation),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _ActorSprite extends StatefulWidget {
  const _ActorSprite({required this.animation});

  final SpriteAnimation animation;

  @override
  State<_ActorSprite> createState() => _ActorSpriteState();
}

class _ActorSpriteState extends State<_ActorSprite> {
  late SpriteAnimationTicker _ticker = widget.animation.createTicker();

  @override
  void didUpdateWidget(covariant _ActorSprite oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.animation, widget.animation)) {
      _ticker = widget.animation.createTicker();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SpriteAnimationWidget(
      animation: widget.animation,
      animationTicker: _ticker,
    );
  }
}

class _FxHost extends StatefulWidget {
  const _FxHost({required this.effect, required this.child});

  final CutsceneEffect effect;
  final Widget child;

  @override
  State<_FxHost> createState() => _FxHostState();
}

class _FxHostState extends State<_FxHost> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
  AnimationController(vsync: this, duration: const Duration(seconds: 3));
  final math.Random _rng = math.Random();

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(covariant _FxHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  void _sync() {
    if (widget.effect == CutsceneEffect.none) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) {
        final t = _c.value * 2 * math.pi;
        final paranoia = widget.effect == CutsceneEffect.paranoia;
        final active = widget.effect != CutsceneEffect.none;

        // Violent high-frequency shake + jitter during paranoia
        final shake = paranoia
            ? Offset(
          math.sin(t * 47) * 14 + (_rng.nextDouble() - 0.5) * 18,
          math.cos(t * 53) * 12 + (_rng.nextDouble() - 0.5) * 18,
        )
            : Offset.zero;
        final pulse = (math.sin(t * 3) + 1) / 2;

        // Heavy darkening during paranoia; intermittent bursts of jumpscare.png
        double dim = 0;
        bool showParanoiaJumpscare = false;
        if (paranoia) {
          final burst = (math.sin(t * 19) * math.cos(t * 29)).abs();
          showParanoiaJumpscare = burst > 0.68 || _rng.nextDouble() < 0.08;
          dim = showParanoiaJumpscare ? 0.35 : 0.78 + (0.14 * pulse);
        } else if (active) {
          dim = (math.sin(t * 40) * math.sin(t * 17)) > 0.8 ? 0.65 : 0.1;
        }

        return Stack(
          fit: StackFit.expand,
          children: [
            Transform.translate(
              offset: shake,
              child: Transform.scale(
                scale: paranoia ? 1.08 : 1.0,
                child: child,
              ),
            ),
            if (active && !paranoia)
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      colors: [
                        Colors.transparent,
                        const Color(0xFF6A0000).withOpacity(0.2),
                      ],
                      stops: const [0.5, 1.0],
                    ),
                  ),
                ),
              ),
            if (paranoia && showParanoiaJumpscare)
              Positioned.fill(
                child: IgnorePointer(
                  child: Opacity(
                    opacity: 0.72,
                    child: Image.asset(
                      'assets/images/jumpscare.png',
                      fit: BoxFit.cover,
                      filterQuality: FilterQuality.none,
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                    ),
                  ),
                ),
              ),
            if (active)
              Positioned.fill(
                child: ColoredBox(
                  color: Colors.black.withOpacity(dim.clamp(0.0, 0.95)),
                ),
              ),
          ],
        );
      },
    );
  }
}