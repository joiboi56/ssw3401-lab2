import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/res/styles/app_styles.dart';

/// A section title with an optional button on the right, e.g. "View all".
class SectionHeader extends StatelessWidget {
  final String title;
  final String? action; // "?" means this value is allowed to be null
  final VoidCallback? onTap;

  const SectionHeader({
    super.key,
    required this.title,
    this.action,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 12),
      child: Row(
        children: [
          // Expanded takes the remaining space, pushing the button right.
          Expanded(child: Text(title, style: AppStyles.heading)),
          if (action != null)
            TextButton(onPressed: onTap, child: Text(action!)),
        ],
      ),
    );
  }
}
