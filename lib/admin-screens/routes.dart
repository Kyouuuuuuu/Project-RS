import 'package:flutter/material.dart';

// Impor dari folder admin-screens
import 'login_screen.dart';
import 'dashboard_screen.dart';
import 'profile_screen.dart';
import 'history_screen.dart';
// r
import 'update_data_screen.dart';

// Impor dari folder user-screens
import 'package:gabut_flutter/user-screens/UserHomeScreen.dart'; // Sesuaikan nama file screen user kamu

class AppRoutes {
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String userHome = '/user-home'; // Rute untuk User biasa
  static const String profile = '/profile';
  static const String history = '/history';
  static const String notification = '/notification';
  static const String updateData = '/update-data';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      login: (context) => const LoginScreen(),
      dashboard: (context) => const DashboardScreen(),
      
      // Rute yang mengarahkan ke Screen di folder user-screens
      userHome: (context) => const UserHomeScreen(), 
      
      profile: (context) => const ProfileScreen(),
      history: (context) => const HistoryScreen(), 
      updateData: (context) => const UpdateDataScreen(),
      // notification: (context) => const NotificationScreen(),
    };
  }
}