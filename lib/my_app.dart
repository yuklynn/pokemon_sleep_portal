import 'package:flutter/material.dart';
import 'package:pokemon_sleep_portal/constants/text_theme.dart';
import 'package:pokemon_sleep_portal/constants/theme.dart';
import 'package:pokemon_sleep_portal/router/router.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    final textTheme = createTextTheme(
      context,
      "M PLUS Rounded 1c",
      "M PLUS Rounded 1c",
    );
    final theme = MaterialTheme(textTheme);

    return MaterialApp.router(
      theme: theme.light(),
      darkTheme: theme.dark(),
      routerDelegate: router.routerDelegate,
      routeInformationParser: router.routeInformationParser,
      routeInformationProvider: router.routeInformationProvider,
    );
  }
}
