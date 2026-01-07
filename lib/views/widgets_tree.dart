import 'package:flutter/material.dart';
import 'package:flutter_application_demo/data/notifier.dart';
import 'package:flutter_application_demo/views/pages/home_page.dart';
import 'package:flutter_application_demo/views/pages/profile_page.dart';
import 'package:flutter_application_demo/views/pages/search_page.dart';
import 'package:flutter_application_demo/views/widgets/navbar_widget.dart';

List<Widget> pages = [HomePage(), SearchPage(), ProfilePage()];

class WidgetsTree extends StatelessWidget {
  const WidgetsTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Widgets Tree'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            onPressed: () {
              // Toggle dark mode
              isDarkModeNotifier.value = !isDarkModeNotifier.value;
            },
            icon: ValueListenableBuilder(
              valueListenable: isDarkModeNotifier,
              builder: (context, isDarkMode, child) {
                return Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode);
              },
            ),
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: selectedPageNotifier,
        builder: (context, value, _) {
          return pages[value];
        },
      ),
      bottomNavigationBar: NavbarWidget(),
    );
  }
}
