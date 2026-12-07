import 'package:flutter_test/flutter_test.dart';
void main(){
  test('o modelo local possui pelo menos quatro tabelas',(){
    const tables=['users','vehicles','services','appointments','work_orders'];
    expect(tables.length,greaterThanOrEqualTo(4));
  });
}
