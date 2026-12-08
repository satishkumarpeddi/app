import "package:flutter/material.dart";

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const AnimationPage());
  }
}

class AnimationPage extends StatefulWidget {
  const AnimationPage({super.key});

  @override
  State<AnimationPage> createState() => AnimationPageState();
}

class AnimationPageState extends State<AnimationPage> {
  double size = 100;
  double position = 0;
  double opacity = 0;
  void changeSize() {
    setState(() => size = size == 100 ? 200 : 100);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Animation Page",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(seconds: 2),
                width: size,
                height: size,
                decoration: BoxDecoration(color: Colors.blueAccent),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  changeSize();
                },
                child: const Text("Animation"),
              ),
              const SizedBox(height: 10),
              AnimatedAlign(
                duration: const Duration(seconds: 2),
                alignment: Alignment(position, 0),
                child: Container(
                  width: 100,
                  height: 100,
                  color: Colors.blueGrey,
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    position = position == 0 ? 1 : 0;
                  });
                },
                child: const Text("Slide"),
              ),

              const SizedBox(height: 10),
              AnimatedOpacity(
                duration: const Duration(seconds: 2),
                opacity: opacity,
                child: Container(width: 100, height: 100, color: Colors.amber),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    opacity = opacity == 1.0 ? 0.0 : 1.0;
                  });
                },
                child: const Icon(Icons.visibility),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
