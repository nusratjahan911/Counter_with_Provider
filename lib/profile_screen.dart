import 'package:counter_with_provider/counter_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {

  const ProfileScreen({super.key});


  @override
  Widget build(BuildContext context) {


    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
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
                IconButton(onPressed: (){
                  context.read<CounterController>().increment();
                }, icon: Icon(Icons.add)),
                IconButton(onPressed: (){
                  context.read<CounterController>().decrement();
                },icon: Icon(Icons.remove)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
