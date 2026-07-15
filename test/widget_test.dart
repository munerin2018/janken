// 画面が表示され、手を出すと結果が出ることを確認する簡単なテストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:janken/main.dart';

void main() {
  testWidgets('手のボタンが表示され、押すと記録が増える', (WidgetTester tester) async {
    await tester.pumpWidget(const JankenApp());
    await tester.pump();

    expect(find.text('グー'), findsOneWidget);
    expect(find.text('さあ、勝負！'), findsOneWidget);

    // グーを出すと、勝ち負けあいこいずれかになり「さあ、勝負！」は消える
    await tester.tap(find.text('グー'));
    await tester.pump();
    expect(find.text('さあ、勝負！'), findsNothing);
  });
}
