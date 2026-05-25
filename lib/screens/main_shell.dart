import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/main_tab_provider.dart';
import '../utils/responsive.dart';
import '../widgets/floating_bottom_nav.dart';
import 'cart_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

/// Hosts Home / Cart / Profile with the floating glass bottom nav from Stitch.
class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MainTabProvider>(
      builder: (context, nav, _) {
        return Scaffold(
          extendBody: true,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          body: IndexedStack(
            index: nav.index,
            children: const [
              HomeScreen(),
              CartScreen(embeddedInShell: true),
              ProfileScreen(embeddedInShell: true),
            ],
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.only(
              bottom: Responsive.bottomNavBottomInset(context),
            ),
            child: FloatingBottomNav(
              currentIndex: nav.index,
              onTap: nav.setIndex,
            ),
          ),
        );
      },
    );
  }
}
