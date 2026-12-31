import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import '../widgets/colorful_background.dart';
import '../widgets/rainbow_buddy.dart';
import 'child_login_screen.dart';
import 'parent_login_screen.dart';
import 'teacher_login_screen.dart';

class LoginSelectScreen extends StatefulWidget {
  const LoginSelectScreen({super.key});

  @override
  State<LoginSelectScreen> createState() => _LoginSelectScreenState();
}

class _LoginSelectScreenState extends State<LoginSelectScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _animatedItem(int index, Widget child) {
    final start = (index * 0.12).clamp(0.0, 0.7);
    final end = (start + 0.45).clamp(0.0, 1.0);
    final anim = CurvedAnimation(
      parent: _controller,
      curve: Interval(start, end, curve: Curves.easeOutBack),
    );
    return AnimatedBuilder(
      animation: anim,
      builder: (context, c) {
        final v = anim.value.clamp(0.0, 1.0);
        return Opacity(
          opacity: v,
          child: Transform.translate(
            offset: Offset(0, (1 - v) * 40),
            child: c,
          ),
        );
      },
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ColorfulBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              const SizedBox(height: 10),
              _animatedItem(
                0,
                Column(
                  children: [
                    const RainbowBuddy(size: 130, smiling: true),
                    const SizedBox(height: 8),
                    const Text(
                      'Who is playing today?',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color: AppColors.ink,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Pick your profile to start the fun!',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink.withValues(alpha: 0.7),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              _animatedItem(
                1,
                _RoleCard(
                  title: "I'm a Kid!",
                  subtitle: 'Play games and learn colors',
                  emoji: '🎨',
                  icon: Icons.child_care_rounded,
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF8FB1), Color(0xFFFF6B8A)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  accent: const Color(0xFFFFE4EC),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ChildLoginScreen()),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              _animatedItem(
                2,
                _RoleCard(
                  title: "I'm a Parent",
                  subtitle: "See your child's progress",
                  emoji: '💜',
                  icon: Icons.favorite_rounded,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF8EC5FF), Color(0xFF6AA9FF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  accent: const Color(0xFFE3F0FF),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ParentLoginScreen()),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              _animatedItem(
                3,
                _RoleCard(
                  title: "I'm a Teacher",
                  subtitle: 'Guide and inspire learners',
                  emoji: '📚',
                  icon: Icons.school_rounded,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7BE3B0), Color(0xFF4ECF8E)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  accent: const Color(0xFFE2F9EE),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TeacherLoginScreen()),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              _animatedItem(
                4,
                Text(
                  'Made with love for little learners 🌈',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink.withValues(alpha: 0.55),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String emoji;
  final IconData icon;
  final Gradient gradient;
  final Color accent;
  final VoidCallback onTap;

  const _RoleCard({
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.icon,
    required this.gradient,
    required this.accent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [accent, Colors.white],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    gradient: gradient,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        blurRadius: 0,
                        offset: const Offset(0, 5),
                      ),
                    ],
                    border: Border.all(color: Colors.white, width: 3),
                  ),
                  child: Icon(icon, color: Colors.white, size: 38),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              title,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                color: AppColors.ink,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(emoji, style: const TextStyle(fontSize: 20)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.ink.withValues(alpha: 0.65),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFFEFE7FF), width: 2),
                  ),
                  child: const Icon(Icons.arrow_forward_rounded, color: AppColors.deepPurple),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

