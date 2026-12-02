import 'package:flutter/material.dart';
import 'calculator.dart';
class MyTextField extends StatelessWidget { // custom TextField (Week 5)
  final Function(String) f; final String hint;
  const MyTextField({required this.hint, required this.f, super.key});
  @override Widget build(BuildContext context) {
    return Column(children: [const SizedBox(height: 10), SizedBox(width: 300.0, height: 50.0,
      child: TextField(keyboardType: TextInputType.number, onChanged: (text) { f(text); },
        decoration: InputDecoration(border: const OutlineInputBorder(), hintText: hint)))]);
  }
}
class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);
  @override State<Home> createState() => _HomeState();
}
class _HomeState extends State<Home> {
  double l = 5, w = 4, h = 2.8;
  int coats = 2, tileCm = 60; bool openings = true;
  String result = 'Press Calculate'; double n(String t) => double.tryParse(t) ?? 0;
  void calculate() {
    setState(() {
      double liters = Calculator.liters(l, w, h, openings ? 1 : 0, openings ? 2 : 0, coats);
      int tiles = Calculator.tiles(l, w, tileCm, 10);
      int boxes = Calculator.boxes(tiles, 4);
      double paint = liters * 12, tile = boxes * 30;
      result = 'Paint: ${liters.toStringAsFixed(1)} L (\$${paint.toStringAsFixed(0)})\n'
          'Tiles: $tiles tiles, $boxes boxes (\$${tile.toStringAsFixed(0)})\n'
          'TOTAL: \$${(paint + tile).toStringAsFixed(0)}';
    });
  }
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('RoomCalc'), centerTitle: true),
      body: SingleChildScrollView(child: Center(child: Column(children: [
        MyTextField(hint: 'Length (m): 5', f: (t) => l = n(t)),
        MyTextField(hint: 'Width (m): 4', f: (t) => w = n(t)),
        MyTextField(hint: 'Height (m): 2.8', f: (t) => h = n(t)),
        const SizedBox(height: 10),
        DropdownMenu<int>(width: 300.0, initialSelection: 60, onSelected: (v) { tileCm = v!; },
          dropdownMenuEntries: [60, 40, 30].map((s) => DropdownMenuEntry(value: s, label: 'Tile $s x $s cm')).toList()),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [const Text('Coats'),
          for (int c in [1, 2]) ...[Radio(value: c, groupValue: coats, onChanged: (v) => setState(() => coats = v as int)), Text('$c')]]),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [const Text('1 door + 2 windows'),
          Checkbox(value: openings, onChanged: (v) => setState(() => openings = v as bool))]),
        ElevatedButton(onPressed: calculate, child: const Text('Calculate', style: TextStyle(fontSize: 24.0))),
        Text(result, textAlign: TextAlign.center, style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold)),
      ]))),
    );
  }
}