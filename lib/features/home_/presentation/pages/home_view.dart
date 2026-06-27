import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import '../../../profile/presentation/pages/profile_page.dart';
import '../../../projects/presentation/pages/projects_page.dart';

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
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.bgDeep,
          border: Border(top: BorderSide(color: AppColors.fieldBorder)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _navItem(icon: FontAwesomeIcons.diagramProject, label: 'Projects', index: 0),
                _navItem(icon: FontAwesomeIcons.user, label: 'Profile', index: 1),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem({required FaIconData icon, required String label, required int index}) {
    final selected = _index == index;
    final color = selected ? AppColors.blueGlow : AppColors.white30;
    return GestureDetector(
      onTap: () => setState(() => _index = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FaIcon(icon, size: 18, color: color),
          const SizedBox(height: 4),
          Text(label, style: AppTypography.mono(size: 10, color: color, letterSpacing: 0.4)),
        ],
      ),
    );
  }
}
