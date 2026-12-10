import 'package:flutter/material.dart';

void main() {
  runApp(const ImcApp());
}

class ImcApp extends StatelessWidget {
  const ImcApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculator IMC',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: const ImcPage(),
    );
  }
}

class ImcPage extends StatefulWidget {
  const ImcPage({super.key});

  @override
  State<ImcPage> createState() => _ImcPageState();
}

class _ImcPageState extends State<ImcPage> {
  final TextEditingController greutateController = TextEditingController();
  final TextEditingController inaltimeController = TextEditingController();

  String rezultat = '';

  void calculeazaIMC() {
    double? greutate = double.tryParse(greutateController.text);
    double? inaltimeCm = double.tryParse(inaltimeController.text);

    if (greutate == null || inaltimeCm == null || greutate <= 0 || inaltimeCm <= 0) {
      setState(() {
        rezultat = 'Introduceți valori valide pentru greutate și înălțime.';
      });
      return;
    }

    double inaltimeM = inaltimeCm / 100;
    double imc = greutate / (inaltimeM * inaltimeM);

    String categorie;

    if (imc < 18.5) {
      categorie = 'Subponderal';
    } else if (imc < 25) {
      categorie = 'Normal';
    } else if (imc < 30) {
      categorie = 'Supraponderal';
    } else {
      categorie = 'Obezitate';
    }

    setState(() {
      rezultat = 'IMC: ${imc.toStringAsFixed(2)}\nCategoria: $categorie';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator IMC'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: greutateController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Greutate (kg)',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: inaltimeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Înălțime (cm)',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: calculeazaIMC,
              child: const Text('Calculează IMC'),
            ),

            const SizedBox(height: 25),

            Text(
              rezultat,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}