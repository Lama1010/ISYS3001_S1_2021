import 'package:flutter/material.dart';
import 'tile.dart';

enum GameStatus {
  idle,
  playing,
  paused,
  gameOver,
}

class GameState extends ChangeNotifier {
  GameStatus status = GameStatus.idle;
  int score = 0;
  int combo = 0;
  int highScore = 0;
  int level = 1;
  List<ColorTile> activeTiles = [];
  bool isSlowMotion = false;
  bool isDoublePoints = false;
  int gamesPlayed = 0;
  
  DateTime? slowMotionEndTime;
  DateTime? doublePointsEndTime;

  static const List<Color> gameColors = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.yellow,
    Colors.purple,
    Colors.orange,
    Colors.pink,
    Colors.teal,
  ];

  void startGame() {
    status = GameStatus.playing;
    score = 0;
    combo = 0;
    level = 1;
    activeTiles = [];
    isSlowMotion = false;
    isDoublePoints = false;
    slowMotionEndTime = null;
    doublePointsEndTime = null;
    notifyListeners();
  }

  void pauseGame() {
    if (status == GameStatus.playing) {
      status = GameStatus.paused;
      notifyListeners();
    }
  }

  void resumeGame() {
    if (status == GameStatus.paused) {
      status = GameStatus.playing;
      notifyListeners();
    }
  }

  void endGame() {
    status = GameStatus.gameOver;
    gamesPlayed++;
    if (score > highScore) {
      highScore = score;
    }
    notifyListeners();
  }

  void addTile(ColorTile tile) {
    activeTiles.add(tile);
    notifyListeners();
  }

  void removeTile(String tileId) {
    activeTiles.removeWhere((tile) => tile.id == tileId);
    notifyListeners();
  }

  void tapTile(ColorTile tile) {
    if (status != GameStatus.playing) return;

    final index = activeTiles.indexWhere((t) => t.id == tile.id);
    if (index != -1) {
      activeTiles[index] = tile.copyWith(isTapped: true);
      
      int points = tile.getPoints();
      combo++;
      
      if (combo > 5) {
        points = (points * (1 + combo / 10)).round();
      }
      
      if (isDoublePoints) {
        points *= 2;
      }

      score += points;
      
      level = (score ~/ 50) + 1;

      if (tile.type == TileType.slowMotion) {
        activateSlowMotion();
      } else if (tile.type == TileType.doublePoints) {
        activateDoublePoints();
      }

      notifyListeners();
    }
  }

  void missedTile() {
    combo = 0;
    notifyListeners();
  }

  void activateSlowMotion() {
    isSlowMotion = true;
    slowMotionEndTime = DateTime.now().add(const Duration(seconds: 5));
    notifyListeners();
  }

  void activateDoublePoints() {
    isDoublePoints = true;
    doublePointsEndTime = DateTime.now().add(const Duration(seconds: 8));
    notifyListeners();
  }

  void updatePowerUps() {
    final now = DateTime.now();
    
    if (isSlowMotion && slowMotionEndTime != null && now.isAfter(slowMotionEndTime!)) {
      isSlowMotion = false;
      slowMotionEndTime = null;
      notifyListeners();
    }
    
    if (isDoublePoints && doublePointsEndTime != null && now.isAfter(doublePointsEndTime!)) {
      isDoublePoints = false;
      doublePointsEndTime = null;
      notifyListeners();
    }
  }

  void setHighScore(int newHighScore) {
    highScore = newHighScore;
    notifyListeners();
  }

  int getSpawnInterval() {
    int baseInterval = 800;
    int reduction = (level - 1) * 50;
    int interval = baseInterval - reduction;
    
    if (isSlowMotion) {
      interval = (interval * 1.5).round();
    }
    
    return interval.clamp(300, 800);
  }
}
