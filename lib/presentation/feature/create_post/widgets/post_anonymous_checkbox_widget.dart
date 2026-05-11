import 'package:ezycourse/core/theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class PostAnonymousCheckboxWidget extends StatefulWidget {
  const PostAnonymousCheckboxWidget({super.key});

  @override
  State<PostAnonymousCheckboxWidget> createState() =>
      _PostAnonymousCheckboxWidgetState();
}

class _PostAnonymousCheckboxWidgetState
    extends State<PostAnonymousCheckboxWidget> {
  bool _isAnonymous = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: GestureDetector(
        onTap: () => setState(() => _isAnonymous = !_isAnonymous),
        child: Row(
          children: [
            SizedBox(
              width: 22,
              height: 22,
              child: Checkbox(
                value: _isAnonymous,
                onChanged: (v) => setState(() => _isAnonymous = v ?? false),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                side: BorderSide(color: AppColors.grey400),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'Post anonymously',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
