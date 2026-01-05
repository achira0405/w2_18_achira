import 'package:flutter/material.dart';

class SpeedPage extends StatefulWidget {
  const SpeedPage({super.key});

  @override
  State<SpeedPage> createState() => _SpeedPageState();
}

class _SpeedPageState extends State<SpeedPage> {
  double distance = 0;
  double time = 0;
  double speed = 0;

  final distanceCtrl = TextEditingController();
  final timeCtrl = TextEditingController();

  void calculate() {
    setState(() {
      distance = double.tryParse(distanceCtrl.text) ?? 0;
      time = double.tryParse(timeCtrl.text) ?? 1;
      speed = distance / time;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("คำนวณความเร็ว")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text("ความเร็ว = ${speed.toStringAsFixed(2)} m/s",
                style: const TextStyle(
                    fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            TextField(
              controller: distanceCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "ระยะทาง (เมตร)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: timeCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "เวลา (วินาที)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: calculate,
              child: const Text("คำนวณ"),
            ),
          ],
        ),
      ),
    );
  }
}
