import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class ReadingItem {
  const ReadingItem({required this.title, required this.reference, required this.subtitle, required this.icon, required this.summary, required this.text});
  final String title, reference, subtitle, summary, text;
  final IconData icon;
}

const sampleReadings = <ReadingItem>[
  ReadingItem(title: 'Bacaan Pertama', reference: 'Bilangan 6:22–27', subtitle: 'Berkat Tuhan bagi umat-Nya', icon: Icons.menu_book_rounded, summary: 'Allah mengajarkan Harun dan anak-anaknya untuk memberkati bangsa Israel.', text: 'Tuhan berfirman kepada Musa: “Katakanlah kepada Harun dan anak-anaknya: Beginilah harus kamu memberkati orang Israel.”\n\n“TUHAN memberkati engkau dan melindungi engkau; TUHAN menyinari engkau dengan wajah-Nya dan memberi engkau kasih karunia.”'),
  ReadingItem(title: 'Mazmur Tanggapan', reference: 'Mazmur 67:2–3, 5, 6, 8', subtitle: 'Kiranya Allah mengasihani dan memberkati kita', icon: Icons.music_note_rounded, summary: 'Umat diajak bersukacita karena Allah memimpin bangsa-bangsa.', text: 'Kiranya Allah mengasihani dan memberkati kita, kiranya Ia menyinari kita dengan wajah-Nya, supaya jalan-Mu dikenal di bumi, dan keselamatan-Mu di antara segala bangsa.'),
  ReadingItem(title: 'Bacaan Kedua', reference: 'Galatia 4:4–7', subtitle: 'Kita telah diangkat menjadi anak Allah', icon: Icons.menu_book_rounded, summary: 'Dalam kepenuhan waktu, Allah mengutus Putra-Nya untuk menebus kita.', text: 'Tetapi setelah genap waktunya, Allah mengutus Anak-Nya, yang lahir dari seorang perempuan dan takluk kepada hukum Taurat. Ia diutus untuk menebus mereka yang takluk kepada hukum Taurat, supaya kita diterima menjadi anak.'),
  ReadingItem(title: 'Bacaan Injil', reference: 'Lukas 2:16–21', subtitle: 'Para gembala menjumpai Maria, Yusuf, dan Sang Bayi', icon: Icons.auto_awesome_rounded, summary: 'Para gembala datang dan menemukan Maria, Yusuf, dan bayi Yesus.', text: 'Lalu mereka cepat-cepat berangkat dan menjumpai Maria dan Yusuf dan bayi itu, yang sedang berbaring di dalam palungan. Dan ketika mereka melihat-Nya, mereka memberitahukan apa yang telah dikatakan kepada mereka tentang Anak itu.'),
];

class ReadingsScreen extends StatelessWidget {
  const ReadingsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Bacaan'), actions: [IconButton(tooltip: 'Cari bacaan', onPressed: () => showSearch<ReadingItem?>(context: context, delegate: _ReadingSearchDelegate()), icon: const Icon(Icons.search_rounded))]),
    body: ListView(padding: const EdgeInsets.fromLTRB(20, 20, 20, 32), children: [
      Text('BACAAN KITAB SUCI', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.burgundy, letterSpacing: 1.4, fontWeight: FontWeight.w700)),
      const SizedBox(height: 8),
      Text('Dengarkan Sabda Tuhan', style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 8),
      Text('Temukan bacaan, renungkan Sabda, dan bawa pesannya dalam kehidupan sehari-hari.', style: Theme.of(context).textTheme.bodyMedium),
      const SizedBox(height: 22),
      _TodayReadingCard(onTap: () => _openReading(context, sampleReadings.last)),
      const SizedBox(height: 24),
      Text('Susunan bacaan', style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 12),
      ...sampleReadings.map((item) => Padding(padding: const EdgeInsets.only(bottom: 10), child: _ReadingTile(item: item, onTap: () => _openReading(context, item)))),
      const SizedBox(height: 12),
      Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: AppColors.sand.withValues(alpha: .55), borderRadius: BorderRadius.circular(14)), child: const Text('Catatan: konten pada versi pengembangan ini adalah data contoh untuk menguji tampilan. Bacaan liturgi final akan diverifikasi dan dihubungkan ke sumber resmi sebelum publikasi.', style: TextStyle(fontSize: 12, height: 1.45))),
    ]),
  );
  void _openReading(BuildContext context, ReadingItem item) => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ReadingDetailScreen(item: item)));
}

