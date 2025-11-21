import 'package:flutter/material.dart';

class GredzGridItem extends StatefulWidget {
  final String title;
  final IconData icon;
  final Color color;
  final String heroTag;
  final VoidCallback onTap;

  const GredzGridItem({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.heroTag,
    required this.onTap,
  });

  @override
  State<GredzGridItem> createState() => _GredzGridItemState();
}

class _GredzGridItemState extends State<GredzGridItem>
    with SingleTickerProviderStateMixin {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _scale = 0.94),
      onTapUp: (_) => setState(() => _scale = 1.0),
      onTapCancel: () => setState(() => _scale = 1.0),
      onTap: widget.onTap,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 120),
        scale: _scale,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFA1E9D1), width: 1.4),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 7,
                offset: const Offset(0, 4),
              ),
            ],
          ),

          // MINI LAYOUT
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ICON CONTAINER
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: widget.color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(widget.icon, size: 26, color: widget.color),
              ),

              const SizedBox(height: 12),

              // TITLE TEXT
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2D2D2D),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
