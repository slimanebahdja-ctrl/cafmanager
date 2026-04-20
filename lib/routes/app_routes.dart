import 'package:flutter/material.dart';

import '../presentation/manager_dashboard_screen/manager_dashboard_screen.dart';
import '../presentation/sign_up_login_screen/sign_up_login_screen.dart';
import '../presentation/worker_pos_screen/worker_pos_screen.dart';

class AppRoutes {
  static const String initial = '/';
  static const String signUpLoginScreen = '/sign-up-login-screen';
  static const String workerPosScreen = '/worker-pos-screen';
  static const String managerDashboardScreen = '/manager-dashboard-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SignUpLoginScreen(),
    signUpLoginScreen: (context) => const SignUpLoginScreen(),
    workerPosScreen: (context) => const WorkerPosScreen(),
    managerDashboardScreen: (context) => const ManagerDashboardScreen(),
  };
}
