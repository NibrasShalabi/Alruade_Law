import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomLanguageButton extends StatelessWidget {
  const CustomLanguageButton({super.key});

  void _showLanguageMenu(BuildContext context) {
    final bool isArabic = Get.locale?.languageCode == 'ar';

    showMenu(
      context: context,
      position: RelativeRect.fromLTRB(
        isArabic ? 10 : MediaQuery.of(context).size.width - 110,
        kToolbarHeight + 10,
        isArabic ? 100 : MediaQuery.of(context).size.width - 10,
        kToolbarHeight + 50,
      ),
      items: [
        PopupMenuItem(
          value: 'ar',
          child: const Text('العربية'),
          onTap: () => _changeLanguage('ar'),
        ),
        PopupMenuItem(
          value: 'en',
          child: const Text('English'),
          onTap: () => _changeLanguage('en'),
        ),
      ],
    );
  }

  void _changeLanguage(String languageCode) {
    Get.updateLocale(Locale(languageCode));
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.language),
      color: Colors.black,
      onPressed: () => _showLanguageMenu(context),
    );
  }
}
