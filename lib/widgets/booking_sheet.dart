import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/attire.dart';
import '../models/bi.dart';
import '../state/app_state.dart';

class BookingResult {
  final DateTime when;
  final Bi branch;
  const BookingResult(this.when, this.branch);
}

const _slots = [(9, 0), (10, 30), (13, 0), (14, 30), (16, 0)];

String fmtTime(int h, int m) {
  final hh = h % 12 == 0 ? 12 : h % 12;
  return '$hh:${m.toString().padLeft(2, '0')} ${h < 12 ? 'AM' : 'PM'}';
}

Future<BookingResult?> showBookingSheet(BuildContext context, Attire a) {
  return showModalBottomSheet<BookingResult>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _Sheet(attire: a, appState: context.app),
  );
}

class _Sheet extends StatefulWidget {
  final Attire attire;
  final AppState appState;
  const _Sheet({required this.attire, required this.appState});
  @override
  State<_Sheet> createState() => _SheetState();
}

class _SheetState extends State<_Sheet> {
  late DateTime _date = DateTime.now().add(const Duration(days: 3));
  int _slot = 1;
  int _branch = 0;

  @override
  Widget build(BuildContext context) {
    final app = widget.appState;
    final tt = Theme.of(context).textTheme;
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          16,
          0,
          16,
          16 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              app.tr('Book Fitting', 'កក់ថ្ងៃសាកឈុត'),
              style: tt.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            Text(app.t(widget.attire.name), style: tt.bodySmall),
            CalendarDatePicker(
              initialDate: _date,
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 365)),
              onDateChanged: (d) => _date = d,
            ),
            Text(app.tr('Time', 'ម៉ោង'), style: tt.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var i = 0; i < _slots.length; i++)
                  ChoiceChip(
                    label: Text(fmtTime(_slots[i].$1, _slots[i].$2)),
                    selected: _slot == i,
                    onSelected: (_) => setState(() => _slot = i),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text(app.tr('Branch', 'សាខា'), style: tt.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var i = 0; i < branches.length; i++)
                  ChoiceChip(
                    label: Text(app.t(branches[i])),
                    selected: _branch == i,
                    onSelected: (_) => setState(() => _branch = i),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.pop(
                  context,
                  BookingResult(
                    DateTime(
                      _date.year,
                      _date.month,
                      _date.day,
                      _slots[_slot].$1,
                      _slots[_slot].$2,
                    ),
                    branches[_branch],
                  ),
                ),
                child: Text(app.tr('Confirm appointment', 'បញ្ជាក់ការកក់')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
