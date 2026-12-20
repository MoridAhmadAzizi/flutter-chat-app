import 'package:flutter/material.dart';
import 'package:flutter_chat_app/auth/auth_service.dart';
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
                    child: Center(
                      child: Icon(
                        Icons.message,
                        color: Theme.of(context).colorScheme.primary,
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
                    leading: Icon(Icons.home_outlined, size: 26),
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
                    leading: Icon(Icons.settings_outlined, size: 26),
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
                  leading: Icon(Icons.logout_outlined, size: 26),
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
