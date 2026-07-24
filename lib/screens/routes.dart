import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'dashboard_screen.dart';
import 'profile_screen.dart';
import 'history_screen.dart';
import 'notification_screen.dart';
import 'update_data_screen.dart';

class AppRoutes {
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String profile = '/profile';
  static const String history = '/history';
  static const String notification = '/notification';
  static const String updateData = '/update-data';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      login: (context) => const LoginScreen(),
      dashboard: (context) => const DashboardScreen(),
      profile: (context) => const ProfileScreen(),
      history: (context) => const HistoryScreen(), 
      updateData: (context) => const UpdateDataScreen(), 
      // notification: (context) => const NotificationScreen(),
      // updateData: (context) => const UpdateDataScreen(),
    };
  }
}