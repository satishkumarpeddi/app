import "package:flutter/material.dart";

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Flutter Application",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
          ),
        ),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Row Layout",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(color: Colors.amber.shade200),
                    ),
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(color: Colors.amber.shade300),
                    ),
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(color: Colors.amber.shade400),
                    ),
                  ],
                ),
                const Text(
                  "Column Layout",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(color: Colors.amber.shade200),
                    ),
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(color: Colors.amber.shade300),
                    ),
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(color: Colors.amber.shade400),
                    ),
                  ],
                ),
                const Text(
                  "Stack Layout",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: 500,
                  width: 500,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(color: Colors.amber.shade200),
                      ),
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(color: Colors.amber.shade300),
                      ),
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(color: Colors.amber.shade400),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
