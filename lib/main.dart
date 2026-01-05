import 'package:flutter/material.dart';
import 'rectangle.dart';
// Import the new conversion page
import 'cm_to_inch.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // Updated routes: Rectangle and CM to Inch
      routes: {
        '/': (context) => const MyHomePage(),
        '/rectangle': (context) => const Rectangle(),
        '/cm_to_inch': (context) => const CmToInchConverter(), // New route
      },
      initialRoute: '/',
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // 1. Rectangle Button (คำนวณพื้นที่สี่เหลี่ยม)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextButton(
                onPressed: () => Navigator.pushNamed(context, '/rectangle'),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(250, 50),
                ),
                child: const Text(
                  "คำนวณพื้นที่สี่เหลี่ยม",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),

            // 2. CM to Inch Converter Button (เซนติเมตรเป็นนิ้ว)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextButton(
                onPressed: () => Navigator.pushNamed(context, '/cm_to_inch'),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.orange, // Changed color
                  foregroundColor: Colors.white,
                  minimumSize: const Size(250, 50),
                ),
                child: const Text(
                  "เซนติเมตรเป็นนิ้ว",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}