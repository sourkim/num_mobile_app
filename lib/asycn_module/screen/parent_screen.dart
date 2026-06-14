import 'package:flutter/material.dart';
import 'package:num_lesson/asycn_module/screen/Search_Screen.dart';
import 'package:num_lesson/asycn_module/screen/movie_screen.dart';
import 'package:num_lesson/asycn_module/screen/person_screen.dart';
import 'package:num_lesson/asycn_module/screen/product_screen.dart';
import 'package:num_lesson/asycn_module/screen/setting_screen.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class ParentScreen extends StatelessWidget {
  const ParentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      tabs: [
         PersistentTabConfig(
          screen: PersonScreen(),
          item: ItemConfig(
            icon: Icon(Icons.person),
            title: "Model",
            activeForegroundColor: Theme.of(context).colorScheme.primary,
          ),
        ),
         PersistentTabConfig(
          screen: MovieScreen(),
          item: ItemConfig(
            icon: Icon(Icons.movie),
            title: "Movie",
            activeForegroundColor: Theme.of(context).colorScheme.primary,
          ),
        ),
        PersistentTabConfig(
          screen: ProductScreen(),
          item: ItemConfig(
            icon: Icon(Icons.home),
            title: "Home",
            activeForegroundColor: Theme.of(context).colorScheme.primary,
          ),
        ),
        PersistentTabConfig(
          screen: SearchScreenState(),
          item: ItemConfig(
            icon: Icon(Icons.search),
            title: "Search",
            activeForegroundColor: Theme.of(context).colorScheme.primary,
          ),
        ),
        PersistentTabConfig(
          screen: SettingScreen(),
          item: ItemConfig(
            icon: Icon(Icons.settings),
            title: "Settings",
            activeForegroundColor: Theme.of(context).colorScheme.primary,
          ),
        ),
      ],
      navBarBuilder: (navBarConfig) => Style2BottomNavBar(
        navBarConfig: navBarConfig,
        navBarDecoration: NavBarDecoration(
          color: Theme.of(context).colorScheme.inverseSurface,
        ),
      ),
    );
  }
}
