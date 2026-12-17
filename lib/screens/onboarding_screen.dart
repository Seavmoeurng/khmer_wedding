import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/global_actions.dart';
import '../widgets/lotus_mark.dart';
import 'main_shell.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _ctrl = PageController();
  int _page = 0;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _start() => Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (_) => const MainShell()),
  );

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final slides = [
      (
        Icons.checkroom,
        context.tr(
          'Authentic Khmer silk attire & jewelry rental',
          'ជួលសម្លៀកបំពាក់សូត្រខ្មែរ និងគ្រឿងអលង្ការពិតប្រាកដ',
        ),
      ),
      (
        Icons.auto_stories,
        context.tr(
          'Ceremony-to-outfit matching guide',
          'ណែនាំជ្រើសរើសឈុតតាមពិធីនីមួយៗ',
        ),
      ),
      (
        Icons.event_available,
        context.tr(
          'Smart wedding day timeline & fitting bookings',
          'កាលវិភាគថ្ងៃមង្គលការ និងការកក់ថ្ងៃសាកឈុត',
        ),
      ),
    ];
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Align(
              alignment: Alignment.centerRight,
              child: GlobalActions(),
            ),
            const SizedBox(height: 8),
            const LotusMark(size: 96),
            const SizedBox(height: 8),
            Text(
              'Morkot Bridal',
              style: tt.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                color: cs.primary,
                letterSpacing: .5,
              ),
            ),
            Text(
              'មកុដក្រមុំ',
              style: tt.titleMedium?.copyWith(color: cs.secondary),
            ),
            Expanded(
              child: PageView.builder(
                controller: _ctrl,
                itemCount: slides.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (_, i) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 44,
                        backgroundColor: AppColors.gold.withValues(alpha: .2),
                        child: Icon(slides[i].$1, size: 40, color: cs.primary),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        slides[i].$2,
                        textAlign: TextAlign.center,
                        style: tt.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < slides.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.all(4),
                    width: i == _page ? 22 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _page ? cs.secondary : cs.outlineVariant,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _start,
                  child: Text(
                    context.tr('Get Started', 'ចាប់ផ្តើម'),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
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
