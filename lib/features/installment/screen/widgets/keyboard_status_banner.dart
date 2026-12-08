import 'package:material_ui/material_ui.dart';

class KeyboardStatusBanner extends StatelessWidget {
  const KeyboardStatusBanner({super.key, required this.keyboardInset});

  final double keyboardInset;

  @override
  Widget build(BuildContext context) {
    final isVisible = keyboardInset > 0;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isVisible ? Colors.amber.shade100 : Colors.blue.shade50,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        isVisible
            ? 'Keyboard Aktif (Viewport terpotong ${keyboardInset.toInt()} px)'
            : 'Keyboard Tertutup (Viewport penuh)',
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}
