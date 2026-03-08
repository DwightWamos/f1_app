import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = false;
  bool _darkMode = true;
  String? _selectedLanguage = 'English';

  final List<String> _languages = [
    'English',
    'Filipino (Tagalog)',
    'Japanese',
    'Chinese (Simplified)',
    'Arabic',
    'Spanish',
    'French',
    'German',
    'Portuguese',
    'Italian',
    'Korean',
    'Dutch',
    'Russian',
    'Hindi',
    'Swedish',
    'Norwegian',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F0F0F),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Settings',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),

            // Notifications
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1C1C1E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Push Notifications', style: TextStyle(color: Colors.white, fontSize: 16)),
                  Switch.adaptive(
                    value: _pushNotifications,
                    onChanged: (val) => setState(() => _pushNotifications = val),
                    activeColor: Colors.white,
                    activeTrackColor: const Color(0xFFE10600),
                    inactiveThumbColor: Colors.grey[400],
                    inactiveTrackColor: Colors.grey[800],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Appearance
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1C1C1E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Dark Mode', style: TextStyle(color: Colors.white, fontSize: 16)),
                  Switch.adaptive(
                    value: _darkMode,
                    onChanged: (val) => setState(() => _darkMode = val),
                    activeColor: Colors.white,
                    activeTrackColor: const Color(0xFFE10600),
                    inactiveThumbColor: Colors.grey[400],
                    inactiveTrackColor: Colors.grey[800],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Language
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1C1C1E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'LANGUAGE',
                    style: TextStyle(color: Color(0xFFE10600), fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _selectedLanguage,
                    decoration: const InputDecoration(
                      filled: true,
                      fillColor: Color(0xFF2C2C2E),
                      border: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.all(Radius.circular(12))),
                    ),
                    dropdownColor: const Color(0xFF2C2C2E),
                    style: const TextStyle(color: Colors.white),
                    items: _languages.map((lang) => DropdownMenuItem(value: lang, child: Text(lang))).toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() => _selectedLanguage = val);
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Language changed to $val')));
                      }
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // About
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1C1C1E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  // Text('ABOUT', style: TextStyle(color: Color(0xFFE10600), fontSize: 18, fontWeight: FontWeight.bold)),
                  // SizedBox(height: 16),
                  // _AboutRow('App Version', '1.0.0'),
                  // Divider(color: Colors.white12),
                  // _AboutRow('Season', '2026'),
                  // Divider(color: Colors.white12),
                  // _AboutRow('Data Updated', 'March 2026'),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _AboutRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 16)),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 16)),
        ],
      ),
    );
  }
}