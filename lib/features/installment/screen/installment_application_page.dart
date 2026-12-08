import 'package:material_ui/material_ui.dart';
import 'package:praktikum_form_pertemuan7/features/installment/logic/installment_calculator.dart';
import 'package:praktikum_form_pertemuan7/features/installment/logic/installment_validators.dart';
import 'package:praktikum_form_pertemuan7/features/installment/screen/widgets/installment_summary_card.dart';
import 'package:praktikum_form_pertemuan7/features/installment/screen/widgets/keyboard_status_banner.dart';
import 'package:praktikum_form_pertemuan7/features/installment/screen/widgets/tenor_selector.dart';

class InstallmentApplicationPage extends StatefulWidget {
  const InstallmentApplicationPage({super.key});

  @override
  State<InstallmentApplicationPage> createState() =>
      _InstallmentApplicationPageState();
}

class _InstallmentApplicationPageState
    extends State<InstallmentApplicationPage> {
  static const Color _primaryColor = Color(0xFF02569B);
  static const EdgeInsets _defaultScrollPadding = EdgeInsets.only(bottom: 130);
  static const EdgeInsets _bottomScrollPadding = EdgeInsets.only(bottom: 150);

  final _formKey = GlobalKey<FormState>();
  final _dpFieldKey = GlobalKey<FormFieldState<String>>();

  late final TextEditingController _nikController;
  late final TextEditingController _whatsappController;
  late final TextEditingController _priceController;
  late final TextEditingController _dpController;

  late final FocusNode _nikFocus;
  late final FocusNode _whatsappFocus;
  late final FocusNode _priceFocus;
  late final FocusNode _dpFocus;

  int _itemPrice = 0;
  int _downPayment = 0;
  int _selectedTenor = InstallmentCalculator.availableTenors.first;

  @override
  void initState() {
    super.initState();
    _nikController = TextEditingController();
    _whatsappController = TextEditingController();
    _priceController = TextEditingController();
    _dpController = TextEditingController();

    _nikFocus = FocusNode();
    _whatsappFocus = FocusNode();
    _priceFocus = FocusNode();
    _dpFocus = FocusNode();
  }

  @override
  void dispose() {
    _nikController.dispose();
    _whatsappController.dispose();
    _priceController.dispose();
    _dpController.dispose();

    _nikFocus.dispose();
    _whatsappFocus.dispose();
    _priceFocus.dispose();
    _dpFocus.dispose();
    super.dispose();
  }

  void _dismissKeyboard() => FocusScope.of(context).unfocus();

  void _moveFocus(FocusNode nextFocus) =>
      FocusScope.of(context).requestFocus(nextFocus);

  void _onPriceChanged(String value) {
    setState(() {
      _itemPrice = InstallmentCalculator.parseAmount(value);
    });
    if (_dpController.text.isNotEmpty) {
      _dpFieldKey.currentState?.validate();
    }
  }

  void _onDpChanged(String value) {
    setState(() {
      _downPayment = InstallmentCalculator.parseAmount(value);
    });
  }

  void _onTenorSelected(int tenor) {
    setState(() {
      _selectedTenor = tenor;
    });
  }

  void _handleFormSubmit() {
    _dismissKeyboard();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final summary = InstallmentCalculator.calculate(
      itemPrice: _itemPrice,
      downPayment: _downPayment,
      tenorMonths: _selectedTenor,
    );

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Pengajuan Cicilan Berhasil'),
        content: Text(
          'NIK: ${_nikController.text.trim()}\n'
          'WhatsApp: ${_whatsappController.text.trim()}\n'
          'Harga Barang: Rp $_itemPrice\n'
          'Uang Muka (DP): Rp $_downPayment\n'
          'Tenor: $_selectedTenor Bulan\n'
          'Pokok Pinjaman: Rp ${summary.principalLoan}\n'
          'Total Bunga: Rp ${summary.totalInterest}\n'
          'Cicilan / Bulan: Rp ${summary.monthlyInstallment}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final keyboardInset = MediaQuery.of(context).viewInsets.bottom;
    final summary = InstallmentCalculator.calculate(
      itemPrice: _itemPrice,
      downPayment: _downPayment,
      tenorMonths: _selectedTenor,
    );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _dismissKeyboard,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Pengajuan Cicilan Elektronik'),
          backgroundColor: _primaryColor,
          foregroundColor: Colors.white,
        ),
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  KeyboardStatusBanner(keyboardInset: keyboardInset),
                  const SizedBox(height: 18),
                  _buildNikField(),
                  const SizedBox(height: 16),
                  _buildWhatsappField(),
                  const SizedBox(height: 16),
                  _buildPriceField(),
                  const SizedBox(height: 16),
                  _buildDownPaymentField(),
                  const SizedBox(height: 18),
                  TenorSelector(
                    options: InstallmentCalculator.availableTenors,
                    selectedTenor: _selectedTenor,
                    onSelected: _onTenorSelected,
                    primaryColor: _primaryColor,
                  ),
                  const SizedBox(height: 18),
                  InstallmentSummaryCard(
                    summary: summary,
                    tenorMonths: _selectedTenor,
                    primaryColor: _primaryColor,
                  ),
                  const SizedBox(height: 22),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: _handleFormSubmit,
                    child: const Text(
                      'Ajukan Cicilan Sekarang',
                      style: TextStyle(fontSize: 15),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNikField() {
    return TextFormField(
      controller: _nikController,
      focusNode: _nikFocus,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.next,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      scrollPadding: _defaultScrollPadding,
      onFieldSubmitted: (_) => _moveFocus(_whatsappFocus),
      decoration: const InputDecoration(
        labelText: 'Nomor Induk Kependudukan (NIK)',
        hintText: '16 digit angka',
        prefixIcon: Icon(Icons.badge_outlined),
        border: OutlineInputBorder(),
      ),
      validator: InstallmentValidators.validateNik,
    );
  }

  Widget _buildWhatsappField() {
    return TextFormField(
      controller: _whatsappController,
      focusNode: _whatsappFocus,
      keyboardType: TextInputType.phone,
      textInputAction: TextInputAction.next,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      scrollPadding: _defaultScrollPadding,
      onFieldSubmitted: (_) => _moveFocus(_priceFocus),
      decoration: const InputDecoration(
        labelText: 'Nomor WhatsApp Aktif',
        hintText: 'Contoh: 081234567890 atau +6281234567890',
        prefixIcon: Icon(Icons.phone_android_outlined),
        border: OutlineInputBorder(),
      ),
      validator: InstallmentValidators.validateWhatsapp,
    );
  }

  Widget _buildPriceField() {
    return TextFormField(
      controller: _priceController,
      focusNode: _priceFocus,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.next,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      scrollPadding: _defaultScrollPadding,
      onChanged: _onPriceChanged,
      onFieldSubmitted: (_) => _moveFocus(_dpFocus),
      decoration: const InputDecoration(
        labelText: 'Harga Barang (Rp)',
        hintText: 'Minimal 1000000',
        prefixIcon: Icon(Icons.devices_outlined),
        border: OutlineInputBorder(),
      ),
      validator: InstallmentValidators.validateItemPrice,
    );
  }

  Widget _buildDownPaymentField() {
    return TextFormField(
      key: _dpFieldKey,
      controller: _dpController,
      focusNode: _dpFocus,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      scrollPadding: _bottomScrollPadding,
      onChanged: _onDpChanged,
      onFieldSubmitted: (_) => _handleFormSubmit(),
      decoration: const InputDecoration(
        labelText: 'Uang Muka / DP (Rp)',
        hintText: 'Minimal 20% dari Harga Barang',
        prefixIcon: Icon(Icons.payments_outlined),
        border: OutlineInputBorder(),
      ),
      validator: (val) =>
          InstallmentValidators.validateDownPayment(val, itemPrice: _itemPrice),
    );
  }
}
