import 'package:flutter/material.dart';

enum TileType {
  normal,
  bonus,
  slowMotion,
  doublePoints,
}

class ColorTile {
  final String id;
  final Color color;
  final int gridX;
  final int gridY;
  final TileType type;
  final DateTime createdAt;
  double opacity;
  bool isTapped;

  ColorTile({
    required this.id,
    required this.color,
    required this.gridX,
    required this.gridY,
    this.type = TileType.normal,
    DateTime? createdAt,
    this.opacity = 1.0,
    this.isTapped = false,
  }) : createdAt = createdAt ?? DateTime.now();

  ColorTile copyWith({
    String? id,
    Color? color,
    int? gridX,
    int? gridY,
    TileType? type,
    DateTime? createdAt,
    double? opacity,
    bool? isTapped,
  }) {
    return ColorTile(
      id: id ?? this.id,
      color: color ?? this.color,
      gridX: gridX ?? this.gridX,
      gridY: gridY ?? this.gridY,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
      opacity: opacity ?? this.opacity,
      isTapped: isTapped ?? this.isTapped,
    );
  }

  bool get isExpired {
    final now = DateTime.now();
    final age = now.difference(createdAt).inMilliseconds;
    return age > getLifetime();
  }

  int getLifetime() {
    switch (type) {
      case TileType.bonus:
        return 1500;
      case TileType.slowMotion:
        return 2000;
      case TileType.doublePoints:
        return 1800;
      default:
        return 2500;
    }
  }

  int getPoints() {
    switch (type) {
      case TileType.bonus:
        return 5;
      case TileType.doublePoints:
        return 2;
      default:
        return 1;
    }
  }
}
