import 'package:flutter_test/flutter_test.dart';
import 'package:gpa_planner/main.dart';

void main() {
  testWidgets('GPA Planner launches successfully', (tester) async {
    await tester.pumpWidget(const GPAPlannerApp());

    expect(find.text('GPA Planner'), findsOneWidget);
    expect(find.text('Academic Overview'), findsOneWidget);
  });
}
