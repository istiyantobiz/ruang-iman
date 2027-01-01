import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../readings/readings_screen.dart';
import '../prayers/prayers_screen.dart';
import '../reflections/reflections_screen.dart';
import '../discovery/discovery_screens.dart';
import 'home_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static const _titles = ['Beranda', 'Bacaan', 'Doa', 'Renungan', 'Saya'];
  static const _icons = [
    Icons.home_rounded,
    Icons.menu_book_rounded,
    Icons.favorite_rounded,
    Icons.wb_sunny_rounded,
    Icons.person_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          HomeScreen(
            onOpenReadings: () => setState(() => _index = 1),
            onOpenPrayers: () => setState(() => _index = 2),
            onOpenReflections: () => setState(() => _index = 3),
            onOpenLiturgy: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const LiturgicalCalendarScreen())),
            onOpenSaints: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const SaintsScreen())),
            onOpenAudio: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const AudioScreen())),
            onOpenLiturgy: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const LiturgicalCalendarScreen())),
            onOpenSaints: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const SaintsScreen())),
            onOpenAudio: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const AudioScreen())),
          ),
          const ReadingsScreen(),
          const PrayersScreen(),
          const ReflectionsScreen(),
          const _ComingSoonScreen(
            title: 'Profil',
            icon: Icons.person_rounded,
            description: 'Pengaturan dan koleksi pribadi Anda.',
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        backgroundColor: Theme.of(context).colorScheme.surface,
        indicatorColor: AppColors.burgundy.withValues(alpha: .12),
        destinations: List.generate(
          _titles.length,
          (i) => NavigationDestination(
            icon: Icon(_icons[i]),
            label: _titles[i],
          ),
        ),
      ),
    );
  }
}

class _ComingSoonScreen extends StatelessWidget {
  const _ComingSoonScreen({
    required this.title,
    required this.icon,
    required this.description,
  });
  final String title;
  final IconData icon;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: 64, color: AppColors.burgundy),
            const SizedBox(height: 16),
            Text(title, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(description, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            const Chip(label: Text('Segera hadir')),
          ]),
        ),
      ),
    );
  }
}
