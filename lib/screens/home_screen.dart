import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/attire.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/app_image.dart';
import '../widgets/attire_card.dart';
import '../widgets/global_actions.dart';
import '../widgets/section_title.dart';
import 'attire_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final void Function(AttireCategory? c) onCatalog;
  final VoidCallback onCeremonies;
  const HomeScreen({
    super.key,
    required this.onCatalog,
    required this.onCeremonies,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _pc = PageController(viewportFraction: .92);
  int _page = 0;

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final quick = [
      (Icons.face_3, context.tr('Bride', 'កូនក្រមុំ'), AttireCategory.bride),
      (Icons.face_6, context.tr('Groom', 'កូនកំលោះ'), AttireCategory.groom),
      (
        Icons.diamond_outlined,
        context.tr('Jewelry & Crown', 'មកុដ & គ្រឿង'),
        AttireCategory.jewelry,
      ),
      (
        Icons.favorite_outline,
        context.tr('Couples', 'ឈុតគូ'),
        AttireCategory.couple,
      ),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.tr('Hello, Sokha 👋', 'សួស្តី សុខា 👋'),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            Text(
              context.tr('Find your royal look', 'ស្វែងរកឈុតរាជរបស់អ្នក'),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: tt.bodySmall?.copyWith(color: cs.secondary),
            ),
          ],
        ),
        actions: const [GlobalActions(showBell: true)],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          // Hero carousel
          SizedBox(
            height: 190,
            child: PageView.builder(
              controller: _pc,
              itemCount: collections.length,
              onPageChanged: (i) => setState(() => _page = i),
              itemBuilder: (_, i) {
                final c = collections[i];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            AttireDetailScreen(attire: attireById(c.attireId)),
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          AppImage(c.image),
                          const DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [Colors.transparent, Color(0xDD3A0A14)],
                              ),
                            ),
                          ),
                          Positioned(
                            left: 16,
                            right: 16,
                            bottom: 14,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  context.t(c.subtitle),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: AppColors.gold,
                                    fontSize: 12,
                                  ),
                                ),
                                Text(
                                  context.t(c.title),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < collections.length; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.fromLTRB(3, 10, 3, 0),
                  width: i == _page ? 20 : 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: i == _page ? cs.secondary : cs.outlineVariant,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
            ],
          ),
          // Quick access
          SectionTitle(context.tr('Quick access', 'ចូលរហ័ស')),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                for (final q in quick)
                  Expanded(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => widget.onCatalog(q.$3),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 4,
                        ),
                        child: Column(
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                color: cs.surface,
                                shape: BoxShape.circle,
                                border: Border.all(color: cs.outlineVariant),
                              ),
                              child: Icon(q.$1, color: cs.primary),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              q.$2,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: tt.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          // Trending
          SectionTitle(
            context.tr('Trending outfits', 'ឈុតពេញនិយម'),
            action: context.tr('See all', 'មើលទាំងអស់'),
            onAction: () => widget.onCatalog(null),
          ),
          SizedBox(
            height: 290,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: attires.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (_, i) => SizedBox(
                width: 170,
                child: AttireCard(attire: attires[i], showFabric: false),
              ),
            ),
          ),
          // Spotlight
          SectionTitle(context.tr('Ceremony spotlight', 'ពិធីដែលគួរដឹង')),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              child: InkWell(
                onTap: widget.onCeremonies,
                child: SizedBox(
                  height: 120,
                  child: Row(
                    children: [
                      SizedBox(
                        width: 110,
                        child: AppImage(ceremonyById('kat_sak').image),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.tr(
                                  'Which outfit matches Kat Sak?',
                                  'ឈុតអ្វីស័ក្តិសមនឹងពិធីកាត់សក់?',
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: tt.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      context.tr(
                                        'Open ceremony guide',
                                        'បើកមគ្គុទេសក៍ពិធី',
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: cs.secondary,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_forward,
                                    size: 14,
                                    color: cs.secondary,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
