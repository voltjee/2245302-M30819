import 'package:flutter/material.dart';
import 'package:up2245302/controllers/app_controller.dart';
import 'package:up2245302/screens/home_screen.dart';

// App setup.
class SupervisorFinderApp extends StatelessWidget {
  const SupervisorFinderApp({required this.controller, super.key});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      controller: controller,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'up2245302 - Supervisor Finder',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3156A3)),
          useMaterial3: true,
          inputDecorationTheme: const InputDecorationTheme(
            border: OutlineInputBorder(),
          ),
          cardTheme: const CardThemeData(
            clipBehavior: Clip.antiAlias,
            margin: EdgeInsets.zero,
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}

// Gives screens access to app data.
class AppScope extends InheritedNotifier<AppController> {
  const AppScope({
    required AppController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static AppController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope was not found in the widget tree.');
    return scope!.notifier!;
  }
}
