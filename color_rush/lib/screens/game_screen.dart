import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:vibration/vibration.dart';
import '../models/game_state.dart';
import '../models/tile.dart';
import '../widgets/color_tile_widget.dart';
import '../widgets/score_display.dart';
import 'game_over_screen.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  final GameState _gameState = GameState();
  final Random _random = Random();
  final AudioPlayer _audioPlayer = AudioPlayer();
  
  Timer? _spawnTimer;
  Timer? _updateTimer;
  Timer? _powerUpTimer;
  
  final int _gridRows = 4;
  final int _gridCols = 3;

  @override
  void initState() {
    super.initState();
    _startGame();
  }

  @override
  void dispose() {
    _spawnTimer?.cancel();
    _updateTimer?.cancel();
    _powerUpTimer?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }

  void _startGame() {
    _gameState.startGame();
    _startSpawning();
    _startUpdating();
    _startPowerUpCheck();
  }

  void _startSpawning() {
    _spawnTimer?.cancel();
    _spawnTimer = Timer.periodic(
      Duration(milliseconds: _gameState.getSpawnInterval()),
      (timer) {
        if (_gameState.status == GameStatus.playing) {
          _spawnTile();
          timer.cancel();
          _startSpawning();
        }
      },
    );
  }

  void _startUpdating() {
    _updateTimer?.cancel();
    _updateTimer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (_gameState.status == GameStatus.playing) {
        setState(() {
          _updateTiles();
        });
      }
    });
  }

  void _startPowerUpCheck() {
    _powerUpTimer?.cancel();
    _powerUpTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (_gameState.status == GameStatus.playing) {
        _gameState.updatePowerUps();
        setState(() {});
      }
    });
  }

  void _spawnTile() {
    if (_gameState.activeTiles.length >= 8) return;

    final gridX = _random.nextInt(_gridCols);
    final gridY = _random.nextInt(_gridRows);

    final existingTile = _gameState.activeTiles.any(
      (tile) => tile.gridX == gridX && tile.gridY == gridY && !tile.isTapped,
    );
    if (existingTile) return;

    TileType type = TileType.normal;
    final typeRoll = _random.nextInt(100);
    if (typeRoll < 5) {
      type = TileType.bonus;
    } else if (typeRoll < 8) {
      type = TileType.slowMotion;
    } else if (typeRoll < 11) {
      type = TileType.doublePoints;
    }

    final color = GameState.gameColors[_random.nextInt(GameState.gameColors.length)];
    
    final tile = ColorTile(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      color: color,
      gridX: gridX,
      gridY: gridY,
      type: type,
    );

    _gameState.addTile(tile);
  }

  void _updateTiles() {
    final now = DateTime.now();
    final tilesToRemove = <String>[];

    for (var tile in _gameState.activeTiles) {
      if (tile.isTapped) {
        tilesToRemove.add(tile.id);
        continue;
      }

      final age = now.difference(tile.createdAt).inMilliseconds;
      final lifetime = tile.getLifetime();
      
      if (age >= lifetime) {
        tilesToRemove.add(tile.id);
        _gameState.missedTile();
        _vibrate();
      } else {
        final opacity = 1.0 - (age / lifetime);
        final index = _gameState.activeTiles.indexWhere((t) => t.id == tile.id);
        if (index != -1) {
          _gameState.activeTiles[index] = tile.copyWith(opacity: opacity);
        }
      }
    }

    for (var id in tilesToRemove) {
      _gameState.removeTile(id);
    }

    if (_gameState.activeTiles.isEmpty && _gameState.score > 0) {
      _endGame();
    }
  }

  void _onTileTap(ColorTile tile) {
    if (tile.isTapped || tile.isExpired) return;

    _gameState.tapTile(tile);
    _playTapSound();
    _vibrate();
    
    setState(() {});
  }

  void _playTapSound() async {
    try {
      await _audioPlayer.play(AssetSource('sounds/tap.mp3'));
    } catch (e) {
      // Sound file not found, continue without sound
    }
  }

  void _vibrate() async {
    final hasVibrator = await Vibration.hasVibrator();
    if (hasVibrator == true) {
      Vibration.vibrate(duration: 50);
    }
  }

  void _endGame() {
    _spawnTimer?.cancel();
    _updateTimer?.cancel();
    _powerUpTimer?.cancel();
    _gameState.endGame();
    
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => GameOverScreen(
          score: _gameState.score,
          highScore: _gameState.highScore,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.indigo.shade900,
              Colors.purple.shade900,
              Colors.black,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.pause, color: Colors.white, size: 32),
                      onPressed: _showPauseDialog,
                    ),
                    Expanded(
                      child: ScoreDisplay(
                        score: _gameState.score,
                        combo: _gameState.combo,
                        level: _gameState.level,
                        isSlowMotion: _gameState.isSlowMotion,
                        isDoublePoints: _gameState.isDoublePoints,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final tileSize = min(
                      constraints.maxWidth / _gridCols - 20,
                      constraints.maxHeight / _gridRows - 20,
                    );

                    return Stack(
                      children: _gameState.activeTiles.map((tile) {
                        final left = tile.gridX * (constraints.maxWidth / _gridCols) +
                            (constraints.maxWidth / _gridCols - tileSize) / 2;
                        final top = tile.gridY * (constraints.maxHeight / _gridRows) +
                            (constraints.maxHeight / _gridRows - tileSize) / 2;

                        return Positioned(
                          left: left,
                          top: top,
                          child: ColorTileWidget(
                            tile: tile,
                            onTap: () => _onTileTap(tile),
                            size: tileSize,
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showPauseDialog() {
    _gameState.pauseGame();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.purple.shade900,
        title: const Text(
          'PAUSED',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Score: ${_gameState.score}',
              style: const TextStyle(color: Colors.amber, fontSize: 24),
            ),
            const SizedBox(height: 8),
            Text(
              'Level: ${_gameState.level}',
              style: const TextStyle(color: Colors.blue, fontSize: 20),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text(
              'QUIT',
              style: TextStyle(color: Colors.red),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _gameState.resumeGame();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
              foregroundColor: Colors.black,
            ),
            child: const Text('RESUME'),
          ),
        ],
      ),
    );
  }
}
