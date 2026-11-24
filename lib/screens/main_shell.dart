import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/app_localizations.dart';
import '../utils/motion_utils.dart';
import '../widgets/common/center_fab_nav_bar.dart';
import '../widgets/common/responsive_center.dart';
import 'chart_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'report_screen.dart';

/// Khung điều hướng chính duy nhất: [CenterFabNavBar] (4 tab + nút "+" ở giữa) + [IndexedStack].
/// Giữ nguyên trạng thái của cả 4 tab khi chuyển đổi, kèm chuyển cảnh mượt (F-01)
/// và hiệu ứng container transform từ nút "+" sang màn Thêm giao dịch (F-02).
class MainShell extends StatefulWidget {
  final int initialIndex;
  const MainShell({super.key, this.initialIndex = 0});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell>
    with SingleTickerProviderStateMixin {
  late int _selectedIndex = widget.initialIndex;
  late final AnimationController _tabFadeController = AnimationController(
    vsync: this,
    duration: MotionUtils.fast,
    value: 1.0,
  );
  late final Animation<double> _tabOpacity = Tween<double>(begin: 0.82, end: 1.0)
      .animate(
        CurvedAnimation(parent: _tabFadeController, curve: Curves.easeOut),
      );

  static const List<Widget> _tabs = <Widget>[
    HomeScreen(),
    ChartScreen(),
    ReportScreen(),
    ProfileScreen(),
  ];

  @override
  void dispose() {
    _tabFadeController.dispose();
    super.dispose();
  }

  void _onSelectTab(int index) {
    if (index == _selectedIndex) return;
    HapticFeedback.selectionClick();
    setState(() => _selectedIndex = index);
    if (MotionUtils.isReduced(context)) {
      _tabFadeController.value = 1.0;
    } else {
      _tabFadeController.forward(from: 0.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: ResponsiveCenter(
        maxWidth: 840,
        child: FadeTransition(
          opacity: _tabOpacity,
          child: IndexedStack(index: _selectedIndex, children: _tabs),
        ),
      ),
      bottomNavigationBar: CenterFabNavBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onSelectTab,
        addTooltip: 'Thêm giao dịch',
        items: <CenterFabNavItem>[
          CenterFabNavItem(
            icon: Icons.description_outlined,
            selectedIcon: Icons.description,
            label: l10n?.navHome ?? 'Trang chủ',
          ),
          CenterFabNavItem(
            icon: Icons.pie_chart_outline,
            selectedIcon: Icons.pie_chart,
            label: l10n?.navChart ?? 'Biểu đồ',
          ),
          CenterFabNavItem(
            icon: Icons.assignment_outlined,
            selectedIcon: Icons.assignment,
            label: l10n?.navReport ?? 'Báo cáo',
          ),
          CenterFabNavItem(
            icon: Icons.person_outline,
            selectedIcon: Icons.person,
            label: l10n?.navProfile ?? 'Tôi',
          ),
        ],
      ),
    );
  }
}
