import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hisn_al_muslim/services/data_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues(<String, Object>{});
  test('DataService categories are not empty', () {
    final categories = DataService.categories;
    expect(categories.isNotEmpty, true);
    expect(categories.first.id, 'morning');
  });

  test('Adhkar items for morning category are valid', () {
    final items = DataService.getAdhkarForCategory('morning');
    expect(items.isNotEmpty, true);
    expect(items.first.title, 'آية الكرسي');
  });

  test('Duas list is not empty', () {
    final duas = DataService.getDuas();
    expect(duas.isNotEmpty, true);
    expect(duas.first.category, 'القرآن الكريم');
  });
}
