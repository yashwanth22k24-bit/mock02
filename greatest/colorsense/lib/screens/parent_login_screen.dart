import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import '../widgets/colorful_background.dart';
import '../widgets/fancy_widgets.dart';
import 'dashboard_screen.dart';

class ParentLoginScreen extends StatefulWidget {
  const ParentLoginScreen({super.key});

  @override
  State<ParentLoginScreen> createState() => _ParentLoginScreenState();
}

class _ParentLoginScreenState extends State<ParentLoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _login() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => const DashboardScreen(
          playerName: 'Aarav',
          avatarEmoji: '🦄',
          role: 'parent',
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
          Color(0xFFEAF4FF),
          Color(0xFFDDEBFF),
          Color(0xFFEDE4FF),
          Color(0xFFFFF2D9),
        ],
        child: Column(
          children: [
            _LoginTopBar(title: 'Parent Login', color: AppColors.ocean),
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
                          colors: [Color(0xFFAED4FF), Color(0xFF6AA9FF)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 5),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.ocean.withValues(alpha: 0.35),
                            blurRadius: 0,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.family_restroom_rounded, color: Colors.white, size: 58),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Welcome, Parent!',
                      style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: AppColors.ink),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Track your child's colorful journey",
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
                          const _FieldLabel(label: 'Email Address'),
                          const SizedBox(height: 8),
                          _NiceField(
                            controller: _email,
                            hint: 'parent@example.com',
                            icon: Icons.email_rounded,
                            accent: AppColors.ocean,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          const SizedBox(height: 16),
                          const _FieldLabel(label: 'Password'),
                          const SizedBox(height: 8),
                          _NiceField(
                            controller: _password,
                            hint: 'Enter your password',
                            icon: Icons.lock_rounded,
                            accent: AppColors.ocean,
                            obscure: _obscure,
                            suffix: IconButton(
                              icon: Icon(
                                _obscure ? Icons.visibility_rounded : Icons.visibility_off_rounded,
                                color: AppColors.ocean,
                              ),
                              onPressed: () => setState(() => _obscure = !_obscure),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {},
                              child: const Text(
                                'Forgot password?',
                                style: TextStyle(color: AppColors.ocean, fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Fancy3DButton(
                      height: 60,
                      gradient: const LinearGradient(colors: [Color(0xFF8EC5FF), Color(0xFF5A9CFF)]),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "New here? ",
                          style: TextStyle(color: AppColors.ink.withValues(alpha: 0.7), fontWeight: FontWeight.w600),
                        ),
                        const Text(
                          'Create an account',
                          style: TextStyle(color: AppColors.ocean, fontWeight: FontWeight.w800),
                        ),
                      ],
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

class _LoginTopBar extends StatelessWidget {
  final String title;
  final Color color;
  const _LoginTopBar({required this.title, required this.color});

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
            Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: color)),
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
    return Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.ink));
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

