import "package:flutter/material.dart";

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Flutter Application",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextField(decoration: InputDecoration(labelText: "Email")),
                SizedBox(height: 20),
                TextField(decoration: InputDecoration(labelText: "Password")),
                SizedBox(height: 20),
                ElevatedButton(onPressed: () {}, child: Text("Login")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
