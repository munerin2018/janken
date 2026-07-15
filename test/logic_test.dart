// ロジック（logic.dart）の自動テストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:janken/app/logic.dart';
import 'package:janken/app/models.dart';

void main() {
  group('勝敗判定（三すくみ）', () {
    test('グーはチョキに勝つ', () {
      expect(judge(Hand.rock, Hand.scissors), Outcome.win);
    });
    test('チョキはパーに勝つ', () {
      expect(judge(Hand.scissors, Hand.paper), Outcome.win);
    });
    test('パーはグーに勝つ', () {
      expect(judge(Hand.paper, Hand.rock), Outcome.win);
    });
    test('グーはパーに負ける', () {
      expect(judge(Hand.rock, Hand.paper), Outcome.lose);
    });
    test('同じ手はあいこ', () {
      for (final h in Hand.values) {
        expect(judge(h, h), Outcome.draw);
      }
    });
  });

  group('連勝の更新', () {
    test('勝つと+1', () {
      expect(updateStreak(2, Outcome.win), 3);
    });
    test('負け・あいこで0に戻る', () {
      expect(updateStreak(5, Outcome.lose), 0);
      expect(updateStreak(5, Outcome.draw), 0);
    });
  });
}
