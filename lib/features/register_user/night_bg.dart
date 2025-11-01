import 'package:flutter/material.dart';
import 'dart:math';
class NightBg extends StatefulWidget {
  const NightBg({super.key});

  @override
  State<NightBg> createState() => _NightBgState();
}

class _NightBgState extends State<NightBg> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Offset> _starPositions = [];
  final List<Cloud> _clouds = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _initializeStarPositions();
    _initializeClouds();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    )..repeat();
  }

  void _initializeStarPositions() {
    const starCount = 200; // Increased from 40 to 200
    for (int i = 0; i < starCount; i++) {
      _starPositions.add(Offset(
        _random.nextDouble(),
        _random.nextDouble() * 0.8, // Slightly increased coverage
      ));
    }
  }

  void _initializeClouds() {
    const cloudCount = 8;
    for (int i = 0; i < cloudCount; i++) {
      _clouds.add(Cloud(
        offset: Offset(
          _random.nextDouble() * 1.5 - 0.2, // Some clouds start off-screen
          _random.nextDouble() * 0.6 + 0.1, // Clouds in middle section
        ),
        speed: 0.1 + _random.nextDouble() * 0.2, // Varying speeds
        size: 0.1 + _random.nextDouble() * 0.15, // Varying sizes
        opacity: 0.3 + _random.nextDouble() * 0.4, // Varying opacity
      ));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: _NightPainter(
            progress: _controller.value,
            starPositions: _starPositions,
            clouds: _clouds,
          ),
          child: Container(),
        );
      },
    );
  }
}

class Cloud {
  final Offset offset;
  final double speed;
  final double size;
  final double opacity;

  Cloud({
    required this.offset,
    required this.speed,
    required this.size,
    required this.opacity,
  });
}

class _NightPainter extends CustomPainter {
  final double progress;
  final List<Offset> starPositions;
  final List<Cloud> clouds;

  _NightPainter({
    required this.progress,
    required this.starPositions,
    required this.clouds,
  });

  @override
  void paint(Canvas canvas, Size size) {
    _drawBackground(canvas, size);
    _drawMoon(canvas, size);
    _drawStars(canvas, size);
    _drawClouds(canvas, size);
    _drawShootingStars(canvas, size);
  }

  void _drawBackground(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF0A0A2A), // Darker blue at top
          Color(0xFF1A1A4A), // Darker blue at bottom
        ],
      ).createShader(rect);
    canvas.drawRect(rect, paint);
  }

  void _drawMoon(Canvas canvas, Size size) {
    final moonCenter = Offset(size.width * 0.8, size.height * 0.2);
    final moonRadius = size.width * 0.12;

    // Draw moon glow (slightly toned down for darker background)
    final glowPaint = Paint()
      ..color = Colors.yellow.shade100.withOpacity(0.12)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, moonRadius * 2.5);
    canvas.drawCircle(moonCenter, moonRadius * 1.5, glowPaint);

    // Draw main moon (rotated 180 degrees)
    canvas.save();
    canvas.translate(moonCenter.dx, moonCenter.dy);
    canvas.rotate(pi);

    final moonPaint = Paint()..color = Colors.yellow.shade100.withOpacity(0.85);
    canvas.drawCircle(Offset.zero, moonRadius, moonPaint);

    // Draw crescent shadow
    final crescentPaint = Paint()..color = Color(0xFF0A0A2A).withOpacity(0.8);
    canvas.drawCircle(
      Offset(moonRadius * 0.3, moonRadius * 0.2),
      moonRadius * 0.8,
      crescentPaint,
    );

    // Draw craters
    final craterPaint = Paint()..color = Colors.yellow.shade200.withOpacity(0.25);
    const craters = [
      Offset(0.3, -0.2),
      Offset(-0.2, 0.1),
      Offset(0.1, 0.3),
    ];
    const craterRadii = [0.18, 0.11, 0.07];

    for (int i = 0; i < craters.length; i++) {
      canvas.drawCircle(
        craters[i] * moonRadius,
        craterRadii[i] * moonRadius,
        craterPaint,
      );
    }
    canvas.restore();
  }

  void _drawStars(Canvas canvas, Size size) {
    for (int i = 0; i < starPositions.length; i++) {
      final pos = starPositions[i];
      final twinkle = 0.5 + 0.5 * sin(progress * 2 * pi + i * 0.7);
      final Random _random = Random();
      // Create stars of varying sizes and brightness
      final starSize = 0.5 + _random.nextDouble() * 2.0;
      final brightness = 0.3 + _random.nextDouble() * 0.7;

      final starPaint = Paint()..color = Colors.white.withOpacity(twinkle * brightness);
      canvas.drawCircle(
        Offset(pos.dx * size.width, pos.dy * size.height),
        starSize * (0.8 + twinkle * 0.4),
        starPaint,
      );
    }
  }

  void _drawClouds(Canvas canvas, Size size) {
    for (final cloud in clouds) {
      final cloudX = (cloud.offset.dx + progress * cloud.speed) % 1.5;
      final cloudY = cloud.offset.dy;

      final cloudPaint = Paint()
        ..color = Colors.white.withOpacity(cloud.opacity)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 15.0);

      final cloudWidth = size.width * cloud.size;
      final cloudHeight = cloudWidth * 0.6;
      final center = Offset(cloudX * size.width, cloudY * size.height);

      // Draw cloud as overlapping circles
      final circles = [
        Offset(center.dx - cloudWidth * 0.3, center.dy),
        Offset(center.dx, center.dy - cloudHeight * 0.2),
        Offset(center.dx + cloudWidth * 0.3, center.dy),
        Offset(center.dx - cloudWidth * 0.15, center.dy - cloudHeight * 0.1),
        Offset(center.dx + cloudWidth * 0.15, center.dy - cloudHeight * 0.1),
      ];

      for (final circlePos in circles) {
        canvas.drawCircle(circlePos, cloudWidth * 0.25, cloudPaint);
      }
    }
  }

  void _drawShootingStars(Canvas canvas, Size size) {
    const shootingStarCount = 4;
    for (int i = 0; i < shootingStarCount; i++) {
      final localProgress = (progress + i * 0.25) % 1.0;
      if (localProgress > 0.15 && localProgress < 0.55) {
        final t = (localProgress - 0.15) / 0.4;
        final startX = size.width * (0.1 + 0.2 * i);
        final startY = size.height * (0.1 + 0.15 * i);
        final endX = startX + size.width * 0.5;
        final endY = startY + size.height * 0.3;
        final x = startX + (endX - startX) * t;
        final y = startY + (endY - startY) * t;

        // Draw trail
        final starPaint = Paint()
          ..shader = LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Colors.white.withOpacity(0.0),
              Colors.white.withOpacity(0.8), // Brighter against dark background
              Colors.white.withOpacity(0.0),
            ],
          ).createShader(Rect.fromLTWH(x - 30, y - 2, 60, 4));

        canvas.save();
        canvas.translate(x, y);
        canvas.rotate(0.3 + 0.1 * i);
        canvas.drawRect(Rect.fromLTWH(-30, -2, 60, 4), starPaint);
        canvas.restore();

        // Draw head
        final headPaint = Paint()..color = Colors.white.withOpacity(0.95);
        canvas.drawCircle(Offset(x, y), 2.5 + 1.5 * t, headPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _NightPainter oldDelegate) =>
      oldDelegate.progress != progress ||
          oldDelegate.starPositions != starPositions ||
          oldDelegate.clouds != clouds;
}