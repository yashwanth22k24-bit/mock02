import 'package:material_ui/material_ui.dart';
import '../models/progress_store.dart';
import '../theme/app_theme.dart';
import '../widgets/fancy_widgets.dart';
import 'breathing_screen.dart';
import 'buddy_classroom_screen.dart';
import 'drawing_studio_screen.dart';
import 'progress_screen.dart';

class MapRegion {
  final String id;
  final String name;
  final String category;
  final String emoji;
  final String missionTitle;
  final String description;
  final Color color;
  final Offset relativePos; // 0..1 inside map canvas

  const MapRegion({
    required this.id,
    required this.name,
    required this.category,
    required this.emoji,
    required this.missionTitle,
    required this.description,
    required this.color,
    required this.relativePos,
  });
}

class MagicalMapScreen extends StatefulWidget {
  const MagicalMapScreen({super.key});

  @override
  State<MagicalMapScreen> createState() => _MagicalMapScreenState();
}

class _MagicalMapScreenState extends State<MagicalMapScreen> {
  static const List<MapRegion> _regions = [
    MapRegion(
      id: 'forest',
      name: 'Whispering Forest',
      category: 'Forests',
      emoji: '🌲',
      missionTitle: 'Flower & Balloon Breathing Quest',
      description: 'Practice calm nature breathing under the glowing rainbow trees.',
      color: Color(0xFF43C98A),
      relativePos: Offset(0.22, 0.25),
    ),
    MapRegion(
      id: 'beach',
      name: 'Sparkle Beach',
      category: 'Beaches',
      emoji: '🏖️',
      missionTitle: 'Ocean Waves & Sand Art Quest',
      description: 'Listen to gentle ocean waves and paint sunny beach memories.',
      color: Color(0xFF4FC3F7),
      relativePos: Offset(0.75, 0.34),
    ),
    MapRegion(
      id: 'school',
      name: 'Rainbow School',
      category: 'Schools',
      emoji: '🏫',
      missionTitle: 'Buddy Classroom Lesson Quest',
      description: 'Learn kind emotion skills with Rainbow Buddy and classmates.',
      color: Color(0xFFFF9A3D),
      relativePos: Offset(0.28, 0.66),
    ),
    MapRegion(
      id: 'missions',
      name: 'Starlight Mission Peak',
      category: 'Missions',
      emoji: '🏰',
      missionTitle: 'Daily Missions & Weekly Goals',
      description: 'Check your 7-day progress tracker and claim star rewards.',
      color: Color(0xFF7C6AE6),
      relativePos: Offset(0.72, 0.74),
    ),
  ];

  int _selectedIndex = 0;
  final Set<String> _visitedIds = {'forest'};

  void _selectRegion(int index) {
    setState(() {
      _selectedIndex = index;
      _visitedIds.add(_regions[index].id);
    });
  }

  void _launchRegionMission(MapRegion region) {
    ProgressStore.instance.addPoints(10);
    final Widget destination = switch (region.id) {
      'forest' => const BreathingScreen(),
      'beach' => const DrawingStudioScreen(),
      'school' => const BuddyClassroomScreen(),
      _ => const ProgressScreen(),
    };
    Navigator.push(context, MaterialPageRoute(builder: (_) => destination));
  }

  @override
  Widget build(BuildContext context) {
    final selected = _regions[_selectedIndex];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF9BE7FF),
              Color(0xFFD6F7E8),
              Color(0xFFFFF4D2),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildTopBar(context),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
                  child: FancyCard(
                    padding: EdgeInsets.zero,
                    color: const Color(0xFFEAFBF3),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(23),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final w = constraints.maxWidth;
                          final h = constraints.maxHeight;
                          return Stack(
                            children: [
                              CustomPaint(
                                size: Size(w, h),
                                painter: _MagicalWorldPainter(
                                  points: _regions
                                      .map((r) => Offset(r.relativePos.dx * w, r.relativePos.dy * h))
                                      .toList(),
                                ),
                              ),
                              for (int i = 0; i < _regions.length; i++)
                                _buildLandmarkNode(
                                  region: _regions[i],
                                  isSelected: i == _selectedIndex,
                                  isVisited: _visitedIds.contains(_regions[i].id),
                                  x: _regions[i].relativePos.dx * w,
                                  y: _regions[i].relativePos.dy * h,
                                  onTap: () => _selectRegion(i),
                                ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: _buildSelectedRegionCard(selected),
              ),
            ],
          ),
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
                  'Magical World Map',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  'Explore forests, beaches, schools & missions',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.deepPurple,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.94),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              '${_visitedIds.length}/${_regions.length} explored',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w900,
                color: AppColors.deepPurple,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLandmarkNode({
    required MapRegion region,
    required bool isSelected,
    required bool isVisited,
    required double x,
    required double y,
    required VoidCallback onTap,
  }) {
    return Positioned(
      left: x - 52,
      top: y - 40,
      width: 104,
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: isSelected ? 64 : 56,
              height: isSelected ? 64 : 56,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? region.color : Colors.white,
                  width: isSelected ? 4 : 2.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: region.color.withValues(alpha: 0.35),
                    blurRadius: isSelected ? 14 : 6,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Text(region.emoji, style: const TextStyle(fontSize: 28)),
              ),
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: isSelected ? region.color : Colors.white.withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                region.category,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  color: isSelected ? Colors.white : AppColors.ink,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedRegionCard(MapRegion region) {
    return FancyCard(
      padding: const EdgeInsets.all(16),
      color: Colors.white.withValues(alpha: 0.96),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: region.color.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(region.emoji, style: const TextStyle(fontSize: 28)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  region.name,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  region.missionTitle,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: region.color,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  region.description,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          FilledButton(
            onPressed: () => _launchRegionMission(region),
            style: FilledButton.styleFrom(
              backgroundColor: region.color,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: const Text(
              'Explore',
              style: TextStyle(fontWeight: FontWeight.w900),
            ),
          ),
        ],
      ),
    );
  }
}

class _MagicalWorldPainter extends CustomPainter {
  final List<Offset> points;

  _MagicalWorldPainter({required this.points});

  @override
  void paint(Canvas canvas, Size size) {
    // Ocean bay on right side
    final oceanPaint = Paint()..color = const Color(0xFFBDEEFF);
    final oceanPath = Path()
      ..moveTo(size.width * 0.58, 0)
      ..quadraticBezierTo(size.width * 0.45, size.height * 0.35, size.width * 0.68, size.height * 0.55)
      ..lineTo(size.width, size.height * 0.55)
      ..lineTo(size.width, 0)
      ..close();
    canvas.drawPath(oceanPath, oceanPaint);

    // Meadow hill at bottom
    final hillPaint = Paint()..color = const Color(0xFFD7F5D3);
    final hillPath = Path()
      ..moveTo(0, size.height * 0.55)
      ..quadraticBezierTo(size.width * 0.35, size.height * 0.44, size.width, size.height * 0.62)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(hillPath, hillPaint);

    // Dotted magical trail connecting regions
    if (points.length >= 2) {
      final trailPaint = Paint()
        ..color = Colors.white.withValues(alpha: 0.9)
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;
      final path = Path()..moveTo(points.first.dx, points.first.dy);
      for (int i = 1; i < points.length; i++) {
        final prev = points[i - 1];
        final curr = points[i];
        path.quadraticBezierTo(
          (prev.dx + curr.dx) / 2,
          prev.dy,
          curr.dx,
          curr.dy,
        );
      }
      canvas.drawPath(path, trailPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _MagicalWorldPainter oldDelegate) => false;
}
