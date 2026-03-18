import 'package:app/screens/dashboard/dashboard.dart';

import 'package:app/screens/settings/app_settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app/providers/auth_provider.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = '/home';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(authProvider.warehouseName ?? 'Home'),
        actions: [
          PopupMenuButton<String>(
            icon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  child: Text(
                    (authProvider.username ?? 'U')
                        .trim()
                        .characters
                        .first
                        .toUpperCase(),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onPrimary,
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 110),
                  child: Text(
                    authProvider.username ?? 'User',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.keyboard_arrow_down),
                const SizedBox(width: 8),
              ],
            ),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'settings',
                child: Row(
                  children: [
                    Icon(Icons.settings, size: 20),
                    SizedBox(width: 12),
                    Text('App Settings'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, size: 20),
                    SizedBox(width: 12),
                    Text('Logout'),
                  ],
                ),
              ),
            ],
            onSelected: (value) async {
              if (value == 'settings') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AppSettingsScreen(),
                  ),
                );
              } else if (value == 'logout') {
                authProvider.logout();
                if (context.mounted) {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    '/domain',
                    (Route<dynamic> route) => false,
                  );
                }
              }
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    authProvider.username ?? 'User',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                    ),
                  ),
                  Text(
                    authProvider.email ?? '',
                    style: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            const ListTile(
              leading: Icon(Icons.home),
              title: Text('Dashboard'),
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Inbound Management',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Builder(
              builder: (drawerContext) => _buildDrawerItem(
                drawerContext,
                Icons.receipt,
                'Receipts',
                onTap: () {
                               },
              ),
            ),
            Builder(
              builder: (drawerContext) => _buildDrawerItem(
                drawerContext,
                Icons.label,
                'Batch Labeling',
                onTap: () {
                               },
              ),
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Storage Management',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            _buildDrawerItem(context, Icons.pallet, 'Stock Transfer by pallet'),
            _buildDrawerItem(
                context, Icons.location_on, 'Stock transfer by location'),
            Builder(
              builder: (drawerContext) => _buildDrawerItem(
                drawerContext,
                Icons.receipt,
                'Cycle Count',
                onTap: () {
       
                },
              ),
            ),

            Builder(
              builder: (drawerContext) => _buildDrawerItem(
                drawerContext,
                Icons.inventory,
                'Putaway',
                onTap: () {
               
                },
              ),
            ),
            _buildDrawerItem(
                context, Icons.repeat, 'Stock Replenishment-System'),
            _buildDrawerItem(context, Icons.person, 'Stock Replenishment-User'),
            const Divider(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Movement Confirmation',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Builder(
              builder: (drawerContext) => _buildDrawerItem(
                drawerContext,
                Icons.warehouse,
                'Putaway',
                onTap: () {
                            },
              ),
            ),
            _buildDrawerItem(
              context,
              Icons.transfer_within_a_station,
              'Stock Transfer',
              onTap: () {}
            ),
            _buildDrawerItem(context, Icons.repeat_one, 'Stock Replenishment'),
            Builder(
              builder: (drawerContext) => _buildDrawerItem(
                drawerContext,
                Icons.exit_to_app,
                'Stock Issuance',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const StageListScreen(
                        title: 'Stock Issuance',
                        type: 'SI',
                      ),
                    ),
                  );
                },
              ),
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Reports & Inquiry',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Builder(
              builder: (drawerContext) => _buildDrawerItem(
                drawerContext,
                Icons.info,
                'Batch Info',
                onTap: () {
           		{}
                },
              ),
            ),
            Builder(
              builder: (drawerContext) => _buildDrawerItem(
                drawerContext,
                Icons.inventory_2,
                'Item Info',
                onTap: () {
               
                },
              ),
            ),
            Builder(
              builder: (drawerContext) => _buildDrawerItem(
                drawerContext,
                Icons.list_alt,
                'Item Inventory Info',
                onTap: () {
            
                },
              ),
            ),
            Builder(
              builder: (drawerContext) => _buildDrawerItem(
                drawerContext,
                Icons.assignment,
                'Item Inventory Report',
                onTap: () {
                               },
              ),
            ),
            const Divider(),
            Builder(
              builder: (drawerContext) => ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Logout'),
                onTap: () async {
                  Navigator.of(drawerContext).pop();
                  authProvider.logout();
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    '/domain',
                    (Route<dynamic> route) => false,
                  );
                },
              ),
            ),
          ],
        ),
      ),
      body: const Dashboard(),
    );
  }

  Widget _buildDrawerItem(BuildContext context, IconData icon, String title,
      {VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        if (onTap != null) {
          Future.delayed(const Duration(milliseconds: 200), onTap);
        }
      },
    );
  }
}
