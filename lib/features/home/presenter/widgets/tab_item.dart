import 'package:flutter/material.dart';

class TabItem extends StatelessWidget {
  new({super.key, required this.isSelected, required this.title});
  String title;
  bool isSelected;
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Text(
        title,
        style: isSelected
            ? textTheme.bodyLarge?.copyWith(fontWeight: .bold)
            : textTheme.titleSmall,
      ),
    );
  }
}
