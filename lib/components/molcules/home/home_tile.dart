import 'package:flutter/material.dart';

class HomeTile extends StatelessWidget {
  const HomeTile({
    super.key,
    required this.title,
    required this.content,
    required this.onTap,
    this.cover,
  });

  /// タイトル
  final Widget title;

  /// 内容
  final Widget content;

  /// タップ時処理
  final VoidCallback onTap;

  /// カバー画像
  final Widget? cover;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ?cover,
            ListTile(title: title),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: content,
            ),
          ],
        ),
      ),
    );
  }
}
