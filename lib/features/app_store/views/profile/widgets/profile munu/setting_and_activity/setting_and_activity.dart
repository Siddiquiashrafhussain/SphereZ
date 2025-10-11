import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../../../util/theme/theme.dart'; // Import ProfileScreen // Import TAppTheme for theming

class SettingsAndActivityScreen extends StatelessWidget {
  const SettingsAndActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Settings and Activity',
          style: TextStyle(
            color: Theme.of(context).textTheme.bodyLarge!.color,
          ),
        ),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 1,
        leading: IconButton(
          icon: Icon(Icons.arrow_back,
              color: Theme.of(context).iconTheme.color), // Dynamic color
          onPressed: () => Get.back(), // Navigate back to ProfileScreen
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: Icon(Icons.search,
                      color: Theme.of(context).iconTheme.color), // Dynamic icon
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  fillColor: Theme.of(context)
                      .scaffoldBackgroundColor
                      .withOpacity(0.8), // Dynamic background
                  filled: true,
                ),
              ),
            ),

            // Your Account Section
            ListTile(
              leading: CircleAvatar(
                backgroundColor: Theme.of(context).cardColor,
                child: Icon(Icons.person, color: Theme.of(context).iconTheme.color),
              ),
              title: Text(
                'Sony SAB',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).textTheme.bodyLarge!.color,
                ),
              ),
              subtitle: Text(
                '@sony_sab_official\nPassword, security, personal details, ad preferences',
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).textTheme.bodyMedium!.color,
                ),
              ),
              isThreeLine: true,
              trailing: Icon(Icons.arrow_forward_ios,
                  size: 16, color: Theme.of(context).iconTheme.color),
              onTap: () {},
            ),

            // How You Use Sphere Section
            const SectionHeader(title: 'How you use Sphere'),
            const SettingsItem(icon: Icons.bookmark, title: 'Saved'),
            const SettingsItem(icon: Icons.download, title: 'Downloads'),
            const SettingsItem(icon: Icons.history, title: 'History'),
            const SettingsItem(icon: Icons.notifications, title: 'Notifications'),
            const SettingsItem(icon: Icons.timer, title: 'Time management'),

            // For Professionals Section
            const SectionHeader(title: 'For professionals'),
            const SettingsItem(icon: Icons.settings_applications, title: 'Sphere Studio'),
            const SettingsItem(icon: Icons.insights, title: 'Insights'),

            // Who Can See Your Content Section
            const SectionHeader(title: 'Who can see your content'),
            const SettingsItem(icon: Icons.privacy_tip, title: 'Account privacy'),
            const SettingsItem(icon: Icons.group, title: 'Close Friends'),
            const SettingsItem(icon: Icons.block, title: 'Blocked'),

            // How Others Can Interact With You Section
            const SectionHeader(title: 'How others can interact with you'),
            const SettingsItem(icon: Icons.chat, title: 'Messages and story replies'),
            const SettingsItem(icon: Icons.video_call, title: 'Video chat'),
            const SettingsItem(icon: Icons.comment, title: 'Comments'),

            // Your App and Media Section
            const SectionHeader(title: 'Your app and media'),
            const SettingsItem(icon: Icons.perm_device_info, title: 'Device permissions'),
            const SettingsItem(icon: Icons.language, title: 'Language'),
            const SettingsItem(icon: Icons.web, title: 'Website Permissions'),
            const SettingsItem(icon: Icons.bar_chart, title: 'Data usage and media quality'),
            const SettingsItem(icon: Icons.accessibility, title: 'Accessibility and translations'),

            // More Info and Support Section
            const SectionHeader(title: 'More info and support'),
            const SettingsItem(icon: Icons.help, title: 'Help'),
            const SettingsItem(icon: Icons.account_circle, title: 'Account status'),
            const SettingsItem(icon: Icons.privacy_tip_outlined, title: 'Privacy Center'),
            const SettingsItem(icon: Icons.info_outline, title: 'About'),

            // Login and Logout Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Login',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Theme.of(context).textTheme.bodyLarge!.color,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Add Account',
                      style: TextStyle(color: Colors.green),
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Log out',
                      style: TextStyle(color: Colors.red),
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

class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: Theme.of(context).textTheme.bodyLarge!.color,
        ),
      ),
    );
  }
}

class SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const SettingsItem({super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).iconTheme.color),
      title: Text(
        title,
        style: TextStyle(color: Theme.of(context).textTheme.bodyLarge!.color),
      ),
      trailing: Icon(Icons.arrow_forward_ios,
          size: 16, color: Theme.of(context).iconTheme.color),
      onTap: () {},
    );
  }
}

void main() {
  runApp(
    GetMaterialApp(
      theme: TAppTheme.lightTheme, // Light theme
      darkTheme: TAppTheme.darkTheme, // Dark theme
      themeMode: ThemeMode.system, // Automatically switches between light/dark
      home: const SettingsAndActivityScreen(),
    ),
  );
}
