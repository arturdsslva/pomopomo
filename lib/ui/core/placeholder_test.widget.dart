import 'package:flutter/material.dart';

class PlaceHolderTest extends StatelessWidget {
  final String title;
  final String mark;
  const PlaceHolderTest({super.key, required this.title, required this.mark});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title, style: theme.textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(
            'We are at mark $mark',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
