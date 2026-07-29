import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:pokemon_sleep_portal/pages/home_page.dart';

/// 専用パス
const rootPath = '/';
const homePath = '/home';

/// 大元のルーター
final router = GoRouter(
  initialLocation: homePath,
  routes: [
    GoRoute(
      path: rootPath,
      builder: (context, state) => const SizedBox.shrink(),
    ),
    homeRoute,
  ],
);

/// それぞれのルーター
final homeRoute = GoRoute(
  path: homePath,
  pageBuilder: (context, state) => const MaterialPage(
    child: HomePage(),
  ),
);
