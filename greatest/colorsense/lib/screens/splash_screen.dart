import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import '../widgets/colorful_background.dart';
import '../widgets/rainbow_buddy.dart';
import 'login_select_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late final AnimationController _mainController;
  late final AnimationController _floatController;
  late final AnimationController _pulseController;

  late final Animation<double> _buddyScale;
  late final Animation<double> _buddySlide;
  late final Animation<double> _titleOpacity;
  late final Animation<double> _titleSlide;
  late final Animation<double> _taglineOpacity;
  late final Animation<double> _float;
  late final Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    _buddyScale = CurvedAnimation(
      parent: _mainController,
      curve: const Interval(0.0, 0.55, curve: Curves.elasticOut),
    );
    _buddySlide = Tween<double>(begin: 80, end: 0).animate(CurvedAnimation(
      parent: _mainController,
      curve: const Interval(0.0, 0.55, curve: Curves.easeOutCubic),
    ));
    _titleOpacity = CurvedAnimation(
      parent: _mainController,
      curve: const Interval(0.35, 0.7, curve: Curves.easeOut),
    );
    _titleSlide = Tween<double>(begin: 30, end: 0).animate(CurvedAnimation(
      parent: _mainController,
      curve: const Interval(0.35, 0.75, curve: Curves.easeOut),
    ));
    _taglineOpacity = CurvedAnimation(
      parent: _mainController,
      curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
    );
    _float = Tween<double>(begin: -8, end: 8).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );
    _pulse = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _mainController.forward();

    Future.delayed(const Duration(milliseconds: 3400), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 800),
          pageBuilder: (context, animation, secondaryAnimation) => FadeTransition(
            opacity: animation,
            child: const LoginSelectScreen(),
          ),
        ),
      );
    });
  }

  @override
  void dispose() {
    _mainController.dispose();
    _floatController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ColorfulBackground(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 3),
                // Floating buddy
                AnimatedBuilder(
                  animation: Listenable.merge([_mainController, _floatController]),
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, _buddySlide.value + _float.value),
                      child: Transform.scale(
                        scale: _buddyScale.value.clamp(0.0, 1.0),
                        child: child,
                      ),
                    );
                  },
                  child: const RainbowBuddy(size: 210, smiling: true, wave: true),
                ),
                const SizedBox(height: 18),
                // App name
                AnimatedBuilder(
                  animation: _mainController,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _titleOpacity.value,
                      child: Transform.translate(
                        offset: Offset(0, _titleSlide.value),
                        child: child,
                      ),
                    );
                  },
                  child: Column(
                    children: [
                      _RainbowTitle(text: 'ColorSense'),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Text(
                          'Learn Colors. Shine Bright!',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.deepPurple,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 26),
                // Welcome message
                AnimatedBuilder(
                  animation: _mainController,
                  builder: (context, child) {
                    return Opacity(opacity: _taglineOpacity.value, child: child);
                  },
                  child: Column(
                    children: [
                      const Text(
                        'Welcome, Little Explorer!',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: AppColors.ink,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Let's play, learn, and discover a world full of colors!",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.ink.withValues(alpha: 0.75),
                          height: 1.4,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const Spacer(flex: 2),
                // Loading dots
                AnimatedBuilder(
                  animation: _pulseController,
                  builder: (context, _) {
                    return Opacity(
                      opacity: 0.6 + (_pulse.value - 0.95) * 4,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (i) {
                          final delay = i * 0.12;
                          final t = (_pulseController.value + delay) % 1.0;
                          final bounce = (math.sin(t * math.pi) * 6);
                          final colors = [
                            AppColors.coral,
                            AppColors.orange,
                            AppColors.sunshine,
                            AppColors.mint,
                            AppColors.ocean,
                          ];
                          return Transform.translate(
                            offset: Offset(0, -bounce),
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 5),
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                color: colors[i],
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 2),
                              ),
                            ),
                          );
                        }),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RainbowTitle extends StatelessWidget {
  final String text;
  const _RainbowTitle({required this.text});

  @override
  Widget build(BuildContext context) {
    const colors = [
      Color(0xFFFF6B6B),
      Color(0xFFFFA94D),
      Color(0xFFFFD84D),
      Color(0xFF6DDC8A),
      Color(0xFF5BC8F5),
      Color(0xFF8B7CF6),
      Color(0xFFF28BC8),
      Color(0xFFFF6B6B),
      Color(0xFFFFA94D),
      Color(0xFFFFD84D),
    ];
    return Stack(
      children: [
        // Shadow/outline
        Text(
          text,
          style: TextStyle(
            fontSize: 52,
            fontWeight: FontWeight.w900,
            letterSpacing: 1,
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 8
              ..color = Colors.white,
          ),
        ),
        // 3D drop shadow
        Transform.translate(
          offset: const Offset(0, 4),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 52,
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
              foreground: Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = 8
                ..color = const Color(0xFF8B6BB8).withValues(alpha: 0.35),
            ),
          ),
        ),
        // Colored letters
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(text.length, (i) {
            return Text(
              text[i],
              style: TextStyle(
                fontSize: 52,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
                color: colors[i % colors.length],
                shadows: const [
                  Shadow(color: Color(0x33000000), offset: Offset(1, 2), blurRadius: 2),
                ],
              ),
            );
          }),
        ),
      ],
    );
  }
}


