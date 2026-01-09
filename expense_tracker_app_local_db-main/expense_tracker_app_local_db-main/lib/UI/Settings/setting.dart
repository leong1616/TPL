import 'package:expense_tracker_app_2/UI/Settings/Model/dev.dart';
import 'package:flutter/material.dart';
import '../../providers/provider.dart';
import 'package:provider/provider.dart';
import '../../utils/colors.dart';

class MorePage extends StatelessWidget {
  const MorePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<AddListProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          "Settings",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 20),

          // Dark Mode
          ListTile(
            title: const Text(
              "Dark Mode",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: Switch(
              value: homeProvider.isDarkTheme,
              onChanged: (value) {
                homeProvider.toggleTheme();
              },
            ),
          ),

          const Divider(indent: 20, endIndent: 20),

          // About Dev
          ListTile(
            title: const Text(
              "About Dev",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: const Icon(Icons.info),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutUsPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
