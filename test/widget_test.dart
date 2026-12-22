import 'package:classwork_tree/main.dart';
import 'package:classwork_tree/pages/arithmetic_page.dart';
import 'package:classwork_tree/pages/area_circle_page.dart';
import 'package:classwork_tree/pages/simple_interest_page.dart';
import 'package:classwork_tree/pages/student_details_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('dashboard opens each activity page', (tester) async {
    await tester.pumpWidget(const ClassworkTreeApp());

    final destinations = {
      'Arithmetic',
      'Area of Circle',
      'Simple Interest',
      'Student Details',
    };

    for (final destination in destinations) {
      await tester.ensureVisible(find.text(destination).first);
      await tester.tap(find.text(destination).first);
      await tester.pumpAndSettle();
      expect(find.text(destination), findsOneWidget);
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('arithmetic calculates operations and validates division', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ArithmeticPage()));

    await tester.enterText(find.byType(TextField).at(0), '10');
    await tester.enterText(find.byType(TextField).at(1), '2');
    await tester.tap(find.text('Calculate'));
    await tester.pump();
    expect(find.text('Result: 12.0'), findsOneWidget);

    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Subtraction (-)').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Calculate'));
    await tester.pump();
    expect(find.text('Result: 8.0'), findsOneWidget);

    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Multiplication (*)').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Calculate'));
    await tester.pump();
    expect(find.text('Result: 20.0'), findsOneWidget);

    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Division (/)').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(1), '0');
    await tester.tap(find.text('Calculate'));
    await tester.pump();
    expect(find.text('Cannot divide by zero.'), findsOneWidget);
  });

  testWidgets('circle and simple interest calculators show results', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: AreaCirclePage()));
    await tester.enterText(find.byType(TextField), '2');
    await tester.tap(find.text('Calculate Area'));
    await tester.pump();
    expect(find.text('Area: 12.57'), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: SimpleInterestPage()));
    await tester.enterText(find.byType(TextField).at(0), '1000');
    await tester.enterText(find.byType(TextField).at(1), '5');
    await tester.enterText(find.byType(TextField).at(2), '2');
    await tester.tap(find.text('Calculate'));
    await tester.pump();
    expect(find.text('Simple Interest: 100.00'), findsOneWidget);
    expect(find.text('Total Amount: 1100.00'), findsOneWidget);
  });

  testWidgets('student deletion can be cancelled or confirmed', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: StudentDetailsPage()));

    expect(find.text('Aarav Sharma'), findsOneWidget);
    await tester.tap(find.byTooltip('Delete Aarav Sharma'));
    await tester.pumpAndSettle();
    expect(find.text('Delete Student?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Aarav Sharma'), findsOneWidget);

    await tester.tap(find.byTooltip('Delete Aarav Sharma'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete').last);
    await tester.pumpAndSettle();
    expect(find.text('Aarav Sharma'), findsNothing);
    expect(find.text('Sita Rai'), findsOneWidget);
    expect(find.text('Aarav Sharma was deleted.'), findsOneWidget);
  });
}
