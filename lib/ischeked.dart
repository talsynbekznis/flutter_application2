import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CHECKBOX',
      home: Interactiv(),
    );
  }
}

class Interactiv extends StatefulWidget {
  @override
  _Interactiv createState() => _Interactiv();
}

class _Interactiv extends State<Interactiv> {
  bool apple = false;
  bool banana = false;
  bool cherry = false;

  @override
  Widget build(BuildContext context) {
    // Список выбранных фруктов
    List<String> selected = [];
    if (apple) selected.add('Яблоко');
    if (banana) selected.add('Банан');
    if (cherry) selected.add('Вишня');

    return Scaffold(
      appBar: AppBar(
        title: Text('Checkbox first'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Checkbox(
                  value: apple,
                  onChanged: (bool? value) {
                    setState(() {
                      apple = value!;
                    });
                  },
                ),
                Text('Яблоко'),
              ],
            ),
            Row(
              children: [
                Checkbox(
                  value: banana,
                  onChanged: (bool? value) {
                    setState(() {
                      banana = value!;
                    });
                  },
                ),
                Text('Банан'),
              ],
            ),
            Row(
              children: [
                Checkbox(
                  value: cherry,
                  onChanged: (bool? value) {
                    setState(() {
                      cherry = value!;
                    });
                  },
                ),
                Text('Вишня'),
              ],
            ),
            SizedBox(height: 20),
            Text(
              'Выбраны: ${selected.isNotEmpty ? selected.join(', ') : 'ничего'}',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
