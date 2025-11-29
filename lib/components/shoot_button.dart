import 'dart:async';

import 'package:cosmic_havoc/my_game.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';

class ShootButton extends SpriteComponent
    with HasGameReference<MyGame>, TapCallbacks {
  ShootButton() : super(size: Vector2.all(80));

  @override
  FutureOr<void> onLoad() async {
    sprite = await game.loadSprite('shoot_button.png');

    return super.onLoad();
  }

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);

    game.player.startShooting(); // Começa a atirar ao tocar
  }

  @override
  void onTapUp(TapUpEvent event) {
    super.onTapUp(event);

    game.player.stopShooting(); // Para de atirar ao soltar
  }

  @override
  void onTapCancel(TapCancelEvent event) {
    super.onTapCancel(event);

    game.player.stopShooting(); // Para se o toque for cancelado
  }
}