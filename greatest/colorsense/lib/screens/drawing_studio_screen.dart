import 'package:material_ui/material_ui.dart';
import '../models/progress_store.dart';
import '../theme/app_theme.dart';
import '../widgets/colorful_background.dart';
import '../widgets/fancy_widgets.dart';

enum StudioBrush { round, marker, sparkle }

class DrawingStroke {
  final List<Offset> points;
  final Color color;
  final double width;
  final bool isEraser;
  final StudioBrush brush;

  DrawingStroke({
    required this.points,
    required this.color,
    required this.width,
    this.isEraser = false,
    this.brush = StudioBrush.round,
  });
}

class SavedArtwork {
  final String title;
  final List<DrawingStroke> strokes;
  final DateTime savedAt;

  const SavedArtwork({
    required this.title,
    required this.strokes,
    required this.savedAt,
  });
}

class DrawingStudioScreen extends StatefulWidget {
  const DrawingStudioScreen({super.key});

  @override
  State<DrawingStudioScreen> createState() => _DrawingStudioScreenState();
}

class _DrawingStudioScreenState extends State<DrawingStudioScreen> {
  final List<DrawingStroke> _strokes = [];
  final List<DrawingStroke> _redoStack = [];
  final List<SavedArtwork> _savedGallery = [];

  DrawingStroke? _activeStroke;
  Color _selectedColor = const Color(0xFFFF6B8A);
  double _strokeWidth = 8.0;
  bool _isEraser = false;
  StudioBrush _brush = StudioBrush.round;

  static const _palette = [
    Color(0xFFFF6B8A),
    Color(0xFFFF9A3D),
    Color(0xFFFFD84D),
    Color(0xFF43C98A),
    Color(0xFF4FC3F7),
    Color(0xFF7C6AE6),
    Color(0xFF3D2C5E),
  ];

  void _startStroke(Offset pos) {
    setState(() {
      _redoStack.clear();
      _activeStroke = DrawingStroke(
        points: [pos],
        color: _isEraser ? Colors.white : _selectedColor,
        width: _isEraser ? _strokeWidth * 1.8 : _strokeWidth,
        isEraser: _isEraser,
        brush: _brush,
      );
      _strokes.add(_activeStroke!);
    });
  }

  void _updateStroke(Offset pos) {
    if (_activeStroke == null) return;
    setState(() {
      _activeStroke!.points.add(pos);
    });
  }

  void _endStroke() {
    _activeStroke = null;
  }

  void _undo() {
    if (_strokes.isEmpty) return;
    setState(() {
      _redoStack.add(_strokes.removeLast());
    });
  }

  void _redo() {
    if (_redoStack.isEmpty) return;
    setState(() {
      _strokes.add(_redoStack.removeLast());
    });
  }

  void _clear() {
    if (_strokes.isEmpty) return;
    setState(() {
      _redoStack.clear();
      _strokes.clear();
    });
  }

