import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:flutter_chat_app/services/auth/auth_service.dart';
import 'package:flutter_chat_app/pages/settings_page.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    void logout() {
      final authService = AuthService();
      authService.signout();
    }

    return Theme(
      data: Theme.of(context).copyWith(
        splashFactory: NoSplash.splashFactory,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
      ),
      child: Drawer(
        
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
        backgroundColor: Theme.of(context).colorScheme.surface,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                DividerTheme(
                  data: DividerTheme.of(context).copyWith(
                    color: Theme.of(context).colorScheme.tertiary,
                    thickness: 1.2,
                    
                  ),

                  child: DrawerHeader(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4)
                    ),
                    child: Center(
                      child: Icon(
                        LucideIcons.messageSquare,
                        color: Theme.of(context).colorScheme.tertiary,
                        size: 60,
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 15.0),
                  child: ListTile(
                    title: Text(
                      "H O M E",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    leading: const Icon(LucideIcons.house, size: 26),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15.0),
                  child: ListTile(
                    hoverColor: Colors.transparent,
                    splashColor: Colors.transparent,

                    title: Text(
                      "S E T T I N G S",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    leading: const Icon(LucideIcons.settings, size: 26),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SettingsPage()),
                      );
                    },
                  ),
                ),
              ],
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(left: 15.0, bottom: 12),
                child: ListTile(
                  title: Text(
                    "L O G O U T",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
                  ),
                  leading: const Icon(LucideIcons.logOut, size: 26),
                  onTap: logout,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
