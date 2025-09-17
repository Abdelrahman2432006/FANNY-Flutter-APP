import 'dart:ui';
import 'package:fani_project/utils/local_storage/local_storage.dart';
import 'package:get/get.dart';

class AppLanguage extends GetxController {
  var appLocale = 'en';

  @override
  void onInit() async {
    super.onInit();
    LocalStorage localStorage = LocalStorage();

    final storedLang = await localStorage.languageSelected;
    appLocale = storedLang.isEmpty ? 'en' : storedLang;

    Get.updateLocale(Locale(appLocale));
    update();
  }

  void changeLanguage(String langCode) async {
    LocalStorage localStorage = LocalStorage();
    appLocale = langCode;
    await localStorage.saveLanguageToDisk(langCode);

    Get.updateLocale(Locale(appLocale));
    update();
  }
}
