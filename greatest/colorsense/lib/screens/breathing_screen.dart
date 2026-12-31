import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../models/progress_store.dart';
import '../models/sound_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/fancy_widgets.dart';
import '../widgets/sound_controls_bar.dart';

enum BreathingMode { balloon, flower, ocean }

class BreathingScreen extends StatefulWidget {
  const BreathingScreen({super.key});

  @override
  State<BreathingScreen> createState() => _BreathingScreenState();
}

class _BreathingScreenState extends State<BreathingScreen>
    with TickerProviderStateMixin {
  BreathingMode _mode = BreathingMode.balloon;
  bool _running = false;
  int _completedCycles = 0;

  late final AnimationController _breathController;
  late final AnimationController _natureController;

  @override
  void initState() {
    super.initState();
    // 10s cycle: 0..0.4 inhale (4s), 0.4..0.6 hold (2s), 0.6..1.0 exhale (4s)
    _breathController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed && _running) {
          setState(() => _completedCycles += 1);
          ProgressStore.instance.addPoints(5);
          _breathController.forward(from: 0);
        }
      });

    _natureController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    SoundController.instance.stopNatureSound();
    _breathController.dispose();
    _natureController.dispose();
    super.dispose();
  }

  void _toggleRunning() {
    setState(() {
      _running = !_running;
      if (_running) {
        _breathController.forward(from: _breathController.value);
        SoundController.instance.startNatureSound(_mode.name);
      } else {
        _breathController.stop();
        SoundController.instance.stopNatureSound();
      }
    });
  }

  void _selectMode(BreathingMode mode) {
    SoundController.instance.playTapSfx();
    SoundController.instance.stopNatureSound();
    setState(() {
      _mode = mode;
      _running = false;
      _breathController.reset();
    });
  }

  double get _breathScale {
    final t = _breathController.value;
    if (t < 0.4) {
      return Curves.easeInOut.transform(t / 0.4);
    } else if (t < 0.6) {
      return 1.0;
    } else {
      return 1.0 - Curves.easeInOut.transform((t - 0.6) / 0.4);
    }
  }

  String get _phaseLabel {
    if (!_running && _breathController.value == 0) {
      return 'Tap Start to Breathe';
    }
    final t = _breathController.value;
    if (t < 0.4) return 'Breathe In...';
    if (t < 0.6) return 'Hold Gently...';
    return 'Breathe Out...';
  }

  List<Color> get _bgColors => switch (_mode) {
        BreathingMode.balloon => const [
            Color(0xFF8EDBFF),
            Color(0xFFCDEFFF),
            Color(0xFFFFF5D6),
          ],
        BreathingMode.flower => const [
            Color(0xFFC8F7DC),
            Color(0xFFE9FBE5),
            Color(0xFFFFF6D1),
          ],
        BreathingMode.ocean => const [
            Color(0xFF7BDFF2),
            Color(0xFFB2F0FB),
            Color(0xFFDFF9FF),
          ],
      };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: _bgColors,
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _natureController,
                builder: (context, _) => CustomPaint(
                  painter: _NatureBackgroundPainter(
                    mode: _mode,
                    progress: _natureController.value,
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  _buildTopBar(context),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                    child: _buildModeSelector(),
                  ),
                  Expanded(
                    child: AnimatedBuilder(
                      animation: _breathController,
                      builder: (context, _) {
                        final scale = _breathScale;
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildBreathingVisual(scale),
                            const SizedBox(height: 24),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.9),
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Text(
                                _phaseLabel,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.ink,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Calm cycles completed: $_completedCycles',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: AppColors.ink.withValues(alpha: 0.72),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                    child: Fancy3DButton(
                      onTap: _toggleRunning,
                      gradient: LinearGradient(
                        colors: _running
                            ? const [Color(0xFFFF9A8B), Color(0xFFFF6A88)]
                            : const [Color(0xFF7BE3B0), Color(0xFF43C98A)],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _running ? Icons.pause_rounded : Icons.play_arrow_rounded,
                            color: Colors.white,
                            size: 28,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            _running ? 'Pause Breathing' : 'Start Breathing',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.92),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const Icon(Icons.arrow_back_rounded, color: AppColors.deepPurple),
            ),
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Calm Breathing',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  'Balloon, Flower & Ocean relaxation',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.deepPurple,
                  ),
                ),
              ],
            ),
          ),
          const SoundMuteButton(),
        ],
      ),
    );
  }

  Widget _buildModeSelector() {
    Widget chip(BreathingMode mode, String label, String emoji) {
      final selected = _mode == mode;
      return Expanded(
        child: GestureDetector(
          onTap: () => _selectMode(mode),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: selected ? AppColors.deepPurple : Colors.white.withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Column(
              children: [
                Text(emoji, style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 2),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                    color: selected ? Colors.white : AppColors.ink,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        chip(BreathingMode.balloon, 'Balloon', '🎈'),
        const SizedBox(width: 10),
        chip(BreathingMode.flower, 'Flower', '🌸'),
        const SizedBox(width: 10),
        chip(BreathingMode.ocean, 'Ocean', '🌊'),
      ],
    );
  }

  Widget _buildBreathingVisual(double scale) {
    final size = 120.0 + (scale * 90.0);
    return switch (_mode) {
      BreathingMode.balloon => Column(
          children: [
            Container(
              width: size,
              height: size * 1.12,
              decoration: BoxDecoration(
                gradient: const RadialGradient(
                  center: Alignment(-0.3, -0.3),
                  colors: [Color(0xFFFFB6C9), Color(0xFFFF6B8A)],
                ),
                borderRadius: BorderRadius.circular(size),
                border: Border.all(color: Colors.white, width: 4),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF6B8A).withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Center(
                child: Text('🎈', style: TextStyle(fontSize: 42)),
              ),
            ),
            Container(
              width: 3,
              height: 44,
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ],
        ),
      BreathingMode.flower => SizedBox(
          width: 230,
          height: 230,
          child: Center(
            child: Transform.scale(
              scale: 0.65 + (scale * 0.5),
              child: Transform.rotate(
                angle: scale * 0.35,
                child: Container(
                  width: 170,
                  height: 170,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const RadialGradient(
                      colors: [Color(0xFFFFF3B0), Color(0xFFFFA9D0)],
                    ),
                    border: Border.all(color: Colors.white, width: 5),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFF8FB7).withValues(alpha: 0.35),
                        blurRadius: 22,
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text('🌸', style: TextStyle(fontSize: 72)),
                  ),
                ),
              ),
            ),
          ),
        ),
      BreathingMode.ocean => SizedBox(
          width: 230,
          height: 230,
          child: Center(
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF7DD3FC), Color(0xFF0284C7)],
                ),
                border: Border.all(color: Colors.white, width: 5),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0284C7).withValues(alpha: 0.25),
                    blurRadius: 24,
                  ),
                ],
              ),
              child: const Center(
                child: Text('🌊', style: TextStyle(fontSize: 54)),
              ),
            ),
          ),
        ),
    };
  }
}

