import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class ReflectionItem {
  const ReflectionItem({required this.title, required this.reference, required this.category, required this.readTime, required this.excerpt, required this.body, required this.question});
  final String title, reference, category, readTime, excerpt, body, question;
}

const reflections = <ReflectionItem>[
  ReflectionItem(title: 'Tuhan Hadir di Tengah Hidup Kita', reference: 'Yohanes 1:1–18', category: 'Mengenal Tuhan', readTime: '5 menit', excerpt: 'Di tengah kesibukan dan ketidakpastian, kita diajak menyadari bahwa Tuhan tidak pernah jauh dari kehidupan kita.', body: 'Kehadiran Tuhan tidak selalu datang melalui peristiwa besar. Ia hadir dalam kesetiaan orang-orang yang menemani kita, dalam kesempatan untuk memulai kembali, dan dalam kekuatan untuk melakukan hal yang benar.\n\nSabda Tuhan mengingatkan bahwa terang tetap bercahaya dalam kegelapan. Karena itu, kita tidak perlu menjalani hari dengan rasa takut. Kita diajak membuka mata terhadap tanda-tanda kasih Tuhan yang mungkin sederhana, tetapi nyata.\n\nHari ini, cobalah berhenti sejenak. Syukuri satu pengalaman kecil yang menunjukkan bahwa Tuhan menyertai perjalananmu. Lalu jadilah tanda kehadiran-Nya bagi orang lain melalui perhatian, kejujuran, dan tindakan kasih.', question: 'Di bagian mana dalam hidupku hari ini aku paling membutuhkan kesadaran akan kehadiran Tuhan?'),
  ReflectionItem(title: 'Belajar Percaya dalam Proses', reference: 'Amsal 3:5–6', category: 'Pertumbuhan Iman', readTime: '4 menit', excerpt: 'Tidak semua hal harus kita pahami sekarang. Iman mengajar kita untuk melangkah sambil percaya.', body: 'Ada masa ketika rencana tidak berjalan seperti yang kita harapkan. Kita ingin mengetahui seluruh jawaban sebelum berani melangkah. Namun perjalanan iman sering mengundang kita untuk melakukan bagian kita dengan setia, sambil menyerahkan hal-hal yang berada di luar kendali kepada Tuhan.\n\nPercaya bukan berarti berhenti berusaha. Percaya berarti tetap melakukan yang baik, mencari kebijaksanaan, dan tidak membiarkan kecemasan menguasai hati. Tuhan dapat menuntun kita melalui proses yang perlahan.', question: 'Langkah kecil apa yang dapat kulakukan dengan setia meskipun hasil akhirnya belum terlihat?'),
  ReflectionItem(title: 'Menjadi Berkat bagi Sesama', reference: 'Matius 5:13–16', category: 'Hidup dalam Kasih', readTime: '5 menit', excerpt: 'Iman bertumbuh ketika diwujudkan dalam tindakan sederhana yang membawa kebaikan.', body: 'Kebaikan tidak selalu membutuhkan kemampuan besar atau kesempatan istimewa. Mendengarkan dengan sungguh-sungguh, menyapa orang yang sering terabaikan, membantu tanpa mengharapkan balasan, dan berkata jujur adalah cara sederhana menghadirkan kasih.\n\nKita dipanggil bukan hanya untuk menyimpan kebaikan bagi diri sendiri, tetapi membagikannya. Dengan demikian, kehidupan sehari-hari menjadi ruang kesaksian iman.', question: 'Siapa satu orang yang dapat kusapa, kubantu, atau kudengarkan dengan lebih sungguh hari ini?'),
  ReflectionItem(title: 'Mengampuni dan Memulai Kembali', reference: 'Kolose 3:12–13', category: 'Hidup dalam Kasih', readTime: '6 menit', excerpt: 'Pengampunan membuka ruang bagi pemulihan, tanpa mengabaikan proses dan batas yang sehat.', body: 'Luka dan kekecewaan tidak selalu hilang dalam sekejap. Mengampuni bukan berarti membenarkan tindakan yang menyakitkan atau menghapus kebutuhan akan keadilan. Pengampunan adalah proses menyerahkan keinginan untuk membalas dan membuka kemungkinan bagi pemulihan.\n\nKita pun membutuhkan kerendahan hati untuk mengakui kesalahan sendiri. Dalam kasih Tuhan, selalu ada kesempatan untuk bertobat, memperbaiki relasi, dan memulai langkah baru.', question: 'Adakah luka atau kesalahan yang perlu kubawa dalam doa dan mulai kuhadapi dengan bijaksana?'),
  ReflectionItem(title: 'Bersyukur dalam Hal Sederhana', reference: '1 Tesalonika 5:16–18', category: 'Syukur', readTime: '3 menit', excerpt: 'Hati yang bersyukur belajar melihat kebaikan yang hadir di tengah rutinitas.', body: 'Rutinitas dapat membuat kita melewatkan banyak hal baik. Kita mudah berfokus pada kekurangan, target yang belum tercapai, atau masalah yang belum selesai. Syukur mengajak kita melihat kembali kehidupan dengan lebih jernih.\n\nBersyukur bukan menyangkal kesulitan. Syukur memberi ruang bagi harapan dan menolong kita mengenali bahwa kita tidak berjalan sendirian. Sebutkan berkat yang kamu terima, sekecil apa pun, dan pikirkan bagaimana membagikan kebaikan itu.', question: 'Tiga hal sederhana apa yang kusyukuri hari ini?'),
];

