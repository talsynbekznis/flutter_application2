import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}
 class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: ThemeSwitcher(),
    );
  }
 }
       //виджет для переключения темы
 class ThemeSwitcher extends StatefulWidget {
  @override
  _ThemeSwitcherState createState() => _ThemeSwitcherState();
 }
 
 class _ThemeSwitcherState extends State<ThemeSwitcher>{
  bool isDark = false;//хранит состояние темы 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDark ? Colors.grey[850] : Colors.white,
      appBar: AppBar(
        title: Text("Theme Switcher"),
        actions: [ //добавляем переключатель в AppBar
          Switch(//переключатель темы
            value: isDark,//текущее состояние темы
            onChanged: (value) {//обработчик изменения состояния
              setState(() {
                isDark = value;//обновляем состояние темы
              });
            },
          ),
        ],
      ),
      body: Center(
        child: Text(
          isDark ? "Dark Theme" : "Light Theme",
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}