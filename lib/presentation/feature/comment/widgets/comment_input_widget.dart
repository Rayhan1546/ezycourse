import 'package:ezycourse/core/theme/colors/app_colors.dart';
import 'package:ezycourse/core/widgets/app_text_field.dart';
import 'package:flutter/material.dart';

class CommentInputWidget extends StatelessWidget {
  final TextEditingController controller;
  final double bottomInset;
  final VoidCallback onSend;
  final bool isSubmitting;

  const CommentInputWidget({
    super.key,
    required this.controller,
    required this.bottomInset,
    required this.onSend,
    this.isSubmitting = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(12, 8, 12, 12 + bottomInset),
        child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.grey200,
              child: const Icon(
                Icons.person,
                color: AppColors.grey400,
                size: 26,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.grey200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: AppTextField(
                  controller: controller,
                  hint: 'Write a Comment',
                  enabled: !isSubmitting,
                  textInputAction: TextInputAction.send,
                  style: TextStyle(color: theme.primaryColor),
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: isSubmitting ? null : onSend,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isSubmitting ? AppColors.grey300 : theme.primaryColor,
                  shape: BoxShape.circle,
                ),
                child: isSubmitting
                    ? const Padding(
                        padding: EdgeInsets.all(12),
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(
                        Icons.send_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
