import 'package:flutter/material.dart';
import '../../../core/theme/chatra_colors.dart';

class ChatraMainContent extends StatelessWidget {
  final Widget child;
  final int currentTabIndex;
  final ValueChanged<int> onFilterTap;
  final VoidCallback onFabTap;

  const ChatraMainContent({
    super.key,
    required this.child,
    required this.currentTabIndex,
    required this.onFilterTap,
    required this.onFabTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filters = const [
      (label: 'Chats', icon: Icons.chat_bubble_rounded),
      (label: 'Updates', icon: Icons.add_circle_outline_rounded),
      (label: 'Calls', icon: Icons.call_rounded),
      (label: 'Communities', icon: Icons.groups_rounded),
    ];

    return Expanded(
      child: Stack(
        children: [
          Column(
            children: [
              SizedBox(
                height: 54,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  itemCount: filters.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final selected = index == currentTabIndex;
                    final item = filters[index];
                    return InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () => onFilterTap(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: selected
                              ? ChatraColors.neonPurple
                              : theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: selected
                                ? ChatraColors.neonPurple
                                : theme.dividerColor,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              item.icon,
                              size: 16,
                              color: selected
                                  ? Colors.white
                                  : theme.textTheme.bodyMedium?.color,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              item.label,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: selected
                                    ? Colors.white
                                    : theme.textTheme.titleMedium?.color,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Expanded(child: child),
            ],
          ),
          Positioned(
            right: 18,
            bottom: 18,
            child: FloatingActionButton(
              onPressed: onFabTap,
              child: const Icon(Icons.edit_rounded),
            ),
          ),
        ],
      ),
    );
  }
}
