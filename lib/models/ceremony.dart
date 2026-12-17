import 'bi.dart';

class Ceremony {
  final String id;
  final int step;
  final Bi name;
  final String image;
  final Bi time;
  final Bi summary;
  final Bi meaning;

  const Ceremony({
    required this.id,
    required this.step,
    required this.name,
    required this.image,
    required this.time,
    required this.summary,
    required this.meaning,
  });
}
