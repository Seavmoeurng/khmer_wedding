import 'attire.dart';
import 'bi.dart';

enum BookingStatus { confirmed, pending }

class Booking {
  final String id;
  final Attire attire;
  final ColorVariant color;
  final DateTime when;
  final Bi branch;
  final BookingStatus status;

  const Booking({
    required this.id,
    required this.attire,
    required this.color,
    required this.when,
    required this.branch,
    required this.status,
  });

  Booking copyWith({DateTime? when, BookingStatus? status}) => Booking(
    id: id,
    attire: attire,
    color: color,
    when: when ?? this.when,
    branch: branch,
    status: status ?? this.status,
  );
}
