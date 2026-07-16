import 'package:flutter/material.dart';

import 'features/dtn/presentation/dtn_simulator_page.dart';
import 'features/dashboard/presentation/dashboard_page.dart';
import 'features/message_queue/presentation/message_queue_page.dart';
import 'features/relay/presentation/relay_page.dart';
import 'features/users/presentation/users_page.dart';

class XenHubApp extends StatelessWidget {
  const XenHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF2457D6),
      brightness: Brightness.light,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'XenHub',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        appBarTheme: AppBarTheme(
          backgroundColor: scheme.surface,
          surfaceTintColor: Colors.transparent,
          centerTitle: false,
          toolbarHeight: 72,
        ),
        tabBarTheme: TabBarThemeData(
          labelColor: scheme.primary,
          unselectedLabelColor: scheme.onSurfaceVariant,
          indicatorColor: scheme.primary,
          dividerColor: Colors.transparent,
        ),
        cardTheme: CardThemeData(
          color: scheme.surface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: scheme.surfaceContainerHighest.withValues(alpha: 0.35),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: scheme.primary, width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
      home: DefaultTabController(
        length: 5,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('XenHub'),
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Dashboard'),
                Tab(text: 'Users'),
                Tab(text: 'Queue'),
                Tab(text: 'Relay'),
                Tab(text: 'DTN'),
              ],
            ),
          ),
          body: const TabBarView(
            children: [
              DashboardPage(),
              UsersPage(),
              MessageQueuePage(),
              RelayPage(),
              DtnSimulatorPage(),
            ],
          ),
        ),
      ),
    );
  }
}
