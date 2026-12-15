
import 'package:flutter_test/flutter_test.dart';
import 'package:campus_app/main.dart';

void main() {
  testWidgets('Campus App displays sign-up screen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CampusApp());

    expect(find.text('Create Your Account'), findsOneWidget);
  });
}
