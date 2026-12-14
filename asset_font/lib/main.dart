import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(fontFamily: 'NotoSansKR'),
      home: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/cat.png', width: 100, height: 100, fit: BoxFit.contain),
                Image.asset('assets/images/cat.png', width: 100, height: 100, fit: BoxFit.cover),
                Image.asset('assets/images/cat.png', width: 100, height: 100, fit: BoxFit.fill),
              ],
            ),
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage('assets/images/cat.png'), fit: BoxFit.cover),
              ),
            ),
            Text('Regular', style: TextStyle(fontSize: 24)),
            Text('Bold', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
            Text('Regular', style: TextStyle(fontSize: 24, fontFamily: 'NanumMyeongjo')),
            Text('Bold', style: TextStyle(fontSize: 24, fontFamily: 'NanumMyeongjo', fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}