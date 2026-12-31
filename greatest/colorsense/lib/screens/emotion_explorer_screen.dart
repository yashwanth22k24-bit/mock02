import 'package:material_ui/material_ui.dart';
import '../models/emotion.dart';
import '../widgets/emotion_character.dart';
import '../theme/app_theme.dart';

class EmotionExplorerScreen extends StatefulWidget {
  const EmotionExplorerScreen({super.key});

  @override
  State<EmotionExplorerScreen> createState() => _EmotionExplorerScreenState();
}

class _EmotionExplorerScreenState extends State<EmotionExplorerScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController(viewportFraction: 0.82);

  Emotion get _selected => kEmotions[_selectedIndex];

  void _select(int index) {
    setState(() => _selectedIndex = index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final e = _selected;
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.lerp(e.color, Colors.white, 0.55)!,
              Color.lerp(e.color, Colors.white, 0.25)!,
              const Color(0xFFFFF6D8),
              const Color(0xFFDFF4FF),
            ],
            stops: const [0.0, 0.35, 0.7, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // soft blobs
            Positioned(top: -40, right: -30, child: _Blob(size: 180, color: e.color.withValues(alpha: 0.35))),
            Positioned(top: 180, left: -40, child: _Blob(size: 140, color: Colors.white.withValues(alpha: 0.5))),
            Positioned(bottom: 120, right: -20, child: _Blob(size: 160, color: e.color.withValues(alpha: 0.25))),
            SafeArea(
              child: Column(
                children: [
                  _buildHeader(context),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 6),
                          _buildCharacterStage(e),
                          const SizedBox(height: 14),
                          _buildNameBanner(e),
                          const SizedBox(height: 18),
                          _buildSectionLabel('Pick a feeling'),
                          const SizedBox(height: 10),
                          _buildEmotionGrid(),
                          const SizedBox(height: 20),
                          _buildExamplesCard(e),
                          const SizedBox(height: 16),
                          _buildBuddyNote(e),
                          const SizedBox(height: 10),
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

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 0),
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
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 6, offset: const Offset(0, 3))],
              ),
              child: const Icon(Icons.arrow_back_rounded, color: AppColors.deepPurple),
            ),
          ),
          const SizedBox(width: 6),
          const Expanded(
            child: Text(
              'Emotion Explorer',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.ink),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: const Text('12 feelings', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.deepPurple, fontSize: 13)),
          ),
        ],
      ),
    );
  }

  Widget _buildCharacterStage(Emotion e) {
    return SizedBox(
      height: 300,
      child: PageView.builder(
        controller: _pageController,
        itemCount: kEmotions.length,
        onPageChanged: (i) => setState(() => _selectedIndex = i),
        itemBuilder: (context, index) {
          final emotion = kEmotions[index];
          final isActive = index == _selectedIndex;
          return AnimatedScale(
            scale: isActive ? 1.0 : 0.82,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
            child: AnimatedOpacity(
              opacity: isActive ? 1.0 : 0.55,
              duration: const Duration(milliseconds: 300),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _Floating(
                      active: isActive,
                      child: EmotionCharacter(emotion: emotion, size: 190),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Colors.white, width: 2),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 8, offset: const Offset(0, 4)),
                        ],
                      ),
                      child: Text(
                        emotion.tagline,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: emotion.darkColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNameBanner(Emotion e) {
    return Center(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: FadeTransition(opacity: anim, child: child)),
        child: Container(
          key: ValueKey(e.name),
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [e.color, e.darkColor], begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white, width: 3),
            boxShadow: [
              BoxShadow(color: e.darkColor.withValues(alpha: 0.4), blurRadius: 0, offset: const Offset(0, 5)),
              BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 10, offset: const Offset(0, 6)),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(e.emoji, style: const TextStyle(fontSize: 28)),
              const SizedBox(width: 10),
              Text(
                e.name,
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        text,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.ink),
      ),
    );
  }

  Widget _buildEmotionGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: kEmotions.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.85,
        ),
        itemBuilder: (context, index) {
          final emotion = kEmotions[index];
          final selected = index == _selectedIndex;
          return GestureDetector(
            onTap: () => _select(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                color: selected ? emotion.color : Colors.white.withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: selected ? emotion.darkColor : Colors.white,
                  width: selected ? 3 : 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: selected ? emotion.darkColor.withValues(alpha: 0.35) : Colors.black.withValues(alpha: 0.06),
                    blurRadius: selected ? 0 : 6,
                    offset: Offset(0, selected ? 4 : 3),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(emotion.emoji, style: TextStyle(fontSize: selected ? 30 : 26)),
                  const SizedBox(height: 4),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        emotion.name,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: selected ? Colors.white : AppColors.ink.withValues(alpha: 0.8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildExamplesCard(Emotion e) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: Container(
          key: ValueKey(e.name),
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.96),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: Colors.white, width: 3),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 14, offset: const Offset(0, 6)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: e.color.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(child: Text(e.emoji, style: const TextStyle(fontSize: 24))),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'When might you feel ${e.name.toLowerCase()}?',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.ink),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              for (int i = 0; i < e.examples.length; i++) ...[
                _ExampleRow(color: e.darkColor, text: e.examples[i], index: i),
                if (i != e.examples.length - 1) const SizedBox(height: 10),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBuddyNote(Emotion e) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: Container(
          key: ValueKey('note-${e.name}'),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color.lerp(e.color, Colors.white, 0.55)!, Color.lerp(e.color, Colors.white, 0.75)!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white, width: 3),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 4))],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('🌈', style: TextStyle(fontSize: 30)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Buddy says...',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: e.darkColor),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      e.buddyMessage,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.8), height: 1.4),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExampleRow extends StatelessWidget {
  final Color color;
  final String text;
  final int index;
  const _ExampleRow({required this.color, required this.text, required this.index});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            shape: BoxShape.circle,
            border: Border.all(color: color.withValues(alpha: 0.4), width: 2),
          ),
          child: Center(
            child: Text(
              '${index + 1}',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: color),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              text,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.ink.withValues(alpha: 0.82), height: 1.35),
            ),
          ),
        ),
      ],
    );
  }
}

class _Floating extends StatefulWidget {
  final Widget child;
  final bool active;
  const _Floating({required this.child, required this.active});

  @override
  State<_Floating> createState() => _FloatingState();
}

class _FloatingState extends State<_Floating> with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000))..repeat(reverse: true);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.active) return widget.child;
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) {
        final y = -8 + (_c.value * 16);
        return Transform.translate(offset: Offset(0, y), child: child);
      },
      child: widget.child,
    );
  }
}

class _Blob extends StatelessWidget {
  final double size;
  final Color color;
  const _Blob({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [color, color.withValues(alpha: 0.0)])),
    );
  }
}
