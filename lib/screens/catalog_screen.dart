import 'package:flutter/material.dart';

import '../data/labels.dart';
import '../data/mock_data.dart';
import '../models/attire.dart';
import '../state/app_state.dart';
import '../widgets/attire_card.dart';
import '../widgets/global_actions.dart';

class CatalogScreen extends StatefulWidget {
  final ValueNotifier<AttireCategory?> category;
  const CatalogScreen({super.key, required this.category});
  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('Catalog', 'កាតាឡុកសម្លៀកបំពាក់')),
        actions: const [GlobalActions()],
      ),
      body: ValueListenableBuilder<AttireCategory?>(
        valueListenable: widget.category,
        builder: (context, cat, _) {
          final q = _q.trim().toLowerCase();
          final items = attires.where((a) {
            if (cat != null && a.category != cat) return false;
            if (q.isEmpty) return true;
            final ceremonyText = a.ceremonyIds
                .map((id) {
                  final c = ceremonyById(id).name;
                  return '${c.en} ${c.km}';
                })
                .join(' ');
            return '${a.name.en} ${a.name.km} $ceremonyText'
                .toLowerCase()
                .contains(q);
          }).toList();
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: SearchBar(
                  elevation: const WidgetStatePropertyAll(0),
                  hintText: context.tr(
                    'Search outfit or ceremony',
                    'ស្វែងរកឈុត ឬពិធី',
                  ),
                  leading: const Icon(Icons.search),
                  onChanged: (v) => setState(() => _q = v),
                ),
              ),
              SizedBox(
                height: 46,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _chip(
                      context.tr('All', 'ទាំងអស់'),
                      cat == null,
                      () => widget.category.value = null,
                    ),
                    for (final k in AttireCategory.values)
                      _chip(
                        categoryLabel(context, k),
                        cat == k,
                        () => widget.category.value = k,
                      ),
                  ],
                ),
              ),
              Expanded(
                child: items.isEmpty
                    ? Center(
                        child: Text(
                          context.tr('No outfits found', 'រកមិនឃើញឈុតទេ'),
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.all(16),
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 240,
                              childAspectRatio: .56,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                            ),
                        itemCount: items.length,
                        itemBuilder: (_, i) => AttireCard(attire: items[i]),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _chip(String label, bool selected, VoidCallback onTap) => Padding(
    padding: const EdgeInsets.only(right: 8),
    child: ChoiceChip(
      label: Text(label),
      selected: selected,
      showCheckmark: false,
      labelStyle: TextStyle(
        color: selected ? Theme.of(context).colorScheme.onPrimary : null,
      ),
      onSelected: (_) => onTap(),
    ),
  );
}
