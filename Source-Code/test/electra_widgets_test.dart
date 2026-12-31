import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/screens/global_search_screen.dart';
import 'package:rainwater_calculator/screens/voter_eligibility_screen.dart';
import 'package:rainwater_calculator/theme/app_theme.dart';

void main() {
  testWidgets('VoterEligibilityScreen updates checklist count', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const VoterEligibilityScreen(),
      ),
    );

    expect(find.text('0 of 4 requirements confirmed'), findsOneWidget);
    await tester.tap(find.byType(CheckboxListTile).first);
    await tester.pump();
    expect(find.text('1 of 4 requirements confirmed'), findsOneWidget);
  });

  testWidgets('GlobalSearchScreen filters results by keyword', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const GlobalSearchScreen(),
      ),
    );

    await tester.enterText(find.byType(TextField), 'EPIC');
    await tester.pump();
    expect(find.textContaining('Voter ID (EPIC)'), findsWidgets);
  });
}
