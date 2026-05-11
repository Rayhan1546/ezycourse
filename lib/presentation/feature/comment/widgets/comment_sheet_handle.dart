import 'package:ezycourse/core/theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class CommentSheetHandle extends StatelessWidget {
  const CommentSheetHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: AppColors.grey300,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}
