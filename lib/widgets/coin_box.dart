import 'package:flutter/material.dart';

class CoinBox extends StatefulWidget {
  final int saldo;

  const CoinBox({super.key, required this.saldo});

  @override
  State<CoinBox> createState() => _CoinBoxState();
}

class _CoinBoxState extends State<CoinBox> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;
  late int _oldValue;

  @override
  void initState() {
    super.initState();
    _oldValue = widget.saldo;

    // Animasi scale / pop effect
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 160),
      lowerBound: 0.95,
      upperBound: 1.0,
    );

    _scale = CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);

    _controller.forward();
  }

  @override
  void didUpdateWidget(CoinBox oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Jika saldo berubah → angka animasi naik
    if (oldWidget.saldo != widget.saldo) {
      setState(() {
        _oldValue = oldWidget.saldo;
      });

      // Mainkan animasi kecil pop
      _controller.forward(from: 0.95);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              offset: const Offset(0, 4),
              blurRadius: 10,
            ),
          ],
          border: Border.all(color: const Color(0xFFC8F3E1), width: 2),
        ),
        child: Row(
          children: [
            // COIN ICON
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFD54F), Color(0xFFFFC107)],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.monetization_on_rounded,
                color: Colors.white,
                size: 30,
              ),
            ),

            const SizedBox(width: 18),

            // TEXT
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Total Koin",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2D2D2D),
                    ),
                  ),
                  const SizedBox(height: 6),

                  // ANIMATED COUNTER
                  TweenAnimationBuilder(
                    tween: Tween<double>(
                      begin: _oldValue.toDouble(),
                      end: widget.saldo.toDouble(),
                    ),
                    duration: const Duration(milliseconds: 650),
                    curve: Curves.easeOut,
                    builder: (context, value, child) {
                      return Text(
                        value.toInt().toString(),
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF0E9F6E),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            // BADGE SUDUT (OPSIONAL)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF0E9F6E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                "Eco+",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
