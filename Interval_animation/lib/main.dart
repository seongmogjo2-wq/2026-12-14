import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with SingleTickerProviderStateMixin {
  late AnimationController controller =
  AnimationController(vsync: this, duration: Duration(seconds: 1));

  Widget box(Color color, double size) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(15),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: controller,
              builder: (context, child) => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  box(Colors.green, 50 + controller.value * 100),
                  SizedBox(width: 20,),
                  box(Colors.blue, 50 + Interval(0.5, 1.0).transform(controller.value) * 100),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: controller.forward, child: Text('시작')),
                SizedBox(width: 10,),
                ElevatedButton(onPressed: controller.reverse, child: Text('재시작')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}