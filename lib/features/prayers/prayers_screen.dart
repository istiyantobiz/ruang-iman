import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class PrayerCategory {
  const PrayerCategory(this.name, this.icon, this.description);
  final String name, description;
  final IconData icon;
}

class PrayerItem {
  const PrayerItem({required this.title, required this.category, required this.subtitle, required this.text, required this.reflection});
  final String title, category, subtitle, text, reflection;
}

const prayerCategories = <PrayerCategory>[
  PrayerCategory('Doa Harian', Icons.wb_sunny_rounded, 'Doa untuk mengawali dan mengakhiri hari.'),
  PrayerCategory('Doa Tradisional', Icons.church_rounded, 'Doa-doa yang dikenal dalam tradisi Gereja.'),
  PrayerCategory('Doa kepada Bunda Maria', Icons.local_florist_rounded, 'Doa bersama dan melalui perantaraan Bunda Maria.'),
  PrayerCategory('Doa kepada Para Kudus', Icons.auto_awesome_rounded, 'Memohon bantuan doa para santo dan santa.'),
  PrayerCategory('Doa dalam Kebutuhan', Icons.volunteer_activism_rounded, 'Doa saat menghadapi pergumulan dan syukur.'),
];

const samplePrayers = <PrayerItem>[
  PrayerItem(title: 'Doa Pagi', category: 'Doa Harian', subtitle: 'Mengawali hari bersama Tuhan', text: 'Allah Bapa yang Mahabaik, terima kasih atas anugerah kehidupan dan kesempatan baru pada hari ini. Bimbinglah pikiran, perkataan, dan perbuatanku agar senantiasa sesuai dengan kehendak-Mu.\\n\\nCurahkanlah Roh Kudus-Mu supaya aku mampu menjalani setiap tugas dengan penuh kasih, kesabaran, dan tanggung jawab. Semoga melalui hidupku hari ini, nama-Mu semakin dimuliakan. Demi Kristus, Tuhan dan Pengantara kami. Amin.', reflection: 'Apa satu tindakan sederhana yang dapat kulakukan hari ini sebagai ungkapan kasih kepada Tuhan dan sesama?'),
  PrayerItem(title: 'Doa Malam', category: 'Doa Harian', subtitle: 'Menutup hari dalam penyertaan Tuhan', text: 'Tuhan, Allahku, aku bersyukur atas penyertaan-Mu sepanjang hari ini. Terima kasih atas kegembiraan, perjumpaan, dan pelajaran yang kuterima. Ampunilah segala kesalahan dan kekuranganku dalam pikiran, perkataan, maupun perbuatan.\\n\\nKe dalam tangan-Mu kuserahkan diriku dan semua orang yang kucintai. Lindungilah kami sepanjang malam ini dan bangunkanlah kami esok hari dalam kesehatan dan damai-Mu. Amin.', reflection: 'Hal apa yang paling kusyukuri hari ini, dan adakah seseorang yang perlu kumaafkan?'),
  PrayerItem(title: 'Bapa Kami', category: 'Doa Tradisional', subtitle: 'Doa yang diajarkan oleh Yesus', text: 'Bapa kami yang ada di surga, dimuliakanlah nama-Mu. Datanglah Kerajaan-Mu. Jadilah kehendak-Mu di atas bumi seperti di dalam surga.\\n\\nBerilah kami rezeki pada hari ini dan ampunilah kesalahan kami, seperti kami pun mengampuni yang bersalah kepada kami. Dan janganlah masukkan kami ke dalam pencobaan, tetapi bebaskanlah kami dari yang jahat. Amin.', reflection: 'Bagian mana dari doa Bapa Kami yang paling mengundangku untuk bertumbuh hari ini?'),
  PrayerItem(title: 'Salam Maria', category: 'Doa kepada Bunda Maria', subtitle: 'Doa bersama Bunda Maria', text: 'Salam Maria, penuh rahmat, Tuhan sertamu. Terpujilah engkau di antara wanita dan terpujilah buah tubuhmu, Yesus.\\n\\nSanta Maria, Bunda Allah, doakanlah kami yang berdosa ini, sekarang dan waktu kami mati. Amin.', reflection: 'Belajar dari Bunda Maria, bagaimana aku dapat lebih terbuka pada kehendak Allah?'),
  PrayerItem(title: 'Kemuliaan', category: 'Doa Tradisional', subtitle: 'Pujian kepada Tritunggal Mahakudus', text: 'Kemuliaan kepada Bapa dan Putra dan Roh Kudus, seperti pada permulaan, sekarang, selalu, dan sepanjang segala abad. Amin.', reflection: 'Bagaimana aku dapat memuliakan Allah melalui pilihan dan tindakanku?'),
  PrayerItem(title: 'Doa Mohon Kekuatan', category: 'Doa dalam Kebutuhan', subtitle: 'Saat menghadapi kesulitan', text: 'Tuhan Yesus, Engkau mengenal segala kekhawatiran dan pergumulanku. Ketika jalan terasa berat, teguhkanlah hatiku. Ketika aku kehilangan arah, terangilah langkahku. Ketika aku merasa lemah, ingatkanlah aku bahwa kasih-Mu selalu menyertai.\\n\\nAjarlah aku untuk tetap berharap, berani melakukan yang benar, dan percaya pada penyelenggaraan-Mu. Amin.', reflection: 'Beban apa yang ingin kuserahkan kepada Tuhan dalam doa hari ini?'),
  PrayerItem(title: 'Doa Syukur', category: 'Doa dalam Kebutuhan', subtitle: 'Mengungkapkan rasa terima kasih', text: 'Ya Allah, sumber segala kebaikan, dengan rendah hati aku bersyukur atas berkat yang Engkau limpahkan. Terima kasih atas keluarga, sahabat, kesehatan, pekerjaan, dan setiap kesempatan untuk bertumbuh.\\n\\nSemoga rasa syukur ini mendorongku untuk berbagi, melayani, dan menjadi berkat bagi sesama. Demi Kristus, Tuhan kami. Amin.', reflection: 'Berkat apa yang dapat kubagikan kepada orang lain hari ini?'),
];

