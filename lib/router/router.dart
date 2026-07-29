import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:pokemon_sleep_portal/pages/home_page.dart';
import 'package:pokemon_sleep_portal/pages/ingredient_calculator.dart';

/// 専用パス
const rootPath = '/';
const homePath = '/home';
const ingredientCalculatorPath = '/ingredientCalculator';

/// 大元のルーター
final router = GoRouter(
  initialLocation: homePath,
  routes: [
    GoRoute(
      path: rootPath,
      builder: (context, state) => const SizedBox.shrink(),
    ),
    homeRoute,
    ingredientCalculatorRoute,
  ],
);

/// それぞれのルーター
final homeRoute = GoRoute(
  path: homePath,
  pageBuilder: (context, state) {
    return MaterialPage(
      child: HomePage(),
    );
  },
);

final ingredientCalculatorRoute = GoRoute(
  path: ingredientCalculatorPath,
  pageBuilder: (context, state) {
    return MaterialPage(
      child: IngredientCalculator(),
    );
  },
);
