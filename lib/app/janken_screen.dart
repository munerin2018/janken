// =============================================================
// janken_screen.dart
// じゃんけん本体（画面・対戦・記録）。
//   ・グー/チョキ/パー を選ぶと CPU がランダムに出して勝敗判定
//   ・勝ち/負け/あいこ の回数と、連勝・最高連勝を記録
// 判定計算は logic.dart に分けています。
// =============================================================

import 'dart:math';

import 'package:flutter/material.dart';

import 'logic.dart';
import 'models.dart';

class JankenScreen extends StatefulWidget {
  const JankenScreen({super.key});

  @override
  State<JankenScreen> createState() => _JankenScreenState();
}

class _JankenScreenState extends State<JankenScreen> {
  final Random _random = Random();

  Hand? _playerHand;
  Hand? _cpuHand;
  Outcome? _outcome;

  int _wins = 0;
  int _losses = 0;
  int _draws = 0;
  int _streak = 0; // 現在の連勝
  int _bestStreak = 0; // 最高連勝

  // 手を選んで1回勝負する
  void _play(Hand hand) {
    final cpu = randomHand(_random);
    final result = judge(hand, cpu);

    setState(() {
      _playerHand = hand;
      _cpuHand = cpu;
      _outcome = result;

      // 記録の更新
      switch (result) {
        case Outcome.win:
          _wins++;
          break;
        case Outcome.lose:
          _losses++;
          break;
        case Outcome.draw:
          _draws++;
          break;
      }
      _streak = updateStreak(_streak, result);
      if (_streak > _bestStreak) _bestStreak = _streak;
    });
  }

  void _reset() {
    setState(() {
      _playerHand = null;
      _cpuHand = null;
      _outcome = null;
      _wins = _losses = _draws = _streak = _bestStreak = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('じゃんけん'),
        actions: [
          IconButton(
            onPressed: _reset,
            icon: const Icon(Icons.refresh),
            tooltip: '記録をリセット',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildResultArea(),
            const SizedBox(height: 16),
            _buildScoreBoard(),
            const Spacer(),
            const Text('あなたの手を選んでね',
                style: TextStyle(fontSize: 16, color: Colors.black54)),
            const SizedBox(height: 12),
            _buildHandButtons(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // 相手・自分の手と結果の表示
  Widget _buildResultArea() {
    final hasPlayed = _outcome != null;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _resultColor().withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _resultColor()),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _handDisplay('あなた', _playerHand),
              const Text('VS',
                  style:
                      TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              _handDisplay('CPU', _cpuHand),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            hasPlayed ? _resultText() : 'さあ、勝負！',
            style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: _resultColor()),
          ),
        ],
      ),
    );
  }

  Widget _handDisplay(String label, Hand? hand) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 14)),
        const SizedBox(height: 4),
        Text(hand?.emoji ?? '❓', style: const TextStyle(fontSize: 56)),
      ],
    );
  }

  Widget _buildScoreBoard() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _scoreItem('勝ち', _wins, Colors.green),
        _scoreItem('負け', _losses, Colors.red),
        _scoreItem('あいこ', _draws, Colors.grey),
        _scoreItem('連勝', _streak, Colors.orange),
        _scoreItem('最高連勝', _bestStreak, Colors.deepPurple),
      ],
    );
  }

  Widget _scoreItem(String label, int value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.black54)),
        Text('$value',
            style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }

  Widget _buildHandButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: Hand.values.map((h) {
        return ElevatedButton(
          onPressed: () => _play(h),
          style: ElevatedButton.styleFrom(
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(20),
            backgroundColor: Colors.teal.shade50,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(h.emoji, style: const TextStyle(fontSize: 40)),
              Text(h.name, style: const TextStyle(color: Colors.black87)),
            ],
          ),
        );
      }).toList(),
    );
  }

  // 結果に応じた色・文言
  Color _resultColor() {
    switch (_outcome) {
      case Outcome.win:
        return Colors.green;
      case Outcome.lose:
        return Colors.red;
      case Outcome.draw:
        return Colors.grey;
      case null:
        return Colors.teal;
    }
  }

  String _resultText() {
    switch (_outcome) {
      case Outcome.win:
        return 'あなたの勝ち！🎉';
      case Outcome.lose:
        return 'あなたの負け…😢';
      case Outcome.draw:
        return 'あいこ🤝';
      case null:
        return '';
    }
  }
}
