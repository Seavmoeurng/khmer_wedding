/// Bilingual text (English / Khmer).
class Bi {
  final String en;
  final String km;
  const Bi(this.en, this.km);
  String of(bool isKm) => isKm ? km : en;
}
