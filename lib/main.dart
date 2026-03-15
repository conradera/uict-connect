import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:uict_connect/utils/app_theme.dart';
import 'package:uict_connect/screens/auth/splash_screen.dart';
import 'package:uict_connect/screens/auth/welcome_screen.dart';
import 'package:uict_connect/screens/auth/sign_up_screen.dart';
import 'package:uict_connect/screens/auth/sign_in_screen.dart';
import 'package:uict_connect/screens/home/main_shell.dart';

import 'package:uict_connect/screens/profile/profile_screen.dart';
import 'package:uict_connect/screens/profile/edit_profile_screen.dart';
import 'package:uict_connect/screens/communities/communities_screen.dart';
import 'package:uict_connect/screens/settings/settings_screen.dart';
import 'package:uict_connect/screens/settings/account_screen.dart';
import 'package:uict_connect/screens/marketplace/marketplace_screen.dart';
import 'package:uict_connect/screens/events/events_screen.dart';
import 'package:uict_connect/screens/documents/documents_screen.dart';
import 'package:uict_connect/screens/suggestions/suggestion_box_screen.dart';
import 'package:uict_connect/screens/home/campus_map_screen.dart';
import 'package:uict_connect/screens/home/bookmarks_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const UICTConnectApp());
}

class UICTConnectApp extends StatelessWidget {
  const UICTConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UICT Connect',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/welcome': (context) => const WelcomeScreen(),
        '/sign-up': (context) => const SignUpScreen(),
        '/sign-in': (context) => const SignInScreen(),
        '/home': (context) => const MainShell(),

        '/profile': (context) => const ProfileScreen(),
        '/edit-profile': (context) => const EditProfileScreen(),
        '/communities': (context) => const CommunitiesScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/account': (context) => const AccountScreen(),
        '/marketplace': (context) => const MarketplaceScreen(),
        '/events': (context) => const EventsScreen(),
        '/documents': (context) => const DocumentsScreen(),
        '/suggestions': (context) => const SuggestionBoxScreen(),
        '/campus-map': (context) => const CampusMapScreen(),
        '/bookmarks': (context) => const BookmarksScreen(),
      },
    );
  }
}
