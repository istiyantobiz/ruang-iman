import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.onOpenReadings, this.onOpenPrayers, this.onOpenReflections, this.onOpenLiturgy, this.onOpenSaints, this.onOpenAudio});

  final VoidCallback? onOpenReadings;
  final VoidCallback? onOpenPrayers;
  final VoidCallback? onOpenReflections;
  final VoidCallback? onOpenLiturgy;
  final VoidCallback? onOpenSaints;
  final VoidCallback? onOpenAudio;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ruang Iman'),
        actions: [
          IconButton(
            onPressed: () => _showInfo(context, 'Notifikasi',
                'Notifikasi bacaan dan renungan akan diaktifkan pada tahap integrasi.'),
            tooltip: 'Notifikasi',
            icon: const Icon(Icons.notifications_none_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        children: [
          Text('Jumat, 1 Januari 2027',
              style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 5),
          Text('Hari Raya Santa Maria Bunda Allah',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 20),
          _GospelHero(
            onTap: () => _showInfo(context, 'Sabda Hari Ini',
                'Detail bacaan akan dihubungkan dengan sumber bacaan liturgi resmi pada tahap integrasi.'),
          ),
          const SizedBox(height: 28),
          Text('Temani perjalanan imanmu',
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 14),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.02,
            children: [
              _Shortcut(icon: Icons.menu_book_rounded, label: 'Bacaan',
                  onTap: onOpenReadings ?? () => _showInfo(context, 'Bacaan', 'Koleksi bacaan Kitab Suci dan Misa harian sedang dikembangkan.')),
              _Shortcut(icon: Icons.favorite_rounded, label: 'Doa',
                  onTap: onOpenPrayers ?? () => _showInfo(context, 'Doa', 'Kumpulan doa Katolik sedang dikembangkan.')),
              _Shortcut(icon: Icons.wb_sunny_rounded, label: 'Renungan',
                  onTap: onOpenReflections ?? () => _showInfo(context, 'Renungan', 'Renungan harian sedang dikembangkan.')),
              _Shortcut(icon: Icons.calendar_month_rounded, label: 'Liturgi',
                  onTap: onOpenLiturgy ?? () => _showInfo(context, 'Kalender Liturgi', 'Kalender liturgi akan menampilkan perayaan dan warna liturgi setiap hari.')),
              _Shortcut(icon: Icons.person_pin_rounded, label: 'Santo-Santa',
                  onTap: onOpenSaints ?? () => _showInfo(context, 'Santo-Santa', 'Kisah dan teladan para santo dan santa sedang disiapkan.')),
              _Shortcut(icon: Icons.headphones_rounded, label: 'Audio',
                  onTap: onOpenAudio ?? () => _showInfo(context, 'Audio', 'Fitur audio doa dan renungan akan dikembangkan.')),
            ],
          ),
          const SizedBox(height: 28),
          _SectionHeader(
            title: 'Renungan hari ini',
            action: 'Lihat semua',
            onTap: onOpenReflections ?? () => _showInfo(context, 'Renungan', 'Daftar renungan akan tersedia pada tahap berikutnya.'),
          ),
          const SizedBox(height: 12),
          _FeatureCard(
            icon: Icons.wb_twilight_rounded,
            title: 'Tuhan Hadir di Tengah Hidup Kita',
            subtitle: 'Yohanes 1:1–18 · 5 menit membaca',
            onTap: onOpenReflections ?? () => _showInfo(context, 'Renungan hari ini',
                'Renungan terverifikasi akan dimuat dari backend.'),
          ),
          const SizedBox(height: 24),
          _SectionHeader(
            title: 'Doa pilihan',
            action: 'Jelajahi doa',
            onTap: onOpenPrayers ?? () => _showInfo(context, 'Kumpulan Doa', 'Koleksi doa akan dikembangkan pada tahap berikutnya.'),
          ),
          const SizedBox(height: 12),
          _FeatureCard(
            icon: Icons.volunteer_activism_rounded,
            title: 'Doa Pagi',
            subtitle: 'Mengawali hari bersama Tuhan.',
            onTap: () => _showInfo(context, 'Doa Pagi',
                'Konten doa akan dikelola melalui backend Ruang Iman.'),
          ),
          const SizedBox(height: 24),
          _SectionHeader(
            title: 'Santo-Santa pilihan',
            action: 'Lihat semua',
            onTap: () => _showInfo(context, 'Santo-Santa', 'Koleksi santo dan santa akan dikembangkan pada tahap berikutnya.'),
          ),
          const SizedBox(height: 12),
          _FeatureCard(
            icon: Icons.church_rounded,
            title: 'Santa Maria Bunda Allah',
            subtitle: 'Bunda Yesus dan teladan iman serta ketaatan.',
            onTap: () => _showInfo(context, 'Santa Maria Bunda Allah',
                'Profil santo dan santa akan dilengkapi dengan sumber referensi yang dapat diverifikasi.'),
          ),
        ],
      ),
    );
  }

  void _showInfo(BuildContext context, String title, String message) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }
}

class _GospelHero extends StatelessWidget {
  const _GospelHero({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.burgundy,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                const Icon(Icons.auto_awesome, color: AppColors.gold, size: 18),
                const SizedBox(width: 8),
                Text('SABDA HARI INI',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.gold,
                        letterSpacing: 1.4,
                        fontWeight: FontWeight.w700)),
              ]),
              const SizedBox(height: 18),
              Text('Yohanes 1:1–18',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white, fontSize: 27)),
              const SizedBox(height: 10),
              Text(
                '“Pada mulanya adalah Firman; Firman itu bersama-sama dengan Allah dan Firman itu adalah Allah.”',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.white.withValues(alpha: .94)),
              ),
              const SizedBox(height: 20),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                    color: AppColors.ivory,
                    borderRadius: BorderRadius.circular(14)),
                child: const Row(mainAxisSize: MainAxisSize.min, children: [
                  Text('Baca selengkapnya',
                      style: TextStyle(
                          color: AppColors.burgundy,
                          fontWeight: FontWeight.w700)),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward_rounded,
                      size: 17, color: AppColors.burgundy),
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Shortcut extends StatelessWidget {
  const _Shortcut(
      {required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, color: AppColors.burgundy, size: 30),
            const SizedBox(height: 10),
            Text(label,
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(fontWeight: FontWeight.w600)),
          ]),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(
      {required this.title, required this.action, required this.onTap});
  final String title;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge)),
      TextButton(onPressed: onTap, child: Text(action)),
    ]);
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard(
      {required this.icon,
      required this.title,
      required this.subtitle,
      required this.onTap});
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                  color: AppColors.ivory,
                  borderRadius: BorderRadius.circular(14)),
              child: Icon(icon, color: AppColors.burgundy, size: 29),
            ),
            const SizedBox(width: 14),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(title,
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 5),
                  Text(subtitle,
                      style: Theme.of(context).textTheme.bodySmall),
                ])),
            const Icon(Icons.chevron_right_rounded, color: AppColors.muted),
          ]),
        ),
      ),
    );
  }
}
