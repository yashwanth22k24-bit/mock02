import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import '../widgets/colorful_background.dart';
import '../widgets/fancy_widgets.dart';
import 'dashboard_screen.dart';

class ChildLoginScreen extends StatefulWidget {
  const ChildLoginScreen({super.key});

  @override
  State<ChildLoginScreen> createState() => _ChildLoginScreenState();
}

class _ChildLoginScreenState extends State<ChildLoginScreen> {
  final _nameController = TextEditingController(text: 'Aarav');
  String? _selectedAvatar;

  final _avatars = const ['🦁', '🐼', '🦄', '🐰', '🦊', '🐸'];

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _go() {
    final name = _nameController.text.trim().isEmpty ? 'Friend' : _nameController.text.trim();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => DashboardScreen(
          playerName: name,
          avatarEmoji: _selectedAvatar ?? '🦄',
          role: 'child',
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
          Color(0xFFFFF0F6),
          Color(0xFFFFE3EE),
          Color(0xFFFFF6D8),
          Color(0xFFDFF7FF),
        ],
        child: Column(
          children: [
            _TopBar(title: 'Kid Login', color: AppColors.coral),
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
                          colors: [Color(0xFFFFB3C9), Color(0xFFFF7FA5)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 5),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.coral.withValues(alpha: 0.4),
                            blurRadius: 0,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.face_rounded, color: Colors.white, size: 60),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Hello, Superstar!",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "What's your name?",
                      style: TextStyle(
                        fontSize: 16,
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
                          const Text(
                            'My Name',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: AppColors.ink,
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _nameController,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Type your name...',
                              hintStyle: TextStyle(
                                color: AppColors.ink.withValues(alpha: 0.35),
                                fontWeight: FontWeight.w600,
                              ),
                              filled: true,
                              fillColor: const Color(0xFFFFF6FA),
                              prefixIcon: const Icon(Icons.edit_rounded, color: AppColors.coral),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(18),
                                borderSide: const BorderSide(color: Color(0xFFFFD6E5), width: 2),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(18),
                                borderSide: const BorderSide(color: AppColors.coral, width: 2.5),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            'Pick your buddy',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: AppColors.ink,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: _avatars.map((a) {
                              final selected = _selectedAvatar == a;
                              return GestureDetector(
                                onTap: () => setState(() => _selectedAvatar = a),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: selected ? const Color(0xFFFFE8F0) : const Color(0xFFF9F5FF),
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(
                                      color: selected ? AppColors.coral : const Color(0xFFEDE7F6),
                                      width: selected ? 3 : 2,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: selected
                                            ? AppColors.coral.withValues(alpha: 0.25)
                                            : Colors.black.withValues(alpha: 0.05),
                                        blurRadius: 0,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                    child: Text(a, style: const TextStyle(fontSize: 28)),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 26),
                    Fancy3DButton(
                      height: 62,
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFF9FBA), Color(0xFFFF6B8A)],
                      ),
                      onTap: _go,
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("Let's Play!", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                          SizedBox(width: 10),
                          Icon(Icons.play_circle_fill_rounded, size: 28),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'No password needed for kids 😊',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink.withValues(alpha: 0.55),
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
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

