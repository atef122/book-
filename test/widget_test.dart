import 'package:book_nest_app/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows splash screen before login', (tester) async {
    await tester.pumpWidget(const BooksRoot());

    expect(find.text('BookNest'), findsOneWidget);
    expect(find.text('Start Reading'), findsOneWidget);
  });
}
