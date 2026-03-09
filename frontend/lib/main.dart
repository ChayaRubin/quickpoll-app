import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/api/api_client.dart';
import 'core/constants.dart';
import 'providers/auth_provider.dart';
import 'providers/poll_provider.dart';
import 'screens/poll_list_screen.dart';

void main() {
  runApp(const QuickPollApp());
}

class QuickPollApp extends StatelessWidget {
  const QuickPollApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Use localhost for web; for Android emulator use 10.0.2.2:3000
    const baseUrl = String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: 'http://localhost:3000',
    );
    return MultiProvider(
      providers: [
        Provider<ApiClient>(
          create: (_) => ApiClient(baseUrl: baseUrl),
        ),
        ChangeNotifierProvider<AuthProvider>(
          create: (context) => AuthProvider(apiClient: context.read<ApiClient>()),
        ),
        ChangeNotifierProvider<PollProvider>(
          create: (context) => PollProvider(apiClient: context.read<ApiClient>()),
        ),
      ],
      child: MaterialApp(
        title: 'QuickPoll',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primary,
            primary: AppColors.primary,
            secondary: AppColors.secondary,
            surface: AppColors.card,
            error: Colors.red,
            onPrimary: Colors.white,
            onSecondary: Colors.white,
            onSurface: AppColors.text,
            onError: Colors.white,
          ),
          scaffoldBackgroundColor: AppColors.background,
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            centerTitle: true,
            elevation: 0,
          ),
        ),
        home: const PollListScreen(),
      ),
    );
  }
}
