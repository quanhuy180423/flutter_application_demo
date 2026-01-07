import 'package:flutter/material.dart';
import 'package:flutter_application_demo/data/notifier.dart';
import 'package:flutter_application_demo/views/widgets_tree.dart';

void main() {
  runApp(const MainApp());
}

//stateless
//material app
//scaffold
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isDarkModeNotifier,
      builder: (BuildContext context, isDarkMode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            brightness: isDarkMode ? Brightness.dark : Brightness.light,
          ),

          home: WidgetsTree(),
        );
      },
    );
  }
}
