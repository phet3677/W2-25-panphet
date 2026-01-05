import 'package:flutter/material.dart';

class CmToInchConverter extends StatefulWidget {
  const CmToInchConverter({super.key});

  @override
  State<CmToInchConverter> createState() => _CmToInchConverterState();
}

class _CmToInchConverterState extends State<CmToInchConverter> {
  int _cmValueInt = 0;
  double _resultInch = 0.0;

  TextEditingController _cmController = TextEditingController();

  static const double _inchToCmFactor = 2.54;

  void _calConvert() {
    setState(() {
      double cmValue = double.tryParse(_cmController.text) ?? 0;
      _cmValueInt = cmValue.toInt();
      _resultInch = cmValue / _inchToCmFactor;
    });
  }

  final InputDecoration _textFieldStyle = const InputDecoration(
    border: OutlineInputBorder(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "แปลงเซนติเมตรเป็นนิ้ว",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            "แปลง $_cmValueInt ซม. ผลลัพธ์คือ ${_resultInch.toStringAsFixed(3)} นิ้ว",
            style: const TextStyle(fontSize: 22),
          ),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: _cmController,
              keyboardType: TextInputType.number,
              decoration: _textFieldStyle.copyWith(
                label: const Text("ป้อนค่าเซนติเมตร"),
                hintText: "กรอกตัวเลขเซนติเมตร",
              ),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: _calConvert,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              child: const Text("แปลงค่า")),
        ],
      ),
    );
  }
}
