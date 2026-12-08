import 'package:material_ui/material_ui.dart';

class TenorSelector extends StatelessWidget {
  const TenorSelector({
    super.key,
    required this.options,
    required this.selectedTenor,
    required this.onSelected,
    required this.primaryColor,
  });

  final List<int> options;
  final int selectedTenor;
  final ValueChanged<int> onSelected;
  final Color primaryColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Pilih Tenor Cicilan (Bunga Flat 1.5% / bulan)',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 10,
          children: options.map((tenor) {
            final isSelected = tenor == selectedTenor;
            return ChoiceChip(
              
              label: Text('$tenor Bulan'),
              selected: isSelected,
              selectedColor: primaryColor,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w600,
              ),
              onSelected: (selected) {
                if (selected) onSelected(tenor);
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}
