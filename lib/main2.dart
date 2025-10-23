import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Интерактивные элементы',
      home: InteractiveWidgetsPage(),
    );
  }
}

class InteractiveWidgetsPage extends StatefulWidget {
  @override
  _InteractiveWidgetsPageState createState() => _InteractiveWidgetsPageState();
}
 //состояние для интерактивных элементов
 class _InteractiveWidgetsPageState extends State<InteractiveWidgetsPage> {
  bool isChecked = false;//для Checkbox, по умолчанию false 
  bool isSwitched = false;//для Switch, по умолчанию false
  double sliderValue = 50; // значение ползунка, по умолчанию 50.
   //структура экрана
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Интерактивные элементы'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Checkbox
            Row( //горизонтольное расп
              children: [
                Checkbox( 
                  value: isChecked,
                  onChanged: (bool? value) {
                    setState(() {
                      isChecked = value!;
                    });
                  },
                ),
                Text('Выбран: ${isChecked ? "Да" : "Нет"}'),
              ],
            ),
            SizedBox(height: 20),

            // Switch
            Row(
              children: [
                Switch(
                  value: isSwitched,
                  onChanged: (bool value) {
                    setState(() {
                      isSwitched = value;
                    });
                  },
                ),
                Text('Переключатель: ${isSwitched ? "Вкл" : "Выкл"}'),
              ],
            ),
            SizedBox(height: 20),

            // Slider
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Slider(
                  value: sliderValue,
                  min: 0,
                  max: 100,
                  divisions: 10,
                  label: sliderValue.round().toString(),
                  onChanged: (double value) {
                    setState(() {
                      sliderValue = value;
                    });
                  },
                ),
                Text('Значение ползунка: ${sliderValue.toStringAsFixed(0)}'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