  void _saveArtwork() {
    if (_strokes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Draw something first before saving!')),
      );
      return;
    }
    setState(() {
      _savedGallery.insert(
        0,
        SavedArtwork(
          title: 'Artwork #${_savedGallery.length + 1}',
          strokes: _strokes
              .map(
                (s) => DrawingStroke(
                  points: List.of(s.points),
                  color: s.color,
                  width: s.width,
                  isEraser: s.isEraser,
                  brush: s.brush,
                ),
              )
              .toList(),
          savedAt: DateTime.now(),
        ),
      );
    });
    ProgressStore.instance.addPoints(5);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Saved to Studio Gallery (${_savedGallery.length})! +5 pts 🎨',
        ),
      ),
    );
  }

  void _openGallery() {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Saved Artwork (${_savedGallery.length})',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 12),
            if (_savedGallery.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text('No saved drawings yet. Tap Save to keep your art!'),
              )
            else
              SizedBox(
                height: 150,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _savedGallery.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final item = _savedGallery[index];
                    return Container(
                      width: 140,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF6F4FC),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                color: Colors.white,
                                child: CustomPaint(
                                  size: const Size(120, 90),
                                  painter: _CanvasPainter(
                                    strokes: item.strokes,
                                    scale: 0.35,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.title,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: AppColors.ink,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ColorfulBackground(
        gradientColors: const [
          Color(0xFFFFF3CF),
          Color(0xFFFFE4EC),
          Color(0xFFE7F5FF),
        ],
        showHills: false,
        child: SafeArea(
          child: Column(
            children: [
              _buildTopBar(context),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
                  child: FancyCard(
                    padding: EdgeInsets.zero,
                    color: Colors.white,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(23),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return GestureDetector(
                            onPanStart: (d) => _startStroke(d.localPosition),
                            onPanUpdate: (d) => _updateStroke(d.localPosition),
                            onPanEnd: (_) => _endStroke(),
                            child: CustomPaint(
                              size: Size(constraints.maxWidth, constraints.maxHeight),
                              painter: _CanvasPainter(strokes: _strokes),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
              _buildToolbar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_rounded, color: AppColors.deepPurple),
          ),
          const Expanded(
            child: Text(
              'Drawing Studio',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: AppColors.ink,
              ),
            ),
          ),
          IconButton(
            onPressed: _strokes.isEmpty ? null : _undo,
            tooltip: 'Undo',
            icon: const Icon(Icons.undo_rounded),
          ),
          IconButton(
            onPressed: _redoStack.isEmpty ? null : _redo,
            tooltip: 'Redo',
            icon: const Icon(Icons.redo_rounded),
          ),
          IconButton(
            onPressed: _openGallery,
            tooltip: 'Saved Gallery',
            icon: const Icon(Icons.photo_library_rounded, color: AppColors.deepPurple),
          ),
          FilledButton.icon(
            onPressed: _saveArtwork,
            icon: const Icon(Icons.save_rounded, size: 18),
            label: const Text('Save'),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.deepPurple,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolbar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              _ToolChip(
                label: 'Round',
                icon: Icons.brush_rounded,
                selected: !_isEraser && _brush == StudioBrush.round,
                onTap: () => setState(() {
                  _isEraser = false;
                  _brush = StudioBrush.round;
                }),
              ),
              const SizedBox(width: 6),
              _ToolChip(
                label: 'Marker',
                icon: Icons.edit_rounded,
                selected: !_isEraser && _brush == StudioBrush.marker,
                onTap: () => setState(() {
                  _isEraser = false;
                  _brush = StudioBrush.marker;
                }),
              ),
              const SizedBox(width: 6),
              _ToolChip(
                label: 'Sparkle',
                icon: Icons.auto_awesome_rounded,
                selected: !_isEraser && _brush == StudioBrush.sparkle,
                onTap: () => setState(() {
                  _isEraser = false;
                  _brush = StudioBrush.sparkle;
                }),
              ),
              const SizedBox(width: 6),
              _ToolChip(
                label: 'Eraser',
                icon: Icons.cleaning_services_rounded,
                selected: _isEraser,
                onTap: () => setState(() => _isEraser = true),
              ),
              const Spacer(),
              IconButton(
                onPressed: _clear,
                tooltip: 'Clear Canvas',
                icon: const Icon(Icons.delete_outline_rounded, color: Color(0xFFFF6A88)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              for (final color in _palette) ...[
                GestureDetector(
                  onTap: () => setState(() {
                    _isEraser = false;
                    _selectedColor = color;
                  }),
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: !_isEraser && _selectedColor == color
                            ? AppColors.ink
                            : Colors.white,
                        width: 2.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
              ],
              const Spacer(),
              for (final size in [4.0, 8.0, 14.0]) ...[
                GestureDetector(
                  onTap: () => setState(() => _strokeWidth = size),
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: _strokeWidth == size
                          ? const Color(0xFFF3EEFF)
                          : Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Container(
                        width: size + 2,
                        height: size + 2,
                        decoration: const BoxDecoration(
                          color: AppColors.ink,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _ToolChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _ToolChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? AppColors.deepPurple : const Color(0xFFF6F4FC),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 16,
              color: selected ? Colors.white : AppColors.ink,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: selected ? Colors.white : AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CanvasPainter extends CustomPainter {
  final List<DrawingStroke> strokes;
  final double scale;

  _CanvasPainter({required this.strokes, this.scale = 1.0});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(scale);
    for (final s in strokes) {
      if (s.points.isEmpty) continue;
      final paint = Paint()
        ..color = s.isEraser
            ? Colors.white
            : s.brush == StudioBrush.marker
                ? s.color.withValues(alpha: 0.55)
                : s.color
        ..strokeWidth = s.width
        ..strokeCap = s.brush == StudioBrush.marker ? StrokeCap.square : StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;

      if (s.points.length == 1) {
        canvas.drawCircle(
          s.points.first,
          s.width / 2,
          paint..style = PaintingStyle.fill,
        );
      } else {
        final path = Path()..moveTo(s.points.first.dx, s.points.first.dy);
        for (int i = 1; i < s.points.length; i++) {
          path.lineTo(s.points[i].dx, s.points[i].dy);
        }
        canvas.drawPath(path, paint);
      }

      if (s.brush == StudioBrush.sparkle && !s.isEraser) {
        final dotPaint = Paint()..color = Colors.white.withValues(alpha: 0.85);
        for (int i = 0; i < s.points.length; i += 4) {
          canvas.drawCircle(s.points[i], s.width * 0.22, dotPaint);
        }
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _CanvasPainter oldDelegate) => true;
}
