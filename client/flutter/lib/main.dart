import 'package:flutter/material.dart';

void main() => runApp(const YouTubeVpnApp());

class YouTubeVpnApp extends StatelessWidget {
  const YouTubeVpnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YouTube VPN',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF35C98A),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0D1522),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.shield_rounded, color: Color(0xFF35C98A)),
            SizedBox(width: 10),
            Text('YouTube VPN'),
          ],
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 148,
                  height: 148,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF35C98A),
                      width: 3,
                    ),
                  ),
                  child: const Icon(
                    Icons.power_settings_new_rounded,
                    size: 72,
                    color: Color(0xFF35C98A),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'VPN не подключён',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Интерфейс приложения готовится. '
                  'VPN-туннель пока не реализован.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 28),
                const ListTile(
                  leading: Icon(Icons.public_rounded),
                  title: Text('Локация'),
                  trailing: Text('Нидерланды'),
                ),
                const ListTile(
                  leading: Icon(Icons.all_inclusive_rounded),
                  title: Text('Трафик'),
                  trailing: Text('Зависит от сервера'),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Для реального подключения импортируйте профиль '
                  'WireGuard в официальное приложение WireGuard.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Colors.white60),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
