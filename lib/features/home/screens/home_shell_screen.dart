import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/chatra_bottom_nav.dart';
import '../widgets/chatra_main_content.dart';
import '../widgets/chatra_top_header.dart';

class HomeShellScreen extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const HomeShellScreen({
    super.key,
    required this.navigationShell,
  });

  void _onBranchTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ChatraTopHeader(
            onSearchTap: () => context.push('/contacts'),
            onCameraTap: () => context.push('/create-status'),
          ),
          ChatraMainContent(
            currentTabIndex: navigationShell.currentIndex,
            onFilterTap: (idx) {
              if (idx == 3) {
                context.push('/communities');
              } else {
                _onBranchTap(idx);
              }
            },
            onFabTap: () => context.push('/contacts'),
            child: navigationShell,
          ),
          ChatraBottomNav(
            currentIndex: navigationShell.currentIndex,
            onTap: _onBranchTap,
          ),
        ],
      ),
    );
  }
}
