import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/labels.dart';
import '../data/mock_data.dart';
import '../models/attire.dart';
import '../models/booking.dart';
import '../state/app_state.dart';
import '../widgets/app_image.dart';
import '../widgets/booking_sheet.dart';

class AttireDetailScreen extends StatefulWidget {
  final Attire attire;
  const AttireDetailScreen({super.key, required this.attire});
  @override
  State<AttireDetailScreen> createState() => _AttireDetailScreenState();
}

class _AttireDetailScreenState extends State<AttireDetailScreen> {
  int _img = 0;
  int _color = 0;

  Widget _circleBtn(IconData icon, VoidCallback onTap) => Material(
    color: Colors.black45,
    shape: const CircleBorder(),
    child: IconButton(
      onPressed: onTap,
      icon: Icon(icon, color: Colors.white),
    ),
  );

  Future<void> _book() async {
    final a = widget.attire;
    final res = await showBookingSheet(context, a);
    if (res == null || !mounted) return;
    context.app.book(
      (id) => Booking(
        id: id,
        attire: a,
        color: a.colors[_color],
        when: res.when,
        branch: res.branch,
        status: BookingStatus.pending,
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.tr(
            'Fitting booked! See the Bookings tab.',
            'បានកក់ថ្ងៃសាកឈុត! មើលនៅផ្ទាំងការកក់។',
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.attire;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final app = context.app;
    final inStock = a.stock > 0;
    final other = app.isKm ? a.name.en : a.name.km;
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          SizedBox(
            height: 380,
            child: Stack(
              fit: StackFit.expand,
              children: [
                PageView.builder(
                  itemCount: a.images.length,
                  onPageChanged: (i) => setState(() => _img = i),
                  itemBuilder: (_, i) => AppImage(a.images[i]),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _circleBtn(
                          Icons.arrow_back,
                          () => Navigator.pop(context),
                        ),
                        _circleBtn(Icons.share_outlined, () {
                          Clipboard.setData(
                            ClipboardData(
                              text: 'morkotbridal://attire/${a.id}',
                            ),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                context.tr('Link copied', 'បានចម្លងតំណ'),
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
                if (a.images.length > 1)
                  Positioned(
                    bottom: 12,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (var i = 0; i < a.images.length; i++)
                          Container(
                            margin: const EdgeInsets.all(3),
                            width: i == _img ? 18 : 7,
                            height: 7,
                            decoration: BoxDecoration(
                              color: i == _img ? cs.secondary : Colors.white70,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.t(a.name),
                  style: tt.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    height: 1.3,
                  ),
                ),
                Text(
                  other,
                  style: tt.bodyMedium?.copyWith(color: cs.secondary),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      '\$${a.pricePerSet.toStringAsFixed(0)} ${context.tr('/ set', '/ ឈុត')}',
                      style: tt.titleLarge?.copyWith(
                        color: cs.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (var i = 1; i <= 5; i++)
                          Icon(
                            i <= a.rating.round()
                                ? Icons.star
                                : Icons.star_border,
                            size: 18,
                            color: cs.secondary,
                          ),
                        Text(
                          ' ${a.rating} (${a.reviews})',
                          style: tt.bodySmall,
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: (inStock ? Colors.green : Colors.red).withValues(
                          alpha: .15,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        inStock
                            ? context.tr(
                                'In stock · ${a.stock} left',
                                'មានស្តុក · នៅសល់ ${a.stock}',
                              )
                            : context.tr('Out of stock', 'អស់ស្តុក'),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: inStock
                              ? Colors.green.shade600
                              : Colors.red.shade400,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  context.t(a.fabric),
                  style: tt.bodySmall?.copyWith(color: cs.secondary),
                ),
                const SizedBox(height: 12),
                Text(
                  context.t(a.description),
                  style: tt.bodyMedium?.copyWith(height: 1.6),
                ),
                const SizedBox(height: 20),
                _h(context, context.tr('Color', 'ពណ៌')),
                Row(
                  children: [
                    for (var i = 0; i < a.colors.length; i++)
                      GestureDetector(
                        onTap: () => setState(() => _color = i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: i == _color
                                  ? cs.secondary
                                  : Colors.transparent,
                              width: 2.5,
                            ),
                          ),
                          child: CircleAvatar(
                            radius: 18,
                            backgroundColor: a.colors[i].color,
                            child: i == _color
                                ? const Icon(
                                    Icons.check,
                                    size: 18,
                                    color: Colors.white,
                                  )
                                : null,
                          ),
                        ),
                      ),
                    Flexible(
                      child: Text(
                        context.t(a.colors[_color].name),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: tt.bodySmall,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _h(
                  context,
                  context.tr('Recommended ceremonies', 'ពិធីដែលស័ក្តិសម'),
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    for (final id in a.ceremonyIds)
                      Chip(
                        avatar: Icon(
                          Icons.local_florist,
                          size: 16,
                          color: cs.secondary,
                        ),
                        label: Text(context.t(ceremonyById(id).name)),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                _h(
                  context,
                  context.tr("What's included", 'អ្វីដែលមានក្នុងឈុត'),
                ),
                for (final p in a.included)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle, size: 20, color: cs.secondary),
                        const SizedBox(width: 10),
                        Expanded(child: Text(context.t(p))),
                      ],
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    categoryLabel(context, a.category),
                    style: tt.labelSmall?.copyWith(color: cs.outline),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
          decoration: BoxDecoration(
            color: cs.surface,
            border: Border(top: BorderSide(color: cs.outlineVariant)),
          ),
          child: Row(
            children: [
              IconButton.outlined(
                tooltip: context.tr(
                  'Save to favorites',
                  'រក្សាទុកក្នុងបញ្ជីចូលចិត្ត',
                ),
                onPressed: () => app.toggleFavorite(a.id),
                icon: Icon(
                  app.isFavorite(a.id) ? Icons.favorite : Icons.favorite_border,
                  color: cs.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: inStock ? _book : null,
                  child: Text(
                    context.tr('Book Fitting', 'កក់ថ្ងៃសាកឈុត'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _h(BuildContext c, String s) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      s,
      style: Theme.of(c).textTheme.titleSmall
          ?.copyWith(fontWeight: FontWeight.w700),
    ),
  );
}
