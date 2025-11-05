import 'package:flutter/material.dart';
import 'package:sleepy_pandas/splashscreen.dart';
//ALFYO SANJAYA - 4182301036 :D
void main() {
  runApp(const SleepyPandasApp());
}

class SleepyPandasApp extends StatelessWidget {
  const SleepyPandasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen()
    );
  }
}


//ALFYO SANJAYA - 4182301036 :D