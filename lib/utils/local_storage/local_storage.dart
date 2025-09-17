import 'package:get_storage/get_storage.dart';

class LocalStorage {
  final _box = GetStorage();

  // Write Data
  Future<void> saveLanguageToDisk(String language) async {
    await _box.write('lang', language);
  }

  // Read Data
  Future<String> get languageSelected async {
    return _box.read('lang') ?? '';
  }
}
