import 'package:flutter/material.dart';

import '../../../../core/theme/colors.dart';
import '../../../profile/presentation/pages/profile_page.dart';
import '../../../projects/presentation/pages/projects_page.dart';
import '../widgets/home_bottom_nav_widget.dart';

/// Home shell: bottom-nav between Projects and Profile, as required by
/// "Home / Projects Screen" + "Profile / Settings Screen".
class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _index = 0;

  static const _pages = [ProjectsPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.voidBg,
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: HomeBottomNavWidget(
        currentIndex: _index,
        onIndexChanged: (index) {
          setState(() => _index = index);
        },
      ),
    );
  }
}
