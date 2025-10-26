
import 'package:counter_with_provider/counter_controller.dart';
import 'package:counter_with_provider/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'home_screen.dart';

void main() {
  runApp(CounterApp());
}
class CounterApp extends StatefulWidget{
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {

  CounterController counterController = CounterController();

  @override
  Widget build(BuildContext context) {
    return  MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_)=> ThemeController()),
        ChangeNotifierProvider(create: (_) => counterController)
      ],
          child: Consumer<ThemeController>(
            builder: (context,themeController,child) {
              return MaterialApp(
                    title: 'Counter App with Provider',
                    theme: ThemeData(
                      colorSchemeSeed: Colors.purple
                    ),
                    home: HomeScreen(),
                themeMode: themeController.themeMode,
                darkTheme: ThemeData(
                  brightness: Brightness.dark
                ),

              );
            }
          ),
    );


  }
}