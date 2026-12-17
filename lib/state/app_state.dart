import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/bi.dart';
import '../models/booking.dart';

class AppState extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.light;
  bool isKm = false;
  final Set<String> favorites = {};
  final List<Booking> bookings = [];
  int _seq = 0;

  AppState() {
    // A couple of sample appointments so the screen is never empty.
    final now = DateTime.now();
    bookings.addAll([
      Booking(
        id: 'b${_seq++}',
        attire: attires[0],
        color: attires[0].colors[2],
        when: DateTime(now.year, now.month, now.day + 9, 10, 0),
        branch: branches[0],
        status: BookingStatus.confirmed,
      ),
      Booking(
        id: 'b${_seq++}',
        attire: attires[1],
        color: attires[1].colors[0],
        when: DateTime(now.year, now.month, now.day + 12, 14, 30),
        branch: branches[1],
        status: BookingStatus.pending,
      ),
    ]);
  }

  bool get isDark => themeMode == ThemeMode.dark;

  void toggleTheme() {
    themeMode = isDark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void toggleLanguage() {
    isKm = !isKm;
    notifyListeners();
  }

  String t(Bi b) => b.of(isKm);
  String tr(String en, String km) => isKm ? km : en;

  bool isFavorite(String id) => favorites.contains(id);

  void toggleFavorite(String id) {
    favorites.contains(id) ? favorites.remove(id) : favorites.add(id);
    notifyListeners();
  }

  void book(Booking Function(String id) make) {
    bookings.insert(0, make('b${_seq++}'));
    notifyListeners();
  }

  void cancelBooking(String id) {
    bookings.removeWhere((b) => b.id == id);
    notifyListeners();
  }

  void reschedule(String id, DateTime when) {
    final i = bookings.indexWhere((b) => b.id == id);
    if (i >= 0) {
      bookings[i] = bookings[i].copyWith(
        when: when,
        status: BookingStatus.pending,
      );
      notifyListeners();
    }
  }
}

class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child})
    : super(notifier: state);

  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;
}

extension AppContext on BuildContext {
  /// Subscribes the widget to app state changes (language, theme, favorites...).
  AppState get app => AppScope.of(this);
  String t(Bi b) => app.t(b);
  String tr(String en, String km) => app.tr(en, km);
}