class ReflectionsScreen extends StatefulWidget {
  const ReflectionsScreen({super.key});
  @override
  State<ReflectionsScreen> createState() => _ReflectionsScreenState();
}

class _ReflectionsScreenState extends State<ReflectionsScreen> {
  String _category = 'Semua';
  @override
  Widget build(BuildContext context) {
    final categories = ['Semua', ...{for (final r in reflections) r.category}];
    final items = reflections.where((r) => _category == 'Semua' || r.category == _category).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Renungan'), actions: [
        IconButton(tooltip: 'Cari renungan', onPressed: () => showSearch<ReflectionItem?>(context: context, delegate: _ReflectionSearch()), icon: const Icon(Icons.search_rounded)),
      ]),
      body: ListView(padding: const EdgeInsets.fromLTRB(20, 20, 20, 32), children: [
        Text('MENYELAMI SABDA', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.burgundy, letterSpacing: 1.4, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Text('Renungkan dan hidupi', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 8),
        Text('Temukan inspirasi untuk membaca pengalaman hidup dalam terang iman.', style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 22),
        _ReflectionHero(onTap: () => _open(context, reflections.first)),
        const SizedBox(height: 24),
        Text('Jelajahi tema', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        SizedBox(height: 42, child: ListView(scrollDirection: Axis.horizontal, children: categories.map((c) => Padding(padding: const EdgeInsets.only(right: 8), child: ChoiceChip(label: Text(c), selected: _category == c, onSelected: (_) => setState(() => _category = c), selectedColor: AppColors.burgundy.withValues(alpha: .15), labelStyle: TextStyle(color: _category == c ? AppColors.burgundy : AppColors.cocoa)))).toList())),
        const SizedBox(height: 20),
        Text(_category == 'Semua' ? 'Renungan lainnya' : _category, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        ...items.map((r) => Padding(padding: const EdgeInsets.only(bottom: 10), child: _ReflectionTile(item: r, onTap: () => _open(context, r)))),
        const SizedBox(height: 12),
        Text('Renungan ini merupakan materi refleksi orisinal untuk pengembangan aplikasi. Referensi Kitab Suci perlu diperiksa oleh editor sebelum publikasi.', style: Theme.of(context).textTheme.bodySmall),
      ]),
    );
  }
  void _open(BuildContext context, ReflectionItem item) => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ReflectionDetailScreen(item: item)));
}

