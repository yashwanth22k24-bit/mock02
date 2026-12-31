import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import '../widgets/colorful_background.dart';
import '../widgets/fancy_widgets.dart';
import 'dashboard_screen.dart';

class TeacherLoginScreen extends StatefulWidget {
  const TeacherLoginScreen({super.key});

  @override
  State<TeacherLoginScreen> createState() => _TeacherLoginScreenState();
}

class _TeacherLoginScreenState extends State<TeacherLoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _classCode = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _classCode.dispose();
    super.dispose();
  }

  void _login() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => const DashboardScreen(
          playerName: 'Aarav',
          avatarEmoji: '🦄',
          role: 'teacher',
        ),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ColorfulBackground(
        gradientColors: const [
          Color(0xFFEFFFF4),
          Color(0xFFDFF8EA),
          Color(0xFFE9F7FF),
          Color(0xFFFFF6D8),
        ],
        child: Column(
          children: [
            _TopBar(title: 'Teacher Login', color: const Color(0xFF35B87A)),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF8BE4B8), Color(0xFF4ECF8E)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 5),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF4ECF8E).withValues(alpha: 0.35),
                            blurRadius: 0,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.school_rounded, color: Colors.white, size: 58),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Welcome, Teacher!',
                      style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: AppColors.ink),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Inspire little minds every day',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink.withValues(alpha: 0.7),
                      ),
                    ),
                    const SizedBox(height: 22),
                    FancyCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _FieldLabel(label: 'School Email'),
                          const SizedBox(height: 8),
                          _NiceField(
                            controller: _email,
                            hint: 'teacher@school.com',
                            icon: Icons.email_rounded,
                            accent: const Color(0xFF35B87A),
                            keyboardType: TextInputType.emailAddress,
                          ),
                          const SizedBox(height: 16),
                          const _FieldLabel(label: 'Password'),
                          const SizedBox(height: 8),
                          _NiceField(
                            controller: _password,
                            hint: 'Enter your password',
                            icon: Icons.lock_rounded,
                            accent: const Color(0xFF35B87A),
                            obscure: _obscure,
                            suffix: IconButton(
                              icon: Icon(
                                _obscure ? Icons.visibility_rounded : Icons.visibility_off_rounded,
                                color: const Color(0xFF35B87A),
                              ),
                              onPressed: () => setState(() => _obscure = !_obscure),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const _FieldLabel(label: 'Class Code (optional)'),
                          const SizedBox(height: 8),
                          _NiceField(
                            controller: _classCode,
                            hint: 'e.g. RAINBOW-1',
                            icon: Icons.class_rounded,
                            accent: const Color(0xFF35B87A),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Fancy3DButton(
                      height: 60,
                      gradient: const LinearGradient(colors: [Color(0xFF7BE3B0), Color(0xFF3FCA84)]),
                      onTap: _login,
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Login', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                          SizedBox(width: 10),
                          Icon(Icons.login_rounded, size: 26),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Need a teacher account? Contact your school admin.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  final String title;
  final Color color;
  const _TopBar({required this.title, required this.color});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 20, 0),
        child: Row(
          children: [
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.9),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 6, offset: const Offset(0, 3)),
                  ],
                ),
                child: Icon(Icons.arrow_back_rounded, color: color),
              ),
            ),
            const SizedBox(width: 6),
            Text(
              title,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: color),
            ),
          ],
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String label;
  const _FieldLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.ink),
    );
  }
}

class _NiceField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final Color accent;
  final bool obscure;
  final Widget? suffix;
  final TextInputType? keyboardType;

  const _NiceField({
    required this.controller,
    required this.hint,
    required this.icon,
    required this.accent,
    this.obscure = false,
    this.suffix,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.ink),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: AppColors.ink.withValues(alpha: 0.35), fontWeight: FontWeight.w500),
        filled: true,
        fillColor: accent.withValues(alpha: 0.06),
        prefixIcon: Icon(icon, color: accent),
        suffixIcon: suffix,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: accent.withValues(alpha: 0.25), width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: accent, width: 2.5),
        ),
      ),
    );
  }
}

