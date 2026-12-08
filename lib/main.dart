import 'package:material_ui/material_ui.dart';
import 'package:praktikum_form_pertemuan7/features/installment/screen/installment_application_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pengajuan Cicilan Elektronik',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF02569B)),
        useMaterial3: true,
      ),
      home: const InstallmentApplicationPage(),
    );
  }
}
