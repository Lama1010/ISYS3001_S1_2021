import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../services/ad_service.dart';
import '../services/score_service.dart';
import 'game_screen.dart';

class GameOverScreen extends StatefulWidget {
  final int score;
  final int highScore;

  const GameOverScreen({
    super.key,
    required this.score,
    required this.highScore,
  });

  @override
  State<GameOverScreen> createState() => _GameOverScreenState();
}

class _GameOverScreenState extends State<GameOverScreen> {
  final AdService _adService = AdService();
  final ScoreService _scoreService = ScoreService();
  bool _isNewHighScore = false;
  int _gamesPlayed = 0;

  @override
  void initState() {
    super.initState();
    _saveScore();
    _checkForAd();
  }

  Future<void> _saveScore() async {
    await _scoreService.saveHighScore(widget.score);
    await _scoreService.incrementGamesPlayed();
    
    final gamesPlayed = await _scoreService.getGamesPlayed();
    setState(() {
      _isNewHighScore = widget.score > widget.highScore;
      _gamesPlayed = gamesPlayed;
    });
  }

  void _checkForAd() {
    if (_gamesPlayed > 0 && _gamesPlayed % 3 == 0) {
      Future.delayed(const Duration(milliseconds: 500), () {
        _adService.showInterstitialAd();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.red.shade900,
              Colors.purple.shade900,
              Colors.black,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'GAME OVER',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 4,
                          shadows: [
                            Shadow(
                              color: Colors.black45,
                              offset: Offset(3, 3),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                      if (_isNewHighScore) ...[
                        const Text(
                          '🎉 NEW HIGH SCORE! 🎉',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.amber,
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                      _buildScoreCard(),
                      const SizedBox(height: 40),
                      _buildPlayAgainButton(),
                      const SizedBox(height: 16),
                      if (_adService.isRewardedAdReady) _buildWatchAdButton(),
                      const SizedBox(height: 16),
                      _buildHomeButton(),
                    ],
                  ),
                ),
              ),
              if (_adService.bannerAd != null)
                Container(
                  alignment: Alignment.center,
                  width: _adService.bannerAd!.size.width.toDouble(),
                  height: _adService.bannerAd!.size.height.toDouble(),
                  child: AdWidget(ad: _adService.bannerAd!),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScoreCard() {
    return Container(
      padding: const EdgeInsets.all(32),
      margin: const EdgeInsets.symmetric(horizontal: 32),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: _isNewHighScore ? Colors.amber : Colors.white.withOpacity(0.3),
          width: 3,
        ),
      ),
      child: Column(
        children: [
          const Text(
            'YOUR SCORE',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            widget.score.toString(),
            style: TextStyle(
              color: _isNewHighScore ? Colors.amber : Colors.white,
              fontSize: 64,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          const Divider(color: Colors.white30),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatColumn('High Score', widget.highScore.toString(), Colors.amber),
              _buildStatColumn('Games', _gamesPlayed.toString(), Colors.blue),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildPlayAgainButton() {
    return ElevatedButton(
      onPressed: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const GameScreen()),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        elevation: 8,
      ),
      child: const Text(
        'PLAY AGAIN',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
        ),
      ),
    );
  }

  Widget _buildWatchAdButton() {
    return OutlinedButton.icon(
      onPressed: () async {
        final rewarded = await _adService.showRewardedAd();
        if (rewarded && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Thanks for watching! 🎉'),
              backgroundColor: Colors.green,
            ),
          );
        }
      },
      icon: const Icon(Icons.play_circle_outline),
      label: const Text('Watch Ad for Bonus'),
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.green,
        side: const BorderSide(color: Colors.green, width: 2),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
    );
  }

  Widget _buildHomeButton() {
    return TextButton(
      onPressed: () {
        Navigator.pop(context);
      },
      child: const Text(
        'Back to Home',
        style: TextStyle(
          color: Colors.white70,
          fontSize: 16,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}
