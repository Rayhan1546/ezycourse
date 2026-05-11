import 'package:ezycourse/core/theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class MediaOptionsGridWidget extends StatelessWidget {
  const MediaOptionsGridWidget({super.key});

  static const _options = [
    (icon: Icons.photo_library_outlined, label: 'Photo Gallery'),
    (icon: Icons.video_library_outlined, label: 'Video Gallery'),
    (icon: Icons.camera_alt_outlined, label: 'Capture Photo'),
    (icon: Icons.videocam_outlined, label: 'Capture Video'),
    (icon: Icons.attach_file_outlined, label: 'File'),
    (icon: Icons.bar_chart_outlined, label: 'Poll'),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 3.2,
        children: _options
            .map((option) => _MediaOptionTile(
                  icon: option.icon,
                  label: option.label,
                ))
            .toList(),
      ),
    );
  }
}

class _MediaOptionTile extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MediaOptionTile({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.grey200),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            Icon(icon, size: 20, color: theme.primaryColor),
            const SizedBox(width: 8),
            Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.primaryColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
