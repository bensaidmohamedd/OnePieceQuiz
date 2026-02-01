import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorScheme.fromSeed(
          seedColor: Color.fromARGB(255, 255, 7, 7),
        ).primary,
        title: Text("Anime Quiz"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Card(
              elevation: 10,
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.4,
                width: MediaQuery.of(context).size.width * 0.8,
                child: Image.asset('assets/onepiece.jfif', fit: BoxFit.cover),
              ),
            ),
            FilledButton(
              onPressed: () => context.go('/quiz1'),
              child: const Text("Démarrer le Quiz"),
            ),
          ],
        ),
      ),
    );
  }
}
