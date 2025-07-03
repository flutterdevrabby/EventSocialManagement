import 'package:flutter/material.dart';

class TicketCardWidget extends StatelessWidget {
  const TicketCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        gradient: LinearGradient(
          begin: Alignment(1.00, 1.00),
          end: Alignment(0.05, -1.64),
          colors: [
            const Color(0xFFF54550).withAlpha(12),
            const Color(0xFFCD6AD2).withAlpha(12),
            const Color(0xFF38B7FF).withAlpha(12),
          ],
        ),
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1, color: const Color(0xFF474E57)),
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}
