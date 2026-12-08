abstract final class InstallmentValidators {
  static const int minItemPrice = 1000000;
  static const double minDownPaymentRatio = 0.2;

  static final RegExp _nikRegex = RegExp(r'^[0-9]{16}$');
  static final RegExp _whatsappRegex = RegExp(r'^(\+62|0)8[1-9][0-9]{7,10}$');

  static String? validateNik(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'NIK wajib diisi';
    if (!_nikRegex.hasMatch(trimmed)) {
      return 'NIK harus tepat 16 digit angka';
    }
    return null;
  }

  static String? validateWhatsapp(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Nomor WhatsApp wajib diisi';
    if (!_whatsappRegex.hasMatch(trimmed)) {
      return 'Format tidak valid (awali 08 atau +628, 10-13 digit)';
    }
    return null;
  }

  static String? validateItemPrice(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Harga barang wajib diisi';

    final price = int.tryParse(trimmed);
    if (price == null) {
      return 'Masukkan angka yang valid tanpa titik atau simbol';
    }
    if (price < minItemPrice) {
      return 'Harga barang minimal Rp $minItemPrice';
    }
    return null;
  }

  static String? validateDownPayment(String? value, {required int itemPrice}) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Uang muka (DP) wajib diisi';

    final dp = int.tryParse(trimmed);
    if (dp == null || dp <= 0) {
      return 'Masukkan nominal DP yang valid';
    }

    if (itemPrice > 0) {
      final minDp = (itemPrice * minDownPaymentRatio).ceil();
      if (dp < minDp) {
        return 'DP minimal 20% dari harga barang (Rp $minDp)';
      }
      if (dp >= itemPrice) {
        return 'DP tidak boleh sama atau melebihi harga barang';
      }
    }
    return null;
  }
}
