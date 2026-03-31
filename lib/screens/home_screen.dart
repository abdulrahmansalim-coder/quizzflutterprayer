import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/app_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AtelierAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeroBanner(context),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text('QUICK ACCESS', style: Theme.of(context).textTheme.labelLarge),
                  const SizedBox(height: 16),
                  _buildQuickAccessGrid(),
                  const SizedBox(height: 32),
                  _buildFeaturedCard(context),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 260,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryDark, AppColors.primary, Color(0xFF2A7A79)],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _HeroPatternPainter())),
          Positioned(
            right: -30, top: -30,
            child: Container(width: 180, height: 180,
              decoration: BoxDecoration(shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.05))),
          ),
          Positioned(
            right: 40, bottom: -20,
            child: Container(width: 100, height: 100,
              decoration: BoxDecoration(shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.07))),
          ),
          Positioned(
            right: 24, top: 40,
            child: Container(width: 80, height: 80,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
              ),
              child: const Icon(Icons.design_services, color: Colors.white, size: 36),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 40, 120, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                  ),
                  child: const Text('WELCOME BACK',
                    style: TextStyle(color: Colors.white, fontSize: 10,
                      fontWeight: FontWeight.w700, letterSpacing: 1.5)),
                ),
                const SizedBox(height: 12),
                const Text('The Digital\nAtelier',
                  style: TextStyle(color: Colors.white, fontSize: 34,
                    fontWeight: FontWeight.w800, height: 1.1, letterSpacing: -0.5)),
                const SizedBox(height: 10),
                Text('Curated digital experiences & bespoke technical solutions.',
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.75),
                    fontSize: 13, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAccessGrid() {
    final items = [
      _QuickCardData(icon: Icons.calculate_outlined, label: 'Health\nAtelier', subtitle: 'BMI Calculator', color: AppColors.primary),
      _QuickCardData(icon: Icons.access_time_outlined, label: 'Prayer\nTimes', subtitle: 'Daily Schedule', color: const Color(0xFF2D6A6A)),
      _QuickCardData(icon: Icons.grid_view_outlined, label: 'Portfolio\n2024', subtitle: 'View Works', color: const Color(0xFF1A4A4A)),
      _QuickCardData(icon: Icons.person_outline, label: 'My\nProfile', subtitle: 'Settings', color: const Color(0xFF3D7878)),
    ];
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.3,
      children: items.map(_buildQuickCard).toList(),
    );
  }

  Widget _buildQuickCard(_QuickCardData item) {
    return Container(
      decoration: BoxDecoration(color: item.color, borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          Positioned(right: -15, bottom: -15,
            child: Container(width: 70, height: 70,
              decoration: BoxDecoration(shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.08)))),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(width: 36, height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8)),
                  child: Icon(item.icon, color: Colors.white, size: 20)),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(item.label,
                    style: const TextStyle(color: Colors.white, fontSize: 14,
                      fontWeight: FontWeight.w700, height: 1.3)),
                  const SizedBox(height: 2),
                  Text(item.subtitle,
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.65),
                      fontSize: 11, fontWeight: FontWeight.w500)),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedCard(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          Positioned(right: -40, top: -40,
            child: Container(width: 160, height: 160,
              decoration: BoxDecoration(shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.06)))),
          Positioned(right: 20, bottom: -30,
            child: Container(width: 100, height: 100,
              decoration: BoxDecoration(shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.06)))),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("CURATOR'S NOTE",
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.5)),
                const SizedBox(height: 12),
                const Text('Start a\ncollaboration',
                  style: TextStyle(color: Colors.white, fontSize: 24,
                    fontWeight: FontWeight.w700, height: 1.2)),
                const SizedBox(height: 8),
                Text('Have a project that requires Atelier-level precision and bespoke digital craftsmanship?',
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.75),
                    fontSize: 13, height: 1.5)),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                  ),
                  child: const Text('Contact the Curator →',
                    style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickCardData {
  final IconData icon;
  final String label;
  final String subtitle;
  final Color color;
  const _QuickCardData({required this.icon, required this.label, required this.subtitle, required this.color});
}

class _HeroPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.04)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    const spacing = 40.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
    final accentPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.05)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    for (double i = -size.height; i < size.width; i += 60) {
      canvas.drawLine(Offset(i, 0), Offset(i + size.height, size.height), accentPaint);
    }
  }
  @override
  bool shouldRepaint(_) => false;
}