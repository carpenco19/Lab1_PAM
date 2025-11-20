import 'package:flutter/material.dart';
void main() => runApp(const MyApp());


class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator Viteză Medie',

      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,

      ),
      home: const VitezaMediePage(),
      // Pagina principală a aplicației este VitezaMediePage.
    );
  }
}

class VitezaMediePage extends StatefulWidget {

  const VitezaMediePage({super.key});

  @override
  State<VitezaMediePage> createState() => _VitezaMediePageState();

}

class _VitezaMediePageState extends State<VitezaMediePage> {


  final _distanta = TextEditingController();
  final _timp = TextEditingController();
  double? _viteza;

  void _calculeaza() {
    final d = double.tryParse(_distanta.text);
    final t = double.tryParse(_timp.text);


    setState(() => _viteza = (d != null && t != null && t > 0) ? d / t : null);


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator Viteză Medie')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _distanta,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Distanța (km)'), onChanged:(t){
                setState(() {

                });
            },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _timp,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Timpul (ore)'),
            ),

            const SizedBox(height: 16),
             Text ('Viteza:${_distanta.text}'),
            ElevatedButton(
              onPressed: _calculeaza,
              child: const Text('Calculează'),
            ),
            const SizedBox(height: 16),
            _viteza == null
                ? const Text(
              'Introduceți valori valide (timp > 0).',
              style: TextStyle(color: Colors.red),
              textAlign: TextAlign.center,
            )
                : Text(
              'Viteza medie: ${_viteza!.toStringAsFixed(2)} km/h',
              textAlign: TextAlign.center,

            ),
          ],
        ),
      ),
    );
  }
}
