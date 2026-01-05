import 'package:flutter/material.dart';

class RectanglePage extends StatefulWidget {
  const RectanglePage({super.key});

  @override
  State<RectanglePage> createState() => _RectanglePageState();
}

class _RectanglePageState extends State<RectanglePage> {
  int width = 0;
  int length = 0;
  int area = 0;

  final widthCtrl = TextEditingController();
  final lengthCtrl = TextEditingController();

  void calculate() {
    setState(() {
      width = int.tryParse(widthCtrl.text) ?? 0;
      length = int.tryParse(lengthCtrl.text) ?? 0;
      area = width * length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("พื้นที่สี่เหลี่ยม")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text("พื้นที่ = $area ตารางเมตร",
                style: const TextStyle(
                    fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            TextField(
              controller: widthCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "ความกว้าง",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: lengthCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "ความยาว",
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
