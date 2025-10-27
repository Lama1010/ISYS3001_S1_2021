import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/tile.dart';

class ColorTileWidget extends StatelessWidget {
  final ColorTile tile;
  final VoidCallback onTap;
  final double size;

  const ColorTileWidget({
    super.key,
    required this.tile,
    required this.onTap,
    this.size = 80,
  });

  @override
  Widget build(BuildContext context) {
    if (tile.isTapped) {
      return const SizedBox.shrink();
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: tile.color.withOpacity(tile.opacity),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: tile.color.withOpacity(0.4),
              blurRadius: 8,
              spreadRadius: 2,
            ),
          ],
          border: tile.type != TileType.normal
              ? Border.all(color: Colors.white, width: 3)
              : null,
        ),
        child: _buildTileContent(),
      )
          .animate()
          .scale(
            duration: 200.ms,
            begin: const Offset(0, 0),
            end: const Offset(1, 1),
          )
          .fadeIn(duration: 200.ms),
    );
  }

  Widget? _buildTileContent() {
    switch (tile.type) {
      case TileType.bonus:
        return const Center(
          child: Icon(
            Icons.star,
            color: Colors.white,
            size: 32,
          ),
        );
      case TileType.slowMotion:
        return const Center(
          child: Icon(
            Icons.slow_motion_video,
            color: Colors.white,
            size: 32,
          ),
        );
      case TileType.doublePoints:
        return const Center(
          child: Text(
            '2X',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      default:
        return null;
    }
  }
}
