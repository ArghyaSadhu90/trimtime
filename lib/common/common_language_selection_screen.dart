import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '/common/common_language_support_logic.dart';
import '../widgets/trimtime_logo.dart';

class CommonLanguageSelectionScreen extends StatefulWidget {
  const CommonLanguageSelectionScreen({super.key});

  @override
  _CommonLanguageSelectionScreenState createState() =>
      _CommonLanguageSelectionScreenState();
}

class _CommonLanguageSelectionScreenState
    extends State<CommonLanguageSelectionScreen> {
  final List<Map<String, dynamic>> languages = [
    {'name': 'English', 'locale': const Locale('en')},
    {'name': 'हिंदी', 'locale': const Locale('hi')},
    {'name': 'বাংলা', 'locale': const Locale('bn')},
    // Add more languages here
  ];

  List<Map<String, dynamic>> filteredLanguages = [];

  @override
  void initState() {
    super.initState();
    filteredLanguages = languages;
  }

  void filterLanguages(String query) {
    setState(() {
      filteredLanguages = languages.where((lang) {
        final name = lang['name'].toLowerCase();
        return name.contains(query.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final languageController = Get.put(LanguageController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Language'),
        centerTitle: true,
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const TrimTimeLogo(size: 100),
            const SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search language...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: filterLanguages,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: filteredLanguages.isEmpty
                  ? const Center(child: Text('No languages found'))
                  : ListView.builder(
                      itemCount: filteredLanguages.length,
                      itemBuilder: (context, index) {
                        final lang = filteredLanguages[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: ElevatedButton(
                            onPressed: () {
                              languageController.setLanguage(lang['locale']);
                              languageController.proceedAfterLanguageSelection();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(context)
                                  .elevatedButtonTheme
                                  .style
                                  ?.backgroundColor
                                  ?.resolve({}),
                              shape: Theme.of(context)
                                  .elevatedButtonTheme
                                  .style
                                  ?.shape
                                  ?.resolve({}),
                              elevation: 4,
                              shadowColor: Colors.amber.withOpacity(0.4),
                              minimumSize: const Size(double.infinity, 50),
                            ),
                            child: Text(
                              lang['name'],
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(color: Colors.white),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
