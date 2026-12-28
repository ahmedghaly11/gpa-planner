import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:gpa_planner/local_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('Save and load academic record', () async {
    final record = {
      'studentName': 'Student',
      'oldGpa': 3.75,
      'oldHours': 30,
      'semesters': [],
    };

    final saved = await LocalStore.saveRecord(record);
    expect(saved, true);

    final loaded = await LocalStore.loadRecord();
    expect(loaded, record);
  });

  test('Delete academic record', () async {
    await LocalStore.saveRecord({'oldGpa': 3.5});

    final deleted = await LocalStore.deleteRecord();
    expect(deleted, true);

    final loaded = await LocalStore.loadRecord();
    expect(loaded, null);
  });
}
