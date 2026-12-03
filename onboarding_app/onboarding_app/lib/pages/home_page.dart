import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../main.dart';
import '../service/prefs_service.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _logout(BuildContext context) async {
    await PrefsService.clearSession();
    if (!context.mounted) return;
    context.go('/login');
  }

  Future<void> _reset(BuildContext context) async {
    await PrefsService.resetAll();
    if (!context.mounted) return;
    context.go('/onboarding');
  }

  @override
  Widget build(BuildContext context) {
    final nama = PrefsService.getUsername() ?? '-';
    final loginAt = PrefsService.getLoginAt();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Beranda'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 40,
                child: Text(
                  nama[0].toUpperCase(),
                  style: const TextStyle(fontSize: 32),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Halo, $nama!',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              if (loginAt != null)
                Text('Login sejak ${loginAt.toLocal()}'.split('.').first),
              const SizedBox(height: 24),
              ValueListenableBuilder<ThemeMode>(
                valueListenable: themeMode,
                builder: (context, mode, _) => SwitchListTile(
                  title: const Text('Mode Gelap'),
                  secondary: const Icon(Icons.dark_mode),
                  value: mode == ThemeMode.dark,
                  onChanged: (v) async {
                    themeMode.value = v ? ThemeMode.dark : ThemeMode.light;
                    await PrefsService.setDarkMode(v);
                  },
                ),
              ),
              const SizedBox(height: 16),
              TextButton.icon(
                onPressed: () => _reset(context),
                icon: const Icon(Icons.restart_alt),
                label: const Text('Reset semua data (uji ulang)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}