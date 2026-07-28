import 'package:flutter/material.dart';
import '../models/theme_model.dart';

class SettingsScreen extends StatefulWidget {
  final Function(String) onThemeChanged;
  final VoidCallback onDarkModeToggle;
  final bool isDarkMode;
  final String currentTheme;

  const SettingsScreen({
    Key? key,
    required this.onThemeChanged,
    required this.onDarkModeToggle,
    required this.isDarkMode,
    required this.currentTheme,
  }) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Dark Mode Section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Appearance',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: ListTile(
                      title: const Text('Dark Mode'),
                      subtitle: const Text('Use dark theme throughout the app'),
                      trailing: Switch(
                        value: widget.isDarkMode,
                        onChanged: (_) => widget.onDarkModeToggle(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(),

            // Theme Selection
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Color Theme',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 16),
                  ...ThemeModel.themeNames.entries.map((entry) {
                    final isSelected = widget.currentTheme == entry.key;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Card(
                        color: isSelected
                            ? Theme.of(context).colorScheme.primaryContainer
                            : null,
                        child: ListTile(
                          title: Text(entry.value),
                          trailing: isSelected
                              ? Icon(
                                  Icons.check_circle,
                                  color:
                                      Theme.of(context).colorScheme.primary,
                                )
                              : null,
                          onTap: () => widget.onThemeChanged(entry.key),
                        ),
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
            const Divider(),

            // About Section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'About',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Transit Calendar',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium),
                              Text('v1.0.0',
                                  style: Theme.of(context).textTheme.bodySmall),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Manage your train, bus, and tram schedules with ease. Never miss a ride!',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
