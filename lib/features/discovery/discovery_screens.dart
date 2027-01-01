import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class LiturgicalCalendarScreen extends StatelessWidget {
  const LiturgicalCalendarScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Kalender Liturgi')),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      Text('TAHUN LITURGI', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.burgundy, letterSpacing: 1.4, fontWeight: FontWeight.w700)),
      const SizedBox(height: 8),
      Text('Mengenal perjalanan Gereja', style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 8),
      const Text('Jelajahi masa dan perayaan liturgi Gereja sepanjang tahun.'),
      const SizedBox(height: 20),
      const _Season('Adven', Color(0xFF704A85), 'Masa penantian dan persiapan menyambut kelahiran Tuhan.'),
      const _Season('Natal', Color(0xFFD4B477), 'Merayakan misteri kelahiran Yesus Kristus.'),
      const _Season('Masa Biasa', Color(0xFF477B5B), 'Mengikuti kehidupan dan karya pelayanan Yesus.'),
      const _Season('Prapaskah', Color(0xFF704A85), 'Masa pertobatan, doa, dan persiapan Paskah.'),
      const _Season('Paskah', Color(0xFFD4B477), 'Merayakan kebangkitan Kristus dan hidup baru.'),
      const SizedBox(height: 12),
      const Text('Informasi ini merupakan pengenalan umum. Kalender harian dan perayaan wajib akan mengikuti kalender resmi Gereja setempat setelah diverifikasi.', style: TextStyle(fontSize: 12, height: 1.5)),
    ]),
  );
}

class _Season extends StatelessWidget {
  const _Season(this.name, this.color, this.description);
  final String name, description;
  final Color color;
  @override
  Widget build(BuildContext context) => Card(margin: const EdgeInsets.only(bottom: 10), child: ListTile(contentPadding: const EdgeInsets.all(14), leading: Container(width: 12, height: 44, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8))), title: Text(name), subtitle: Text(description)));
}

class SaintInfo {
  const SaintInfo(this.name, this.feast, this.title, this.story, this.lesson);
  final String name, feast, title, story, lesson;
}
const saintItems = <SaintInfo>[
  SaintInfo('Santa Maria', '1 Januari · Santa Maria Bunda Allah', 'Bunda Yesus dan teladan iman', 'Maria menerima panggilan Allah dengan iman dan ketaatan. Ia menyimpan dan merenungkan segala perkara di dalam hatinya.', 'Teladan iman, kerendahan hati, dan keterbukaan pada kehendak Allah.'),
  SaintInfo('Santo Yosef', '19 Maret', 'Pelindung Keluarga Kudus', 'Yosef setia melindungi dan mendampingi Maria serta Yesus melalui tindakan nyata.', 'Teladan tanggung jawab, kerja, dan kesetiaan.'),
  SaintInfo('Santo Fransiskus dari Assisi', '4 Oktober', 'Saudara bagi semua ciptaan', 'Fransiskus menghayati kesederhanaan, damai, dan kasih kepada kaum miskin serta seluruh ciptaan.', 'Teladan kesederhanaan, perdamaian, dan kepedulian terhadap ciptaan.'),
  SaintInfo('Santa Teresa dari Kalkuta', '5 September', 'Melayani Kristus dalam diri kaum kecil', 'Teresa mengabdikan hidup untuk melayani orang miskin dan mereka yang tersisih.', 'Teladan pelayanan, belas kasih, dan perhatian kepada sesama.'),
];

class SaintsScreen extends StatelessWidget {
  const SaintsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Santo-Santa')),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      Text('SAKSI IMAN', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.burgundy, letterSpacing: 1.4, fontWeight: FontWeight.w700)),
      const SizedBox(height: 8),
      Text('Belajar dari para kudus', style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 8),
      const Text('Kisah hidup dan teladan yang menginspirasi perjalanan iman.'),
      const SizedBox(height: 18),
      ...saintItems.map((saint) => Card(
        margin: const EdgeInsets.only(bottom: 10),
        child: ListTile(
          contentPadding: const EdgeInsets.all(14),
          leading: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(color: AppColors.ivory, borderRadius: BorderRadius.circular(14)),
            child: const Icon(Icons.person_rounded, color: AppColors.burgundy, size: 29),
          ),
          title: Text(saint.name),
          subtitle: Text('${saint.feast}\\n${saint.title}'),
          isThreeLine: true,
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () => Navigator.push(context, MaterialPageRoute<void>(
            builder: (_) => SaintDetailScreen(saint: saint),
          )),
        ),
      )),
      const SizedBox(height: 8),
      const Text('Data singkat ini merupakan materi pengenalan dan perlu ditinjau berdasarkan sumber Gereja yang tepercaya.', style: TextStyle(fontSize: 12)),
    ]),
  );
}

