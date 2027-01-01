import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/theme/app_colors.dart';
import '../home/home_shell.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.preferences});
  final SharedPreferences preferences;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  final _slides = const [
    _SlideData(Icons.menu_book_rounded, 'Sabda Tuhan\nSetiap Hari', 'Baca Injil, renungkan pesan-Nya, dan biarkan Sabda Tuhan menuntun langkahmu.'),
    _SlideData(Icons.volunteer_activism_rounded, 'Bertumbuh\nMelalui Doa', 'Temukan doa-doa Katolik untuk menemani perjalanan iman dalam setiap keadaan.'),
    _SlideData(Icons.wb_sunny_rounded, 'Iman dalam\nKehidupan', 'Temukan inspirasi dan aksi nyata untuk menghadirkan kasih dalam keseharian.'),
  ];

  Future<void> _finish() async {
    await widget.preferences.setBool('onboarding_seen', true);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(MaterialPageRoute<void>(builder: (_) => const HomeShell()));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(onPressed: _finish, child: const Text('Lewati')),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _slides.length,
                  onPageChanged: (value) => setState(() => _page = value),
                  itemBuilder: (context, index) {
                    final item = _slides[index];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 230,
                          height: 280,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEADBCB),
                            borderRadius: BorderRadius.circular(28),
                            border: Border.all(color: AppColors.gold.withValues(alpha: .6)),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              const Positioned(top: 24, child: Icon(Icons.auto_awesome, color: AppColors.gold, size: 30)),
                              Icon(item.icon, size: 100, color: AppColors.burgundy),
                              const Positioned(bottom: 26, child: Icon(Icons.menu_book_rounded, size: 34, color: AppColors.cocoa)),
                            ],
                          ),
                        ),
                        const SizedBox(height: 34),
                        Text(item.title, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.burgundy)),
                        const SizedBox(height: 14),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(item.description, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyLarge),
                        ),
                      ],
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_slides.length, (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: index == _page ? 22 : 7,
                  height: 7,
                  decoration: BoxDecoration(color: index == _page ? AppColors.burgundy : AppColors.gold, borderRadius: BorderRadius.circular(10)),
                )),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _page == _slides.length - 1
                    ? _finish
                    : () => _controller.nextPage(duration: const Duration(milliseconds: 250), curve: Curves.easeOut),
                child: Text(_page == _slides.length - 1 ? 'Mulai' : 'Lanjut'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SlideData {
  const _SlideData(this.icon, this.title, this.description);
  final IconData icon;
  final String title;
  final String description;
}
