import 'package:material_ui/material_ui.dart';
import 'package:praktikum_form_pertemuan7/features/installment/logic/installment_calculator.dart';

class InstallmentSummaryCard extends StatelessWidget {
  const InstallmentSummaryCard({
    super.key,
    required this.summary,
    required this.tenorMonths,
    required this.primaryColor,
  });

  final InstallmentSummary summary;
  final int tenorMonths;
  final Color primaryColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFCBD5E1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Ringkasan Simulasi Cicilan',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          _SummaryRow(
            label: 'Pokok Pinjaman',
            value: 'Rp ${summary.principalLoan}',
          ),
          const SizedBox(height: 6),
          _SummaryRow(
            label: 'Total Bunga ($tenorMonths bln)',
            value: 'Rp ${summary.totalInterest}',
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Cicilan per Bulan:',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              Text(
                'Rp ${summary.monthlyInstallment}',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 13)),
        Text(
          value,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
