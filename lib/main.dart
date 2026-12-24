
import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(const FF2025());
}

class FF2025 extends StatelessWidget {
  const FF2025({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GameWidget(game: AronGame()),
    );
  }
}

class AronGame extends FlameGame {
  late Player player;

  @override
  Color backgroundColor() => const Color(0xFF527D43);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    add(
      RectangleComponent(
        position: Vector2(0, size.y * 0.65),
        size: Vector2(size.x, size.y * 0.35),
        paint: Paint()..color = const Color(0xFFB99A67),
      ),
    );

    player = Player(
      position: Vector2(size.x / 2, size.y / 2),
    );

    add(player);
  }
}

class Player extends PositionComponent
    with DragCallbacks {
  Player({required super.position})
      : super(size: Vector2(45, 65), anchor: Anchor.center);

  Vector2 movement = Vector2.zero();

  @override
  void render(Canvas canvas) {
    final body = Paint()..color = Colors.blue;
    final head = Paint()..color = Colors.orange;

    canvas.drawCircle(
      const Offset(22, 12),
      11,
      head,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(8, 25, 29, 36),
        const Radius.circular(8),
      ),
      body,
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
    position += movement * 180 * dt;
  }

  @override
  void onDragUpdate(DragUpdateEvent event) {
    movement = event.localDelta.normalized();
  }

  @override
  void onDragEnd(DragEndEvent event) {
    movement = Vector2.zero();
  }
}
