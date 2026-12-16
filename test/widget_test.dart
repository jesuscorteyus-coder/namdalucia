import 'package:flutter_test/flutter_test.dart';
import 'package:namdalucia/app.dart';

void main() {
  testWidgets('Muestra los tres protagonistas', (tester) async {
    await tester.pumpWidget(const NamdaluciaApp());

    expect(find.text('Ñamdalucía'), findsOneWidget);
    expect(find.text('Pestiño Pestañas'), findsOneWidget);
    expect(find.text('Flamenquín Bailarín'), findsOneWidget);
    expect(find.text('Croqueta Coqueta'), findsOneWidget);
  });
}
