import 'package:flutter/material.dart';

import '../constants/colors.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final bool available = status.toLowerCase() == "available";

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: available
            ? AppColors.success.withValues(alpha: 0.15)
            : AppColors.error.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        available ? "🟢 Available" : "🔴 Occupied",
        style: TextStyle(
          color: available
              ? AppColors.success
              : AppColors.error,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}