class SaintDetailScreen extends StatelessWidget {
  const SaintDetailScreen({super.key, required this.saint});
  final SaintInfo saint;
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text(saint.name)), body: ListView(padding: const EdgeInsets.all(22), children: [
    Center(child: Container(width: 96, height: 96, decoration: BoxDecoration(color: AppColors.ivory, borderRadius: BorderRadius.circular(28)), child: const Icon(Icons.person_rounded, size: 56, color: AppColors.burgundy))),
    const SizedBox(height: 20),
    Text(saint.name, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineMedium),
    const SizedBox(height: 8),
    Text(saint.feast, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
    const SizedBox(height: 24),
    Text(saint.title, style: Theme.of(context).textTheme.titleLarge),
    const SizedBox(height: 8),
    Text(saint.story, style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.7)),
    const SizedBox(height: 20),
    Text('Teladan iman', style: Theme.of(context).textTheme.titleLarge),
    const SizedBox(height: 8),
    Text(saint.lesson, style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.7)),
  ]));
}

class AudioScreen extends StatefulWidget {
  const AudioScreen({super.key});
  @override
  State<AudioScreen> createState() => _AudioScreenState();
}
class _AudioScreenState extends State<AudioScreen> {
  int selected = 0;
  bool playing = false;
  static const tracks = [
    ('Doa Pagi', 'Doa harian', '3:45'),
    ('Doa Malam', 'Doa harian', '4:10'),
    ('Renungan: Menemukan Damai', 'Renungan audio', '6:30'),
    ('Rosario – Peristiwa Gembira', 'Doa Rosario', '18:00'),
  ];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Audio')),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      Text('DENGARKAN DAN HENING', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.burgundy, letterSpacing: 1.4, fontWeight: FontWeight.w700)),
      const SizedBox(height: 8),
      Text('Teman dalam keheningan', style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 8),
      const Text('Koleksi audio doa dan renungan untuk menemani waktu pribadi bersama Tuhan.'),
      const SizedBox(height: 24),
      Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: AppColors.burgundy, borderRadius: BorderRadius.circular(22)), child: Column(children: [
        const Icon(Icons.headphones_rounded, color: AppColors.gold, size: 62),
        const SizedBox(height: 16),
        Text(tracks[selected].$1, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white)),
        const SizedBox(height: 5),
        Text(tracks[selected].$2, style: const TextStyle(color: Colors.white70)),
        const SizedBox(height: 18),
        Slider(value: playing ? .35 : 0, onChanged: (_) {}, activeColor: AppColors.gold, inactiveColor: Colors.white30),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('00:00', style: TextStyle(color: Colors.white70)), Text(tracks[selected].$3, style: const TextStyle(color: Colors.white70))]),
        const SizedBox(height: 8),
        IconButton.filled(onPressed: () => setState(() => playing = !playing), style: IconButton.styleFrom(backgroundColor: AppColors.ivory, foregroundColor: AppColors.burgundy), iconSize: 34, icon: Icon(playing ? Icons.pause_rounded : Icons.play_arrow_rounded)),
        const SizedBox(height: 8),
        const Text('Pratinjau antarmuka — audio belum diputar.', style: TextStyle(color: Colors.white70, fontSize: 11)),
      ])),
      const SizedBox(height: 24),
      Text('Daftar audio', style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 10),
      ...List.generate(tracks.length, (i) => Card(child: ListTile(leading: const Icon(Icons.play_circle_outline_rounded, color: AppColors.burgundy), title: Text(tracks[i].$1), subtitle: Text(tracks[i].$2 + ' · ' + tracks[i].$3), trailing: Icon(selected == i ? Icons.equalizer_rounded : Icons.chevron_right_rounded, color: AppColors.burgundy), onTap: () => setState(() { selected = i; playing = false; })))),
      const SizedBox(height: 8),
      Text('Audio akan dihubungkan ke berkas yang memiliki izin penggunaan atau diproduksi khusus untuk Ruang Iman.', style: Theme.of(context).textTheme.bodySmall),
    ]),
  );
}
