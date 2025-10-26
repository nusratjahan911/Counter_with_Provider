import 'package:counter_with_provider/counter_controller.dart';
import 'package:counter_with_provider/profile_screen.dart';
import 'package:counter_with_provider/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Consumer<CounterController>(
              builder: (context,controller, child) {
                return Text('${controller.counter}');
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: context.read<CounterController>().increment,
                  icon: Icon(Icons.add),
                ),
                IconButton(
                  onPressed: context.read<CounterController>().decrement,
                  icon: Icon(Icons.remove),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (ctx) => SettingsScreen()),
              );
            },
            child: Icon(Icons.arrow_forward_ios_rounded),
          ),
          SizedBox(width: 40),
          FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (ctx) => ProfileScreen()),
              );
            },
            child: Icon(Icons.person),
          ),
        ],
      ),
    );
  }
}
