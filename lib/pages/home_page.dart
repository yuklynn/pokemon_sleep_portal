import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pokemon_sleep_portal/components/molcules/home/home_tile.dart';
import 'package:pokemon_sleep_portal/router/router.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primaryContainer,
        title: const Text('Pokémon Sleep ポータル'), // TODO:
      ),
      body: ListView(
        children: [
          // 食材計算ツール
          HomeTile(
            title: Text('食材計算ツール'), // TODO:
            content: Text('1週間で必要な食材を計算します。'), // TODO:
            onTap: () {
              context.push(
                [
                  ingredientCalculatorPath,
                ].join(),
              );
            },
          ),
        ],
      ),
    );
  }
}
