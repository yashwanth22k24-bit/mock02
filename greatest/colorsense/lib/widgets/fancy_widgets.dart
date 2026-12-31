import 'package:material_ui/material_ui.dart';

/// A chunky 3D-feeling button/card with a solid "lip" shadow.
class Fancy3DButton extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  final Gradient gradient;
  final double height;
  final double borderRadius;
  final EdgeInsets padding;

  const Fancy3DButton({
    super.key,
    required this.child,
    required this.onTap,
    required this.gradient,
    this.height = 64,
    this.borderRadius = 22,
    this.padding = const EdgeInsets.symmetric(horizontal: 24),
  });

  @override
  State<Fancy3DButton> createState() => _Fancy3DButtonState();
}

class _Fancy3DButtonState extends State<Fancy3DButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final lip = _pressed ? 2.0 : 6.0;
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        margin: EdgeInsets.only(top: _pressed ? 4 : 0),
        height: widget.height + lip,
        child: Stack(
          children: [
            // Bottom lip (darker 3D edge)
            Positioned(
              left: 0,
              right: 0,
              top: lip,
              bottom: 0,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                ),
              ),
            ),
            // Main face
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              bottom: lip,
              child: Container(
                padding: widget.padding,
                decoration: BoxDecoration(
                  gradient: widget.gradient,
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.7), width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 10,
                      offset: Offset(0, _pressed ? 2 : 5),
                    ),
                  ],
                ),
                child: DefaultTextStyle.merge(
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                  child: IconTheme(
                    data: const IconThemeData(color: Colors.white),
                    child: Center(child: widget.child),
                  ),
                ),
              ),
            ),
            // Gloss highlight
            Positioned(
              left: 12,
              right: 12,
              top: 4,
              height: 18,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white.withValues(alpha: 0.55),
                      Colors.white.withValues(alpha: 0.0),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A rounded 3D card container.
class FancyCard extends StatelessWidget {
  final Widget child;
  final Color color;
  final EdgeInsets padding;
  final double radius;
  final double lip;

  const FancyCard({
    super.key,
    required this.child,
    this.color = Colors.white,
    this.padding = const EdgeInsets.all(16),
    this.radius = 26,
    this.lip = 6,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 14,
            offset: Offset(0, lip + 2),
          ),
        ],
      ),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: Colors.white, width: 3),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 0,
              offset: Offset(0, lip),
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}

