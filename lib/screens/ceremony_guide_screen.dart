import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/ceremony.dart';
import '../state/app_state.dart';
import '../widgets/app_image.dart';
import '../widgets/attire_card.dart';
import '../widgets/global_actions.dart';

class CeremonyGuideScreen extends StatefulWidget {
  const CeremonyGuideScreen({super.key});
  @override
  State<CeremonyGuideScreen> createState() => _CeremonyGuideScreenState();
}

class _CeremonyGuideScreenState extends State<CeremonyGuideScreen> {
  int? _open = 0;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('Ceremony Guide', 'មគ្គុទេសក៍ពិធី')),
        actions: const [GlobalActions()],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        itemCount: ceremonies.length,
        itemBuilder: (_, i) {
          final c = ceremonies[i];
          final open = _open == i;
          final last = i == ceremonies.length - 1;
          return Stack(
            children: [
              if (!last)
                Positioned(
                  left: 19,
                  top: 30,
                  bottom: 0,
                  child: Container(
                    width: 2,
                    color: cs.secondary.withValues(alpha: .5),
                  ),
                ),
              Positioned(
                left: 5,
                top: 0,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: open
                      ? cs.primary
                      : cs.surfaceContainerHighest,
                  foregroundColor: open ? cs.onPrimary : cs.onSurface,
                  child: Text(
                    '${c.step}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 40, bottom: 12),
                child: SizedBox(
                  width: double.infinity,
                  child: Card(
                    child: InkWell(
                      onTap: () => setState(() => _open = open ? null : i),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        context.t(c.name),
                                        style: tt.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        context.t(c.summary),
                                        maxLines: open ? 3 : 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: tt.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  open ? Icons.expand_less : Icons.expand_more,
                                ),
                              ],
                            ),
                            AnimatedSize(
                              duration: const Duration(milliseconds: 250),
                              alignment: Alignment.topCenter,
                              child: open
                                  ? _Details(c)
                                  : const SizedBox(width: double.infinity),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Details extends StatelessWidget {
  final Ceremony c;
  const _Details(this.c);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AspectRatio(aspectRatio: 16 / 9, child: AppImage(c.image)),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.schedule, size: 16, color: cs.secondary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  context.t(c.time),
                  style: tt.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            context.t(c.meaning),
            style: tt.bodySmall?.copyWith(height: 1.6),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RecommendedOutfitsScreen(ceremony: c),
                ),
              ),
              icon: const Icon(Icons.checkroom, size: 18),
              label: Text(
                context.tr('View Recommended Outfits', 'មើលឈុតដែលស័ក្តិសម'),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RecommendedOutfitsScreen extends StatelessWidget {
  final Ceremony ceremony;
  const RecommendedOutfitsScreen({super.key, required this.ceremony});

  @override
  Widget build(BuildContext context) {
    final items = attires
        .where((a) => a.ceremonyIds.contains(ceremony.id))
        .toList();
    return Scaffold(
      appBar: AppBar(title: Text(context.t(ceremony.name))),
      body: items.isEmpty
          ? Center(child: Text(context.tr('No outfits yet', 'មិនទាន់មានឈុត')))
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 240,
                childAspectRatio: .56,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: items.length,
              itemBuilder: (_, i) => AttireCard(attire: items[i]),
            ),
    );
  }
}
