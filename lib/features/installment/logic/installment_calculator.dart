class InstallmentSummary {
  const InstallmentSummary({
    required this.principalLoan,
    required this.totalInterest,
    required this.monthlyInstallment,
  });

  final int principalLoan;
  final int totalInterest;
  final int monthlyInstallment;
}

abstract final class InstallmentCalculator {
  static const double monthlyInterestRate = 0.015;
  static const List<int> availableTenors = [3, 6, 12];

  static int parseAmount(String raw) => int.tryParse(raw.trim()) ?? 0;

  static InstallmentSummary calculate({
    required int itemPrice,
    required int downPayment,
    required int tenorMonths,
  }) {
    final hasValidPrincipal =
        itemPrice > 0 && downPayment >= 0 && downPayment < itemPrice;
    final principal = hasValidPrincipal ? itemPrice - downPayment : 0;

    if (principal == 0 || tenorMonths <= 0) {
      return const InstallmentSummary(
        principalLoan: 0,
        totalInterest: 0,
        monthlyInstallment: 0,
      );
    }

    final totalInterest = (principal * monthlyInterestRate * tenorMonths)
        .round();
    final monthlyInstallment = ((principal + totalInterest) / tenorMonths)
        .round();

    return InstallmentSummary(
      principalLoan: principal,
      totalInterest: totalInterest,
      monthlyInstallment: monthlyInstallment,
    );
  }
}