class PrayersScreen extends StatefulWidget {
  const PrayersScreen({super.key});
  @override
  State<PrayersScreen> createState() => _PrayersScreenState();
}

class _PrayersScreenState extends State<PrayersScreen> {
  String _selectedCategory = 'Semua';
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final prayers = samplePrayers.where((p) =>
      (_selectedCategory == 'Semua' || p.category == _selectedCategory) &&
      (p.title.toLowerCase().contains(_query.toLowerCase()) || p.subtitle.toLowerCase().contains(_query.toLowerCase()))).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Kumpulan Doa'), actions: [
        IconButton(tooltip: 'Cari doa', onPressed: _openSearch, icon: const Icon(Icons.search_rounded)),
      ]),
      body: ListView(padding: const EdgeInsets.fromLTRB(20, 20, 20, 32), children: [
        Text('MENDEKAT DALAM DOA', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.burgundy, letterSpacing: 1.4, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Text('Temukan ketenangan dalam doa', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 8),
        Text('Luangkan waktu untuk berbicara dengan Tuhan dalam setiap suasana kehidupan.', style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 22),
        _PrayerHighlight(onTap: () => _openPrayer(context, samplePrayers.first)),
        const SizedBox(height: 24),
        Text('Kategori doa', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        SizedBox(height: 112, child: ListView(scrollDirection: Axis.horizontal, children: [
          _CategoryChip(name: 'Semua', icon: Icons.apps_rounded, selected: _selectedCategory == 'Semua', onTap: () => setState(() => _selectedCategory = 'Semua')),
          ...prayerCategories.map((c) => _CategoryChip(name: c.name, icon: c.icon, selected: _selectedCategory == c.name, onTap: () => setState(() => _selectedCategory = c.name))),
        ])),
        const SizedBox(height: 18),
        Text(_selectedCategory == 'Semua' ? 'Doa pilihan' : _selectedCategory, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        if (prayers.isEmpty)
          const Padding(padding: EdgeInsets.all(20), child: Center(child: Text('Doa tidak ditemukan.')))
        else
          ...prayers.map((p) => Padding(padding: const EdgeInsets.only(bottom: 10), child: _PrayerTile(prayer: p, onTap: () => _openPrayer(context, p)))),
        const SizedBox(height: 12),
        Text('Koleksi doa akan terus dikembangkan dan ditinjau sebelum dipublikasikan.', style: Theme.of(context).textTheme.bodySmall),
      ]),
    );
  }

  void _openSearch() async {
    final result = await showSearch<String>(context: context, delegate: _PrayerSearchDelegate());
    if (result != null) setState(() => _query = result);
  }

  void _openPrayer(BuildContext context, PrayerItem prayer) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => PrayerDetailScreen(prayer: prayer)));
  }
}

