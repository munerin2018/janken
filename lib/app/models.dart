// =============================================================
// models.dart
// じゃんけんのデータ定義。
//   ・勝敗判定は logic.dart
//   ・画面は janken_screen.dart
// に分けています。
// =============================================================

// 手（グー・チョキ・パー）
enum Hand { rock, scissors, paper }

extension HandLabel on Hand {
  // 表示用の絵文字
  String get emoji {
    switch (this) {
      case Hand.rock:
        return '✊';
      case Hand.scissors:
        return '✌';
      case Hand.paper:
        return '✋';
    }
  }

  // 表示用の名前
  String get name {
    switch (this) {
      case Hand.rock:
        return 'グー';
      case Hand.scissors:
        return 'チョキ';
      case Hand.paper:
        return 'パー';
    }
  }
}

// 勝敗の結果（プレイヤー視点）
enum Outcome { win, lose, draw }
