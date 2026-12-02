import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:nbbang/main.dart';
import 'package:nbbang/models/settle_item.dart';
import 'package:nbbang/services/settlement.dart';

void main() {
  testWidgets('인원 추가 테스트', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({}); // 테스트용 빈 저장소

    await tester.pumpWidget(const NbbangApp());
    await tester.pumpAndSettle();

    expect(find.text('정산 참여자'), findsOneWidget);
    expect(find.text('1명'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '철수');
    await tester.tap(find.text('+ 추가'));
    await tester.pumpAndSettle();

    expect(find.text('철수'), findsOneWidget);
    expect(find.text('2명'), findsOneWidget);
  });

  test('정산 계산 테스트', () {
    final people = ['나', '철수', '영희'];
    final items = [
      SettleItem(name: '피자', price: 30000, qty: 1, assignedAll: true),
      SettleItem(name: '콜라', price: 2000, qty: 1, assigned: {'철수'}),
    ];

    final res = Settlement.split(items: items, people: people, roundUnit: 1);

    expect(res.itemsTotal, 32000);
    expect(res.perPerson['나'], 10000);
    expect(res.perPerson['철수'], 12000);
    expect(res.perPerson['영희'], 10000);
  });
}
