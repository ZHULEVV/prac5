import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'di/di.dart';
import 'pages/home/bloc/devices_bloc.dart';
import 'routes.dart';
import 'pages/loading_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/home/home_page.dart';
import 'pages/detail_page.dart';
import 'pages/profile_page.dart';
import 'theme/app_theme.dart';
import 'theme/theme_cubit.dart';

void main() {
  setupDI();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ThemeCubit>(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Электронные устройства',
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeMode,
            initialRoute: Routes.loading,
            routes: {
              Routes.loading: (_) => const LoadingPage(),
              Routes.login: (_) => const LoginPage(),
              Routes.register: (_) => const RegisterPage(),
              Routes.home: (_) => BlocProvider(
                create: (_) =>
                    getIt<DevicesBloc>()..add(const LoadDevicesEvent()),
                child: const HomePage(),
              ),
              Routes.detail: (_) => const DetailPage(),
              Routes.profile: (_) => const ProfilePage(),
            },
          );
        },
      ),
    );
  }
}
