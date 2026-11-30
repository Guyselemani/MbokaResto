import 'package:material_ui/material_ui.dart';
import 'package:mboka_resto/page_bienvenue.dart';
import 'package:mboka_resto/theme.dart';

void main() {
  runApp(const MbokaRestoApp());
}

class MbokaRestoApp extends StatelessWidget {
  const MbokaRestoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MboKa Resto',
      debugShowCheckedModeBanner: false,
      theme: themeMboka(),
      home: const PageBienvenue(),
    );
  }
}
