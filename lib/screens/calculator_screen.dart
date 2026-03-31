import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme.dart';
import '../widgets/app_bar.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen>
    with SingleTickerProviderStateMixin {
  final _heightController = TextEditingController(text: '175');
  final _massController = TextEditingController(text: '70');
  double? _bmi;
  String _status = '';
  Color _statusColor = AppColors.success;
  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _calculate();
  }

  @override
  void dispose() {
    _animController.dispose();
    _heightController.dispose();
    _massController.dispose();
    super.dispose();
  }

  void _calculate() {
    final height = double.tryParse(_heightController.text);
    final mass = double.tryParse(_massController.text);

    if (height == null || mass == null || height <= 0 || mass <= 0) return;

    final bmi = mass / pow(height / 100, 2);

    String status;
    Color color;

    if (bmi < 18.5) {
      status = 'Underweight';
      color = AppColors.warning;
    } else if (bmi < 25) {
      status = 'Normal Range';
      color = AppColors.success;
    } else if (bmi < 30) {
      status = 'Overweight';
      color = AppColors.warning;
    } else {
      status = 'Obese';
      color = AppColors.danger;
    }

    setState(() {
      _bmi = bmi;
      _status = status;
      _statusColor = color;
    });

    _animController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AtelierAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(
              'WELLNESS METRICS',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Health Atelier',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 4),
            Container(
              width: 48,
              height: 3,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 32),
            _buildInputField(
              label: 'HEIGHT (CM)',
              controller: _heightController,
              hint: '175',
            ),
            const SizedBox(height: 16),
            _buildInputField(
              label: 'MASS (KG)',
              controller: _massController,
              hint: '70',
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _calculate,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Calculate Result'),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 18),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Curator's Insight
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CURATOR\'S INSIGHT',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Maintaining a balanced BMI is an essential part of your architectural health. We recommend a diet rich in Mediterranean whole foods and consistent functional movement to keep your "Atelier" in peak condition.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
            if (_bmi != null) ...[
              const SizedBox(height: 20),
              FadeTransition(
                opacity: _fadeAnim,
                child: _buildResults(),
              ),
            ],
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required String hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(label, style: Theme.of(context).textTheme.labelLarge),
        ),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
          ],
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
          decoration: InputDecoration(hintText: hint),
          onChanged: (_) {},
        ),
      ],
    );
  }

  Widget _buildResults() {
    return Column(
      children: [
        // BMI Value Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CURRENT INDEX',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _bmi!.toStringAsFixed(1),
                    style: TextStyle(
                      fontFamily: 'PlayfairDisplay',
                      fontSize: 56,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                      height: 1,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(
                      'kg/m²',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Status Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: _statusColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _bmi! < 25 && _bmi! >= 18.5
                      ? Icons.check_circle
                      : Icons.info_outline,
                  color: _statusColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'STATUS',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _status,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: _statusColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // BMI Scale
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('UNDER', style: Theme.of(context).textTheme.labelLarge),
                  Text('IDEAL', style: Theme.of(context).textTheme.labelLarge),
                  Text('OVER', style: Theme.of(context).textTheme.labelLarge),
                ],
              ),
              const SizedBox(height: 8),
              Stack(
                alignment: Alignment.centerLeft,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 185,
                          child: Container(height: 8, color: AppColors.warning.withValues(alpha: 0.4)),
                        ),
                        Expanded(
                          flex: 65,
                          child: Container(height: 8, color: AppColors.success),
                        ),
                        Expanded(
                          flex: 50,
                          child: Container(height: 8, color: AppColors.warning.withValues(alpha: 0.6)),
                        ),
                        Expanded(
                          flex: 200,
                          child: Container(height: 8, color: AppColors.danger.withValues(alpha: 0.5)),
                        ),
                      ],
                    ),
                  ),
                  // Indicator
                  Positioned(
                    left: _getBmiIndicatorPosition(),
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.4),
                            blurRadius: 4,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('< 18.5', style: Theme.of(context).textTheme.bodyMedium),
                  Text('18.5–24.9', style: Theme.of(context).textTheme.bodyMedium),
                  Text('≥ 25', style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  double _getBmiIndicatorPosition() {
    if (_bmi == null) return 0;
    // Map BMI 10–40 to 0–(screenWidth - 40 - 12)
    final clampedBmi = _bmi!.clamp(10.0, 40.0);
    final fraction = (clampedBmi - 10) / 30;
    // Width of the bar area - padding - indicator size
    final barWidth = MediaQuery.of(context).size.width - 80;
    return (fraction * barWidth).clamp(0, barWidth - 12);
  }
}