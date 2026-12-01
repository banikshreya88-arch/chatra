import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/chatra_colors.dart';

class ChatraTopHeader extends StatelessWidget {
  final VoidCallback onSearchTap;
  final VoidCallback onCameraTap;

  const ChatraTopHeader({
    super.key,
    required this.onSearchTap,
    required this.onCameraTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 12, 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(bottom: BorderSide(color: theme.dividerColor, width: 1)),
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                AppConstants.logoAssetPath,
                width: 42,
                height: 42,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  ShaderMask(
                    shaderCallback: (bounds) =>
                        ChatraColors.brandGradient.createShader(bounds),
                    child: const Text(
                      AppConstants.appName,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.1,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Text(
                    AppConstants.tagline,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontSize: 11,
                      color: ChatraColors.cyanGlow,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: onSearchTap,
              icon: const Icon(Icons.search_rounded),
              tooltip: 'Search',
            ),
            IconButton(
              onPressed: onCameraTap,
              icon: const Icon(Icons.camera_alt_outlined),
              tooltip: 'Camera',
            ),
          ],
        ),
      ),
    );
  }
}
