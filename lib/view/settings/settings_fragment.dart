import 'package:flutter/material.dart';

class SettingsFragment extends StatefulWidget {
  const SettingsFragment({super.key});

  @override
  State<SettingsFragment> createState() => _SettingsFragmentState();
}

class _SettingsFragmentState extends State<SettingsFragment> {
  bool notificationsEnabled = true;
  bool darkTheme = true;
  bool isAdmin = false; // Добавил переменную для админского режима

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF141414),
      appBar: AppBar(
        backgroundColor: const Color(0xFF222222),
        title: const Text('Настройки'),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            activeThumbColor: const Color(0xFF00E676),
            title: const Text('Уведомления', style: TextStyle(color: Colors.white)),
            subtitle: const Text('Получать уведомления о статусе серверов',
                style: TextStyle(color: Colors.grey)),
            value: notificationsEnabled,
            onChanged: (val) {
              setState(() => notificationsEnabled = val!);
            },
          ),
          const Divider(color: Color(0xFF333333)),
          SwitchListTile(
            activeThumbColor: const Color(0xFF00E676),
            title: const Text('Админский режим', style: TextStyle(color: Colors.white)),
            subtitle: const Text('Доступ к функциям администратора',
                style: TextStyle(color: Colors.grey)),
            value: isAdmin,
            onChanged: (val) {
              setState(() => isAdmin = val!);
            },
          ),
          const Divider(color: Color(0xFF333333)),
          SwitchListTile(
            activeThumbColor: const Color(0xFF00E676),
            title: const Text('Тёмная тема', style: TextStyle(color: Colors.white)),
            subtitle: const Text('Изменить внешний вид приложения',
                style: TextStyle(color: Colors.grey)),
            value: darkTheme,
            onChanged: (val) {
              setState(() => darkTheme = val!);
            },
          ),
          const Divider(color: Color(0xFF333333)),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text('Выйти из аккаунта',
                style: TextStyle(color: Colors.redAccent)),
            onTap: () {
              // Здесь будет выход из аккаунта
            },
          ),
        ],
      ),
    );
  }
}




