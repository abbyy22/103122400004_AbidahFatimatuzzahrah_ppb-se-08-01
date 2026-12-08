import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('form validates title and submits trimmed values', (tester) async {
    String? submittedTitle;
    String? submittedDescription;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ItemForm(
            onSubmit: (title, description) async {
              submittedTitle = title;
              submittedDescription = description;
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Submit'));
    await tester.pump();
    expect(find.text('Judul tidak boleh kosong'), findsOneWidget);
    expect(submittedTitle, isNull);

    await tester.enterText(find.byType(TextFormField).first, '  Catatan  ');
    await tester.enterText(find.byType(TextFormField).last, '  Deskripsi  ');
    await tester.tap(find.text('Submit'));
    await tester.pump();

    expect(submittedTitle, 'Catatan');
    expect(submittedDescription, 'Deskripsi');
  });
}