class ReadingDetailScreen extends StatelessWidget {
  const ReadingDetailScreen({super.key, required this.item});
  final ReadingItem item;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(item.title)),
    body: ListView(padding: const EdgeInsets.fromLTRB(22, 24, 22, 36), children: [
      Text('SABDA TUHAN', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.burgundy, letterSpacing: 1.4, fontWeight: FontWeight.w700)),
      const SizedBox(height: 12),
      Text(item.reference, style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 8),
      Text(item.subtitle, style: Theme.of(context).textTheme.titleMedium),
      const SizedBox(height: 20),
      Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)), child: Text(item.text, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 17, height: 1.8))),
      const SizedBox(height: 20),
      Text('Untuk direnungkan', style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 8),
      Text(item.summary, style: Theme.of(context).textTheme.bodyLarge),
      const SizedBox(height: 20),
      OutlinedButton.icon(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Fitur simpan bacaan akan hadir pada tahap berikutnya.'))), icon: const Icon(Icons.bookmark_border_rounded), label: const Text('Simpan bacaan')),
      const SizedBox(height: 10),
      OutlinedButton.icon(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Fitur berbagi akan hadir pada tahap berikutnya.'))), icon: const Icon(Icons.share_outlined), label: const Text('Bagikan')),
      const SizedBox(height: 18),
      Text('Teks di halaman ini merupakan contoh untuk pengembangan antarmuka, bukan transkripsi resmi bacaan liturgi.', style: Theme.of(context).textTheme.bodySmall),
    ]),
  );
}

class _TodayReadingCard extends StatelessWidget {
  const _TodayReadingCard({required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.burgundy, borderRadius: BorderRadius.circular(20),
    child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(20), child: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Row(children: [Icon(Icons.auto_awesome, color: AppColors.gold, size: 18), SizedBox(width: 8), Text('INJIL HARI INI', style: TextStyle(color: AppColors.gold, letterSpacing: 1.2, fontWeight: FontWeight.w700))]),
      const SizedBox(height: 14),
      Text('Lukas 2:16–21', style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white)),
      const SizedBox(height: 8),
      const Text('Para gembala menjumpai Maria, Yusuf, dan Sang Bayi.', style: TextStyle(color: Colors.white, height: 1.5)),
      const SizedBox(height: 16),
      const Row(children: [Text('Buka bacaan', style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.w700)), SizedBox(width: 8), Icon(Icons.arrow_forward_rounded, color: AppColors.gold, size: 18)]),
    ]))),
  );
}

class _ReadingTile extends StatelessWidget {
  const _ReadingTile({required this.item, required this.onTap});
  final ReadingItem item;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(child: ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    leading: Container(width: 46, height: 46, decoration: BoxDecoration(color: AppColors.ivory, borderRadius: BorderRadius.circular(13)), child: Icon(item.icon, color: AppColors.burgundy)),
    title: Text(item.title, style: Theme.of(context).textTheme.titleMedium),
    subtitle: Padding(padding: const EdgeInsets.only(top: 4), child: Text(item.reference + '\n' + item.subtitle)),
    isThreeLine: true, trailing: const Icon(Icons.chevron_right_rounded), onTap: onTap,
  ));
}

class _ReadingSearchDelegate extends SearchDelegate<ReadingItem?> {
  @override String get searchFieldLabel => 'Cari judul atau referensi';
  @override List<Widget>? buildActions(BuildContext context) => [IconButton(onPressed: () => query = '', icon: const Icon(Icons.clear))];
  @override Widget? buildLeading(BuildContext context) => IconButton(onPressed: () => close(context, null), icon: const Icon(Icons.arrow_back));
  @override Widget buildResults(BuildContext context) => _results(context);
  @override Widget buildSuggestions(BuildContext context) => _results(context);
  Widget _results(BuildContext context) {
    final results = sampleReadings.where((item) => item.title.toLowerCase().contains(query.toLowerCase()) || item.reference.toLowerCase().contains(query.toLowerCase()) || item.subtitle.toLowerCase().contains(query.toLowerCase())).toList();
    if (results.isEmpty) return const Center(child: Text('Bacaan tidak ditemukan.'));
    return ListView(children: results.map((item) => ListTile(title: Text(item.title), subtitle: Text(item.reference), trailing: const Icon(Icons.chevron_right), onTap: () { close(context, item); Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ReadingDetailScreen(item: item))); })).toList());
  }
}
