import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flashcardquiz/data/models/category_summary_model.dart';
import 'package:flashcardquiz/features/home/widgets/category_card.dart';

void main() {
  testWidgets('CategoryCard renders category title and card count', (WidgetTester tester) async {
    bool tapped = false;
    const cat = CategorySummaryModel(
      id: 'ai',
      name: 'AI',
      cardCount: 5,
      masteredCount: 2,
      color: Colors.purple,
      icon: Icons.psychology_rounded,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CategoryCard(
            category: cat,
            onTap: () => tapped = true,
          ),
        ),
      ),
    );

    expect(find.text('AI'), findsOneWidget);
    expect(find.text('5 cards'), findsOneWidget);
    expect(find.text('40%'), findsOneWidget);

    await tester.tap(find.byType(CategoryCard));
    expect(tapped, true);
  });
}