class PrayerDetailScreen extends StatelessWidget {
  const PrayerDetailScreen({super.key, required this.prayer});
  final PrayerItem prayer;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(prayer.title), actions: [
      IconButton(tooltip: 'Bagikan', onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Fitur berbagi akan diaktifkan pada tahap berikutnya.'))), icon: const Icon(Icons.share_outlined)),
    ]),
    body: ListView(padding: const EdgeInsets.fromLTRB(22, 24, 22, 36), children: [
      Text(prayer.category.toUpperCase(), style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.burgundy, letterSpacing: 1.3, fontWeight: FontWeight.w700)),
      const SizedBox(height: 12),
      Text(prayer.title, style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 8),
      Text(prayer.subtitle, style: Theme.of(context).textTheme.titleMedium),
      const SizedBox(height: 22),
      Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(20)), child: Text(prayer.text, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 17, height: 1.85))),
      const SizedBox(height: 24),
      Text('Hening sejenak', style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 8),
      Text(prayer.reflection, style: Theme.of(context).textTheme.bodyLarge),
      const SizedBox(height: 22),
      OutlinedButton.icon(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Fitur favorit akan diaktifkan pada tahap berikutnya.'))), icon: const Icon(Icons.bookmark_border_rounded), label: const Text('Simpan doa')),
    ]),
  );
}

class _PrayerHighlight extends StatelessWidget {
  const _PrayerHighlight({required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.burgundy, borderRadius: BorderRadius.circular(20),
    child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(20), child: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Row(children: [Icon(Icons.favorite_rounded, color: AppColors.gold, size: 18), SizedBox(width: 8), Text('DOA HARI INI', style: TextStyle(color: AppColors.gold, letterSpacing: 1.2, fontWeight: FontWeight.w700))]),
      const SizedBox(height: 14),
      Text('Doa Pagi', style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white)),
      const SizedBox(height: 8),
      const Text('Awali hari dengan hati yang bersyukur dan berserah kepada Tuhan.', style: TextStyle(color: Colors.white, height: 1.5)),
      const SizedBox(height: 16),
      const Row(children: [Text('Daraskan doa', style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.w700)), SizedBox(width: 8), Icon(Icons.arrow_forward_rounded, color: AppColors.gold, size: 18)]),
    ]))),
  );
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.name, required this.icon, required this.selected, required this.onTap});
  final String name;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(right: 9),
    child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(16), child: Container(width: 105, padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: selected ? AppColors.burgundy : AppColors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: selected ? AppColors.burgundy : AppColors.sand)), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(icon, color: selected ? Colors.white : AppColors.burgundy, size: 25),
      const SizedBox(height: 7),
      Text(name, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: selected ? Colors.white : AppColors.cocoa, fontSize: 11, fontWeight: FontWeight.w600)),
    ]))),
  );
}

class _PrayerTile extends StatelessWidget {
  const _PrayerTile({required this.prayer, required this.onTap});
  final PrayerItem prayer;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(child: ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    leading: Container(width: 48, height: 48, decoration: BoxDecoration(color: AppColors.ivory, borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.favorite_rounded, color: AppColors.burgundy)),
    title: Text(prayer.title, style: Theme.of(context).textTheme.titleMedium),
    subtitle: Padding(padding: const EdgeInsets.only(top: 4), child: Text(prayer.subtitle)),
    trailing: const Icon(Icons.chevron_right_rounded), onTap: onTap,
  ));
}

class _PrayerSearchDelegate extends SearchDelegate<String> {
  @override String get searchFieldLabel => 'Cari doa';
  @override List<Widget>? buildActions(BuildContext context) => [IconButton(onPressed: () => query = '', icon: const Icon(Icons.clear))];
  @override Widget? buildLeading(BuildContext context) => IconButton(onPressed: () => close(context, ''), icon: const Icon(Icons.arrow_back));
  @override Widget buildResults(BuildContext context) => _results(context);
  @override Widget buildSuggestions(BuildContext context) => _results(context);
  Widget _results(BuildContext context) {
    final results = samplePrayers.where((p) => p.title.toLowerCase().contains(query.toLowerCase()) || p.category.toLowerCase().contains(query.toLowerCase()) || p.subtitle.toLowerCase().contains(query.toLowerCase())).toList();
    if (results.isEmpty) return const Center(child: Text('Doa tidak ditemukan.'));
    return ListView(children: results.map((p) => ListTile(title: Text(p.title), subtitle: Text(p.category), onTap: () => close(context, p.title))).toList());
  }
}