class _NatureBackgroundPainter extends CustomPainter {
  final BreathingMode mode;
  final double progress;

  _NatureBackgroundPainter({required this.mode, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final phase = progress * math.pi * 2;
    if (mode == BreathingMode.ocean) {
      for (int i = 0; i < 3; i++) {
        final paint = Paint()
          ..color = Colors.white.withValues(alpha: 0.22 + (i * 0.08));
        final path = Path();
        final baseY = size.height * (0.72 + i * 0.08);
        path.moveTo(0, size.height);
        path.lineTo(0, baseY);
        for (double x = 0; x <= size.width; x += 20) {
          final y = baseY + math.sin((x / 60) + phase + i) * 14;
          path.lineTo(x, y);
        }
        path.lineTo(size.width, size.height);
        path.close();
        canvas.drawPath(path, paint);
      }
    } else if (mode == BreathingMode.flower) {
      final petalPaint = Paint()..color = Colors.white.withValues(alpha: 0.4);
      for (int i = 0; i < 8; i++) {
        final x = ((i * 57 + progress * size.width) % size.width);
        final y = ((i * 93 + progress * 140) % (size.height * 0.8));
        canvas.drawCircle(Offset(x, y), 6 + (i % 3) * 2, petalPaint);
      }
    } else {
      final cloudPaint = Paint()..color = Colors.white.withValues(alpha: 0.45);
      for (int i = 0; i < 4; i++) {
        final x = ((i * 110 + progress * size.width * 0.4) % (size.width + 80)) - 40;
        final y = size.height * (0.2 + i * 0.14);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset(x, y), width: 90, height: 34),
            const Radius.circular(20),
          ),
          cloudPaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _NatureBackgroundPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.mode != mode;
}