class ReflectionDetailScreen extends StatelessWidget {
  const ReflectionDetailScreen({super.key, required this.item});
  final ReflectionItem item;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Renungan')),
    body: ListView(padding: const EdgeInsets.fromLTRB(22, 24, 22, 36), children: [
      Text(item.category.toUpperCase(), style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.burgundy, letterSpacing: 1.3, fontWeight: FontWeight.w700)),
      const SizedBox(height: 12),
      Text(item.title, style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 12),
      Row(children: [const Icon(Icons.menu_book_outlined, size: 16, color: AppColors.muted), const SizedBox(width: 6), Text(item.reference, style: Theme.of(context).textTheme.bodySmall), const SizedBox(width: 14), const Icon(Icons.schedule_rounded, size: 16, color: AppColors.muted), const SizedBox(width: 5), Text(item.readTime, style: Theme.of(context).textTheme.bodySmall)]),
      const SizedBox(height: 22),
      Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)), child: Text(item.body, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 16, height: 1.8))),
      const SizedBox(height: 24),
      Text('Pertanyaan untuk direnungkan', style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 8),
      Text(item.question, style: Theme.of(context).textTheme.bodyLarge),
      const SizedBox(height: 22),
      OutlinedButton.icon(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Fitur simpan renungan akan diaktifkan pada tahap berikutnya.'))), icon: const Icon(Icons.bookmark_border_rounded), label: const Text('Simpan renungan')),
      const SizedBox(height: 10),
      OutlinedButton.icon(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Fitur berbagi akan diaktifkan pada tahap berikutnya.'))), icon: const Icon(Icons.share_outlined), label: const Text('Bagikan renungan')),
    ]),
  );
}

class _ReflectionHero extends StatelessWidget {
  const _ReflectionHero({required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(color: AppColors.burgundy, borderRadius: BorderRadius.circular(20), child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(20), child: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Row(children: [Icon(Icons.wb_sunny_rounded, color: AppColors.gold, size: 18), SizedBox(width: 8), Text('RENUNGAN PILIHAN', style: TextStyle(color: AppColors.gold, letterSpacing: 1.2, fontWeight: FontWeight.w700))]),
    const SizedBox(height: 14),
    Text(reflections.first.title, style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white)),
    const SizedBox(height: 8),
    Text(reflections.first.excerpt, style: const TextStyle(color: Colors.white, height: 1.5)),
    const SizedBox(height: 16),
    const Row(children: [Text('Baca renungan', style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.w700)), SizedBox(width: 8), Icon(Icons.arrow_forward_rounded, color: AppColors.gold, size: 18)]),
  ]))));
}

class _ReflectionTile extends StatelessWidget {
  const _ReflectionTile({required this.item, required this.onTap});
  final ReflectionItem item;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(child: ListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9), leading: Container(width: 48, height: 48, decoration: BoxDecoration(color: AppColors.ivory, borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.spa_rounded, color: AppColors.burgundy)), title: Text(item.title, style: Theme.of(context).textTheme.titleMedium), subtitle: Padding(padding: const EdgeInsets.only(top: 5), child: Text(item.reference + ' · ' + item.readTime + '\n' + item.excerpt)), isThreeLine: true, trailing: const Icon(Icons.chevron_right_rounded), onTap: onTap));
}

class _ReflectionSearch extends SearchDelegate<ReflectionItem?> {
  @override String get searchFieldLabel => 'Cari renungan';
  @override List<Widget>? buildActions(BuildContext context) => [IconButton(onPressed: () => query = '', icon: const Icon(Icons.clear))];
  @override Widget? buildLeading(BuildContext context) => IconButton(onPressed: () => close(context, null), icon: const Icon(Icons.arrow_back));
  @override Widget buildResults(BuildContext context) => _results(context);
  @override Widget buildSuggestions(BuildContext context) => _results(context);
  Widget _results(BuildContext context) {
    final found = reflections.where((r) => r.title.toLowerCase().contains(query.toLowerCase()) || r.reference.toLowerCase().contains(query.toLowerCase()) || r.category.toLowerCase().contains(query.toLowerCase())).toList();
    if (found.isEmpty) return const Center(child: Text('Renungan tidak ditemukan.'));
    return ListView(children: found.map((r) => ListTile(title: Text(r.title), subtitle: Text(r.reference), onTap: () { close(context, r); Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ReflectionDetailScreen(item: r))); })).toList());
  }
}
