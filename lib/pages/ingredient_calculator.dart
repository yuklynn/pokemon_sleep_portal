import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class IngredientCalculator extends ConsumerStatefulWidget {
  const IngredientCalculator({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _IngredientCalculatorState();
}

class _IngredientCalculatorState extends ConsumerState<IngredientCalculator> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('食材計算ツール'), // TODO:
      ),
      body: Container(),
    );
  }
}
