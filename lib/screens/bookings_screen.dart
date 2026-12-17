import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/booking.dart';
import '../state/app_state.dart';
import '../widgets/app_image.dart';
import '../widgets/attire_card.dart';
import '../widgets/booking_sheet.dart' show fmtTime;
import '../widgets/global_actions.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.app;
    final favs = app.favorites.toList();
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.tr('Bookings', 'ការកក់')),
          actions: const [GlobalActions()],
          bottom: TabBar(
            tabs: [
              Tab(text: context.tr('Fittings', 'ការសាកឈុត')),
              Tab(
                text:
                    '${context.tr('Wishlist', 'បញ្ជីចូលចិត្ត')} (${favs.length})',
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            app.bookings.isEmpty
                ? _Empty(
                    Icons.event_busy,
                    context.tr('No appointments yet', 'មិនទាន់មានការកក់'),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: app.bookings.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (_, i) => _BookingCard(app.bookings[i]),
                  ),
            favs.isEmpty
                ? _Empty(
                    Icons.favorite_border,
                    context.tr(
                      'No saved outfits',
                      'មិនទាន់មានឈុតដែលបានរក្សាទុក',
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
                    itemCount: favs.length,
                    itemBuilder: (_, i) =>
                        AttireCard(attire: attireById(favs[i])),
                  ),
          ],
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  final IconData icon;
  final String text;
  const _Empty(this.icon, this.text);
  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 56, color: Theme.of(context).colorScheme.secondary),
        const SizedBox(height: 8),
        Text(text),
      ],
    ),
  );
}

class _BookingCard extends StatelessWidget {
  final Booking b;
  const _BookingCard(this.b);

  String _date(BuildContext c) {
    const en = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final d = b.when;
    final m = c.app.isKm ? 'ខែ${d.month}' : en[d.month - 1];
    return '${d.day} $m ${d.year} · ${fmtTime(d.hour, d.minute)}';
  }

  Future<void> _reschedule(BuildContext context) async {
    final app = context.app;
    final d = await showDatePicker(
      context: context,
      initialDate: b.when.isBefore(DateTime.now()) ? DateTime.now() : b.when,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (d == null || !context.mounted) return;
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(b.when),
    );
    if (t == null) return;
    app.reschedule(b.id, DateTime(d.year, d.month, d.day, t.hour, t.minute));
  }

  Future<void> _cancel(BuildContext context) async {
    final app = context.app;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(app.tr('Cancel appointment?', 'បោះបង់ការកក់?')),
        content: Text(app.t(b.attire.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(app.tr('Keep', 'រក្សាទុក')),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(app.tr('Cancel booking', 'បោះបង់')),
          ),
        ],
      ),
    );
    if (ok == true) app.cancelBooking(b.id);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final confirmed = b.status == BookingStatus.confirmed;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    width: 72,
                    height: 88,
                    child: AppImage(b.attire.cover),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.t(b.attire.name),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: tt.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(_date(context), style: tt.bodySmall),
                      Text(
                        context.t(b.branch),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: tt.bodySmall?.copyWith(color: cs.secondary),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 6,
                            backgroundColor: b.color.color,
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              context.t(b.color.name),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: tt.bodySmall,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Chip(
                  visualDensity: VisualDensity.compact,
                  avatar: Icon(
                    confirmed ? Icons.check_circle : Icons.hourglass_top,
                    size: 16,
                    color: confirmed ? Colors.green : cs.secondary,
                  ),
                  label: Text(
                    confirmed
                        ? context.tr('Confirmed', 'បានបញ្ជាក់')
                        : context.tr('Pending', 'កំពុងរង់ចាំ'),
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () => _reschedule(context),
                  child: Text(context.tr('Reschedule', 'ប្តូរកាលបរិច្ឆេទ')),
                ),
                TextButton(
                  onPressed: () => _cancel(context),
                  child: Text(context.tr('Cancel', 'បោះបង់')),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
