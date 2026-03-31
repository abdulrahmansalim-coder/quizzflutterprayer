import 'dart:math';
import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/app_bar.dart';

class PortfolioItem {
  final String title;
  final String description;
  final String tag;
  final Color bgColor;
  final Color accentColor;
  final IconData icon;
  final _PainterType painterType;

  const PortfolioItem({
    required this.title,
    required this.description,
    this.tag = '',
    required this.bgColor,
    required this.accentColor,
    required this.icon,
    required this.painterType,
  });
}

enum _PainterType { analytics, mobile, tactile, ethereal }

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  static const _items = [
    PortfolioItem(
      title: 'Lumina Analytics',
      description: 'Advanced data visualization platform for high-frequency financial markets using architectural design principles.',
      bgColor: Color(0xFF0D2F2E),
      accentColor: Color(0xFF4ECDC4),
      icon: Icons.analytics_outlined,
      painterType: _PainterType.analytics,
    ),
    PortfolioItem(
      title: 'Aeon Mobile',
      description: 'A premium mobile ecosystem for luxury lifestyle management and personalized concierge services.',
      bgColor: Color(0xFF1A1A2E),
      accentColor: Color(0xFF7C83FD),
      icon: Icons.phone_android_outlined,
      painterType: _PainterType.mobile,
    ),
    PortfolioItem(
      title: 'Tactile Hub',
      description: 'Bridging the gap between physical surfaces and digital control through haptic feedback systems.',
      bgColor: Color(0xFF0A1628),
      accentColor: Color(0xFF00D4FF),
      icon: Icons.touch_app_outlined,
      painterType: _PainterType.tactile,
    ),
    PortfolioItem(
      title: 'Ethereal OS',
      description: 'Redefining the desktop experience with a focus on deep work and zero-distraction environments.',
      tag: 'EXPERIMENTAL',
      bgColor: Color(0xFF1A0D2E),
      accentColor: Color(0xFFB98EFF),
      icon: Icons.computer_outlined,
      painterType: _PainterType.ethereal,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AtelierAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('ARCHIVE 2024', style: Theme.of(context).textTheme.labelLarge),
                  const SizedBox(height: 8),
                  Text('Portfolio', style: Theme.of(context).textTheme.displayMedium),
                  const SizedBox(height: 4),
                  Container(width: 48, height: 3,
                    decoration: BoxDecoration(color: AppColors.primary,
                      borderRadius: BorderRadius.circular(2))),
                  const SizedBox(height: 12),
                  Text(
                    'A curated selection of architectural digital experiences and bespoke technical solutions crafted at the Atelier.',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ..._items.map((item) => _buildPortfolioCard(context, item)),
            const SizedBox(height: 24),
            _buildCollaborationCard(context),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildPortfolioCard(BuildContext context, PortfolioItem item) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Visual Preview
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: item.bgColor,
              borderRadius: BorderRadius.circular(16),
            ),
            clipBehavior: Clip.hardEdge,
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _PortfolioPainter(
                      type: item.painterType,
                      accentColor: item.accentColor,
                    ),
                  ),
                ),
                if (item.tag.isNotEmpty)
                  Positioned(
                    top: 16, left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: item.accentColor.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: item.accentColor.withValues(alpha: 0.4)),
                      ),
                      child: Text(item.tag,
                        style: TextStyle(color: item.accentColor, fontSize: 10,
                          fontWeight: FontWeight.w700, letterSpacing: 1)),
                    ),
                  ),
                // Bottom info overlay
                Positioned(
                  bottom: 0, left: 0, right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          item.bgColor.withValues(alpha: 0.95),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 32, height: 32,
                          decoration: BoxDecoration(
                            color: item.accentColor.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: item.accentColor.withValues(alpha: 0.3)),
                          ),
                          child: Icon(item.icon, color: item.accentColor, size: 16),
                        ),
                        const SizedBox(width: 10),
                        Text(item.title,
                          style: const TextStyle(color: Colors.white, fontSize: 15,
                            fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(item.description,
            style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () {},
            child: Row(children: [
              Text('View Details',
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600,
                  color: AppColors.primary)),
              const SizedBox(width: 4),
              const Icon(Icons.arrow_forward, size: 16, color: AppColors.primary),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildCollaborationCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          Positioned(right: -30, top: -30,
            child: Container(width: 120, height: 120,
              decoration: BoxDecoration(shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.06)))),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Start a\ncollaboration',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: Colors.white, height: 1.2)),
              const SizedBox(height: 12),
              Text('Have a project that requires Atelier-level precision and bespoke digital craftsmanship?',
                style: TextStyle(color: Colors.white.withValues(alpha: 0.8),
                  fontSize: 14, height: 1.5)),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white54),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('Contact the Curator',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Custom painters for each portfolio card ──────────────────────────────────

class _PortfolioPainter extends CustomPainter {
  final _PainterType type;
  final Color accentColor;

  _PortfolioPainter({required this.type, required this.accentColor});

  @override
  void paint(Canvas canvas, Size size) {
    switch (type) {
      case _PainterType.analytics:
        _paintAnalytics(canvas, size);
      case _PainterType.mobile:
        _paintMobile(canvas, size);
      case _PainterType.tactile:
        _paintTactile(canvas, size);
      case _PainterType.ethereal:
        _paintEthereal(canvas, size);
    }
  }

  void _paintAnalytics(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = accentColor.withValues(alpha: 0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    // Grid
    for (double x = 0; x < size.width; x += 30) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
    }
    for (double y = 0; y < size.height; y += 30) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }

    // Bar chart
    final barPaint = Paint()..style = PaintingStyle.fill;
    final bars = [0.4, 0.7, 0.5, 0.9, 0.6, 0.8, 0.55, 0.75];
    final barW = size.width / (bars.length * 2);
    for (int i = 0; i < bars.length; i++) {
      final h = size.height * 0.5 * bars[i];
      final x = i * barW * 2 + barW * 0.5;
      final y = size.height * 0.75 - h;
      barPaint.color = accentColor.withValues(alpha: 0.15 + bars[i] * 0.3);
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(x, y, barW * 1.2, h), const Radius.circular(3)),
        barPaint,
      );
    }

    // Line chart overlay
    final chartPaint = Paint()
      ..color = accentColor.withValues(alpha: 0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    final points = [0.5, 0.4, 0.65, 0.45, 0.8, 0.6, 0.75, 0.55, 0.9];
    final path = Path();
    for (int i = 0; i < points.length; i++) {
      final x = i * size.width / (points.length - 1);
      final y = size.height * 0.75 - size.height * 0.5 * points[i];
      if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
    }
    canvas.drawPath(path, chartPaint);

    // Dots on line
    final dotPaint = Paint()..color = accentColor..style = PaintingStyle.fill;
    for (int i = 0; i < points.length; i++) {
      final x = i * size.width / (points.length - 1);
      final y = size.height * 0.75 - size.height * 0.5 * points[i];
      canvas.drawCircle(Offset(x, y), 3, dotPaint);
    }
  }

  void _paintMobile(Canvas canvas, Size size) {
    // Floating circles/orbs
    final orbs = [
      [size.width * 0.2, size.height * 0.3, 60.0, 0.12],
      [size.width * 0.75, size.height * 0.2, 80.0, 0.08],
      [size.width * 0.5, size.height * 0.65, 50.0, 0.1],
      [size.width * 0.85, size.height * 0.7, 40.0, 0.07],
    ];
    for (final o in orbs) {
      final paint = Paint()
        ..color = accentColor.withValues(alpha: o[3])
        ..style = PaintingStyle.fill;
      canvas.drawCircle(Offset(o[0], o[1]), o[2], paint);
    }

    // Phone outline
    final phonePaint = Paint()
      ..color = accentColor.withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final phoneRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(size.width * 0.5, size.height * 0.45), width: 70, height: 110),
      const Radius.circular(12),
    );
    canvas.drawRRect(phoneRect, phonePaint);

    // Screen lines
    final screenLinePaint = Paint()
      ..color = accentColor.withValues(alpha: 0.15)
      ..strokeWidth = 1;
    for (int i = 0; i < 5; i++) {
      final y = size.height * 0.32 + i * 12.0;
      canvas.drawLine(Offset(size.width * 0.35, y), Offset(size.width * 0.65, y), screenLinePaint);
    }

    // Connecting lines
    final linePaint = Paint()
      ..color = accentColor.withValues(alpha: 0.1)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    canvas.drawLine(Offset(size.width * 0.2, size.height * 0.3),
      Offset(size.width * 0.35, size.height * 0.4), linePaint);
    canvas.drawLine(Offset(size.width * 0.75, size.height * 0.2),
      Offset(size.width * 0.65, size.height * 0.35), linePaint);
  }

  void _paintTactile(Canvas canvas, Size size) {
    // Ripple waves from center
    final center = Offset(size.width * 0.5, size.height * 0.45);
    for (int i = 1; i <= 6; i++) {
      final paint = Paint()
        ..color = accentColor.withValues(alpha: 0.04 + (6 - i) * 0.02)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1;
      canvas.drawCircle(center, i * 22.0, paint);
    }

    // Grid of touch points
    final dotPaint = Paint()..style = PaintingStyle.fill;
    for (int row = 0; row < 5; row++) {
      for (int col = 0; col < 7; col++) {
        final x = col * size.width / 6;
        final y = size.height * 0.15 + row * size.height * 0.18;
        final dist = sqrt(pow(x - center.dx, 2) + pow(y - center.dy, 2));
        final alpha = (1.0 - (dist / 150).clamp(0.0, 1.0)) * 0.5;
        dotPaint.color = accentColor.withValues(alpha: alpha.clamp(0.05, 0.5));
        canvas.drawCircle(Offset(x, y), 3, dotPaint);
      }
    }

    // Center glow
    final glowPaint = Paint()
      ..color = accentColor.withValues(alpha: 0.3)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, 8, glowPaint);
    glowPaint.color = accentColor.withValues(alpha: 0.6);
    canvas.drawCircle(center, 4, glowPaint);
  }

  void _paintEthereal(Canvas canvas, Size size) {
    // Flowing gradient blobs
    final blob1 = Paint()
      ..shader = RadialGradient(colors: [
        accentColor.withValues(alpha: 0.3),
        accentColor.withValues(alpha: 0.0),
      ]).createShader(Rect.fromCircle(center: Offset(size.width * 0.3, size.height * 0.4), radius: 90));
    canvas.drawCircle(Offset(size.width * 0.3, size.height * 0.4), 90, blob1);

    final blob2 = Paint()
      ..shader = RadialGradient(colors: [
        const Color(0xFF7C83FD).withValues(alpha: 0.2),
        const Color(0xFF7C83FD).withValues(alpha: 0.0),
      ]).createShader(Rect.fromCircle(center: Offset(size.width * 0.75, size.height * 0.5), radius: 70));
    canvas.drawCircle(Offset(size.width * 0.75, size.height * 0.5), 70, blob2);

    // Horizontal scan lines
    final scanPaint = Paint()
      ..color = accentColor.withValues(alpha: 0.06)
      ..strokeWidth = 1;
    for (double y = 0; y < size.height; y += 6) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), scanPaint);
    }

    // Desktop window outline
    final winPaint = Paint()
      ..color = accentColor.withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(size.width * 0.5, size.height * 0.48), width: 140, height: 90),
        const Radius.circular(6),
      ),
      winPaint,
    );
    // Titlebar
    canvas.drawLine(
      Offset(size.width * 0.5 - 70, size.height * 0.48 - 35),
      Offset(size.width * 0.5 + 70, size.height * 0.48 - 35),
      winPaint,
    );
    // Traffic lights
    for (int i = 0; i < 3; i++) {
      canvas.drawCircle(
        Offset(size.width * 0.5 - 55 + i * 14.0, size.height * 0.48 - 35 + 7),
        3.5,
        Paint()..color = accentColor.withValues(alpha: 0.3 + i * 0.1),
      );
    }
  }

  @override
  bool shouldRepaint(_PortfolioPainter old) =>
      old.type != type || old.accentColor != accentColor;
}