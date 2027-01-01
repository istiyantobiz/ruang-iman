import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ruang Iman'),
        actions: [IconButton(onPressed: () {}, tooltip: 'Notifikasi', icon: const Icon(Icons.notifications_none_rounded))],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        children: [
          Text('Jumat, 1 Januari 2027', style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 4),
          Text('Hari Raya Santa Maria Bunda Allah', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 18),
          _GospelHero(onTap: () => _showMessage(context, 'Bacaan Injil', 'Halaman detail bacaan akan dihubungkan pada tahap berikutnya.')),
          const SizedBox(height: 24),
          Text('Temani perjalanan imanmu', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.12,
            children: const [
              _Shortcut(icon: Icons.menu_book_rounded, label: 'Bacaan'),
              _Shortcut(icon: Icons.favorite_rounded, label: 'Doa'),
              _Shortcut(icon: Icons.wb_sunny_rounded, label: 'Renungan'),
              _Shortcut(icon: Icons.calendar_month_rounded, label: 'Liturgi'),
              _Shortcut(icon: Icons.person_pin_rounded, label: 'Santo-Santa'),
              _Shortcut(icon: Icons.headphones_rounded, label: 'Audio'),
            ],
          ),
          const SizedBox(height: 24),
          _SectionHeader(title: 'Renungan hari ini', action: 'Lihat semua', onTap: () => _showMessage(context, 'Renungan', 'Daftar renungan akan tersedia pada tahap berikutnya.')),
          const SizedBox(height: 10),
          _FeatureCard(
            icon: Icons.wb_twilight_rounded,
            title: 'Tuhan Hadir di Tengah Hidup Kita',
            subtitle: 'Yohanes 1:1–18 · 5 menit membaca',
            onTap: () => _showMessage(context, 'Renungan hari ini', 'Detail renungan akan dihubungkan pada tahap berikutnya.'),
          ),
          const SizedBox(height: 20),
          _SectionHeader(title: 'Doa pilihan', action: 'Jelajahi doa', onTap: () => _showMessage(context, 'Kumpulan Doa', 'Koleksi doa akan dikembangkan pada tahap berikutnya.')),
          const SizedBox(height: 10),
          _FeatureCard(
            icon: Icons.volunteer_activism_rounded,
            title: 'Doa Pagi',
            subtitle: 'Mengawali hari bersama Tuhan.',
            onTap: () => _showMessage(context, 'Doa Pagi', 'Halaman detail doa akan dihubungkan pada tahap berikutnya.'),
          ),
        ],
      ),
    );
  }

  void _showMessage(BuildContext context, String title, String message) {
    showDialog<void>(context: context, builder: (_) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Tutup'))],
    ));
  }
}

class _GospelHero extends StatelessWidget {
  const _GospelHero({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.burgundy,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [const Icon(Icons.auto_awesome, color: AppColors.gold, size: 18), const SizedBox(width: 8), Text('SABDA HARI INI', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.gold, letterSpacing: 1.2, fontWeight: FontWeight.w700))]),
            const SizedBox(height: 14),
            Text('Yohanes 1:1–18', style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white)),
            const SizedBox(height: 8),
            Text('“Pada mulanya adalah Firman; Firman itu bersama-sama dengan Allah dan Firman itu adalah Allah.”', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white.withValues(alpha: .92))),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(color: AppColors.ivory, borderRadius: BorderRadius.circular(12)),
              child: const Row(mainAxisSize: MainAxisSize.min, children: [Text('Baca selengkapnya', style: TextStyle(color: AppColors.burgundy, fontWeight: FontWeight.w700)), SizedBox(width: 8), Icon(Icons.arrow_forward_rounded, size: 16, color: AppColors.burgundy)]),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Shortcut extends StatelessWidget {
  const _Shortcut({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, color: AppColors.burgundy, size: 27),
            const SizedBox(height: 8),
            Text(label, textAlign: TextAlign.center, style: Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600)),
          ]),
        ),
      ),
    );
  }
}
class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.action, required this.onTap});
  final String title;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Expanded(child: Text(title, style: Theme.of(context).textTheme.titleLarge)),
      TextButton(onPressed: onTap, child: Text(action)),
    ]);
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({required this.icon, required this.title, required this.subtitle, required this.onTap});
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(children: [
            Container(width: 54, height: 54, decoration: BoxDecoration(color: AppColors.ivory, borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: AppColors.burgundy, size: 27)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: Theme.of(context).textTheme.titleMedium), const SizedBox(height: 4), Text(subtitle, style: Theme.of(context).textTheme.bodySmall)])),
            const Icon(Icons.chevron_right_rounded, color: AppColors.muted),
          ]),
        ),
      ),
    );
  }
}
