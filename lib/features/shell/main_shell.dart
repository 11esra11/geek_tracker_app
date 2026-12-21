import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';

class _Dest {
  final int branch; // app.dart içindeki StatefulShellBranch sırası
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  const _Dest(this.branch, this.icon, this.selectedIcon, this.label);
}

const _topDestinations = [
  _Dest(0, Icons.home_rounded, Icons.home_rounded, 'Evrenler'),
  _Dest(1, Icons.play_circle_outline_rounded, Icons.play_circle_rounded, 'Sıradaki'),
  _Dest(2, Icons.bookmarks_outlined, Icons.bookmarks, 'Etiketler'),
  _Dest(3, Icons.calendar_month_outlined, Icons.calendar_month, 'Takvim'),
  _Dest(4, Icons.analytics_outlined, Icons.analytics, 'İstatistik'),
];

const _bottomDestinations = [
  _Dest(5, Icons.cloud_done_outlined, Icons.cloud_done, 'Hesap'),
  _Dest(6, Icons.settings_outlined, Icons.settings, 'Ayarlar'),
];

class MainShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const MainShell({super.key, required this.navigationShell});

  void _go(int branch) => navigationShell.goBranch(
        branch,
        initialLocation: branch == navigationShell.currentIndex,
      );

  @override
  Widget build(BuildContext context) {
    final current = navigationShell.currentIndex;

    return Scaffold(
      body: Row(
        children: [
          _SideBar(
            currentIndex: current,
            onSelected: _go,
          ),
          Expanded(child: navigationShell),
        ],
      ),
    );
  }
}

class _SideBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onSelected;
  const _SideBar({required this.currentIndex, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    Widget item(_Dest d) => _RailItem(
          dest: d,
          selected: d.branch == currentIndex,
          onTap: () => onSelected(d.branch),
        );

    return Container(
      width: 84,
      decoration: const BoxDecoration(
        color: AppColors.sidebar,
        border: Border(right: BorderSide(color: Color(0x14FFFFFF))),
      ),
      child: SafeArea(
        right: false,
        child: Column(
          children: [
            const SizedBox(height: 14),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: [primary, Colors.deepPurple.shade900],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Icon(Icons.auto_awesome, size: 22, color: Colors.white),
            ),
            const SizedBox(height: 18),
            // Orta kısım kaydırılabilir: alçak ekranlarda taşma olmaz.
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [for (final d in _topDestinations) item(d)],
              ),
            ),
            const Divider(height: 1, indent: 16, endIndent: 16, color: Color(0x14FFFFFF)),
            const SizedBox(height: 6),
            for (final d in _bottomDestinations) item(d),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _RailItem extends StatelessWidget {
  final _Dest dest;
  final bool selected;
  final VoidCallback onTap;
  const _RailItem({
    required this.dest,
    required this.selected,
    required this.onTap,
  });

    @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final fg = selected ? primary : theme.colorScheme.onSurfaceVariant;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              padding: const EdgeInsets.symmetric(vertical: 9),
              decoration: BoxDecoration(
                color: selected
                    ? primary.withValues(alpha: 0.14)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: Icon(selected ? dest.selectedIcon : dest.icon,
                        size: 24, color: fg),
                  ),
                  const SizedBox(height: 4),
                  Center(
                    child: Text(
                      dest.label,
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10.5,
                        color: fg,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Sol kenardaki ince vurgu çizgisi
            Positioned.fill(
              child: Align(
                alignment: Alignment.centerLeft,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 3.5,
                  height: selected ? 28 : 0,
                  decoration: BoxDecoration(
                    color: primary,
                    borderRadius: const BorderRadius.horizontal(
                      right: Radius.circular(4),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}