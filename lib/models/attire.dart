import 'package:flutter/material.dart';

import 'bi.dart';

enum AttireCategory { bride, groom, couple, jewelry, attendants }

class ColorVariant {
  final Bi name;
  final Color color;
  const ColorVariant(this.name, this.color);
}

class Attire {
  final String id;
  final Bi name;
  final AttireCategory category;
  final List<String> images; // first = cover, rest = gallery
  final Bi fabric;
  final Bi description;
  final double pricePerSet;
  final double rating;
  final int reviews;
  final int stock;
  final List<ColorVariant> colors;
  final List<String> ceremonyIds;
  final List<Bi> included;

  const Attire({
    required this.id,
    required this.name,
    required this.category,
    required this.images,
    required this.fabric,
    required this.description,
    required this.pricePerSet,
    required this.rating,
    required this.reviews,
    required this.stock,
    required this.colors,
    required this.ceremonyIds,
    required this.included,
  });

  String get cover => images.first;
}
