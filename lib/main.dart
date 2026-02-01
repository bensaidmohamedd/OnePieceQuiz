import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'quizpages.dart';
import 'home.dart';

void main() {
  runApp(const MyApp());
}

/// The route configuration.
final GoRouter _router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const MyHome();
      },
      routes: <RouteBase>[
        GoRoute(
          path: 'quiz1',
          builder: (BuildContext context, GoRouterState state) {
            return const Quiz1();
          },
        ),
      ],
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 255, 7, 7),
        ),
      ),
    );
  }
}

