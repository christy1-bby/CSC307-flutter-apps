import 'package:flutter/material.dart';

/// Side panel (Drawer). [onSelect] receives the tab index to open.
class AppDrawer extends StatelessWidget {
  final void Function(int index) onSelect;

  const AppDrawer({super.key, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: theme.colorScheme.primaryContainer),
            child: Row(
              children: [
                // ClipRRect gives the logo rounded corners.
                ClipRRect(
                  borderRadius: BorderRadius.circular(40),
                  child: Image.asset(
                    'assets/images/logo.png',
                    width: 64,
                    height: 64,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child:
                      Text('Tip Splitter', style: theme.textTheme.titleLarge),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.calculate),
            title: const Text('Calculator'),
            onTap: () => onSelect(0),
          ),
          ListTile(
            leading: const Icon(Icons.receipt_long),
            title: const Text('History'),
            onTap: () => onSelect(1),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About'),
            onTap: () {
              Navigator.pop(context);
              showAboutDialog(
                context: context,
                applicationName: 'Tip Splitter',
                applicationVersion: '1.0.0',
                children: const [
                  Text('Split a bill and tip fairly between friends.'),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
