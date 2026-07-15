// =============================================================
// logic.dart
// じゃんけんの計算部分（純粋なロジック）。
//   ・三すくみの勝敗判定
//   ・連勝記録の更新
// Flutter に依存しないので、test/logic_test.dart で検証できます。
// =============================================================

import 'dart:math';

import 'models.dart';

// プレイヤーの手 player と相手の手 cpu から、勝敗（プレイヤー視点）を返す。
Outcome judge(Hand player, Hand cpu) {
  if (player == cpu) return Outcome.draw;

  // プレイヤーが勝つ組み合わせ
  final win = (player == Hand.rock && cpu == Hand.scissors) ||
      (player == Hand.scissors && cpu == Hand.paper) ||
      (player == Hand.paper && cpu == Hand.rock);

  return win ? Outcome.win : Outcome.lose;
}

// CPUの手をランダムに選ぶ。
Hand randomHand(Random random) => Hand.values[random.nextInt(Hand.values.length)];

// 結果に応じて連勝数を更新する。
//   勝ち → +1、負け・あいこ → 0（あいこは連勝を切らさない仕様も考えられるが、
//   ここでは「勝ち続ける」ことを連勝とし、あいこ・負けでリセットする）
int updateStreak(int current, Outcome outcome) {
  return outcome == Outcome.win ? current + 1 : 0;
}
