import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// StatelessWidget: A widget that doesn't change after it is built.
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // This is where the layout of the app is defined.
    return MaterialApp(
      title: 'Dart Basics in Flutter',
      home: HomePage(),
      debugShowCheckedModeBanner: false, // Hides the debug banner
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Variables in Dart
    String message = "Hello, Flutter!";
    int count = 0;

    // Simple conditional (if-else) to modify message
    if (count > 5) {
      message = "Count is greater than 5!";
    } else {
      message = "Count is less than or equal to 5!";
    }

    // Dart List
    List<String> items = ['Apple', 'Banana', 'Cherry'];

    return Scaffold(
      appBar: AppBar(
        title: Text("Dart Basics Example"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Display the message using Text widget
            Text(
              message,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            // For loop to display list items
            Text(
              "List of Fruits:",
              style: TextStyle(fontSize: 20),
            ),
            for (var item in items) 
              Text(item, style: TextStyle(fontSize: 18)),

            SizedBox(height: 30),

            // Button that increments the count
            ElevatedButton(
              onPressed: () {
                count++;
                print("Current count: $count");
              },
              child: Text('Increment Count'),
            ),
          ],
        ),
      ),
    );
  }
}
                                                                 