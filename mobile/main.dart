import 'package:flutter/material.dart';

void main() => runApp(const PlyrgramApp());

const bg = Color(0xFF090811);
const panel = Color(0xFF171426);
const accent = Color(0xFF9B6CFF);

class PlyrgramApp extends StatelessWidget {
  const PlyrgramApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Plyrgram',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accent,
        brightness: Brightness.dark,
      ),
      useMaterial3: true,
    ),
    home: const MainShell(),
  );
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int tab = 2;

  final pages = const [
    ContactsPage(),
    CallsPage(),
    ChatsPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: pages[tab]),
    bottomNavigationBar: NavigationBar(
      backgroundColor: panel,
      indicatorColor: accent.withValues(alpha: .22),
      selectedIndex: tab,
      onDestinationSelected: (value) => setState(() => tab = value),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.people_outline),
          label: 'Контакты',
        ),
        NavigationDestination(
          icon: Icon(Icons.call_outlined),
          label: 'Звонки',
        ),
        NavigationDestination(
          icon: Icon(Icons.chat_bubble_outline),
          label: 'Чаты',
        ),
        NavigationDestination(
          icon: Icon(Icons.settings_outlined),
          label: 'Настройки',
        ),
      ],
    ),
  );
}

class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final chats = [
      ('Plyrgram News', 'Добро пожаловать в Plyrgram!', 'P', '12:40'),
      ('Alex', 'Отправил(а) фотографию', 'A', '11:28'),
      ('Design Team', 'Новый макет готов', 'D', 'Вчера'),
      ('Saved Messages', 'Заметки и избранное', '★', 'Пн'),
    ];

    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
        child: Row(children: const [
          Icon(Icons.send_rounded, color: accent, size: 28),
          SizedBox(width: 10),
          Text(
            'Plyrgram',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800),
          ),
          Spacer(),
          Icon(Icons.edit_square, color: accent),
        ]),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Поиск',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: panel,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
      const SizedBox(height: 8),
      Expanded(
        child: ListView.separated(
          itemCount: chats.length,
          separatorBuilder: (_, __) => const Divider(
            height: 1,
            indent: 82,
            color: Color(0xFF29243A),
          ),
          itemBuilder: (context, i) {
            final c = chats[i];

            return ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 5,
              ),
              leading: CircleAvatar(
                radius: 26,
                backgroundColor: [
                  accent,
                  const Color(0xFF3B8E91),
                  const Color(0xFFB36B9C),
                  const Color(0xFF5C62A8),
                ][i],
                child: Text(
                  c.$3,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              title: Text(
                c.$1,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(
                c.$2,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: Text(
                c.$4,
                style: const TextStyle(
                  color: Colors.white54,
                  fontSize: 11,
                ),
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatPage(title: c.$1),
                ),
              ),
            );
          },
        ),
      ),
    ]);
  }
}

class ChatPage extends StatelessWidget {
  final String title;

  const ChatPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: const Center(
      child: Text('Подключение сервера сообщений — следующий этап'),
    ),
  );
}

class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});

  @override
  Widget build(BuildContext context) => const Center(
    child: Text(
      'Контакты',
      style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
    ),
  );
}

class CallsPage extends StatelessWidget {
  const CallsPage({super.key});

  @override
  Widget build(BuildContext context) => const Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.call_outlined, size: 58, color: accent),
        SizedBox(height: 12),
        Text(
          'Звонки',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        Text(
          'Раздел будет подключён к серверу позже',
          style: TextStyle(color: Colors.white54),
        ),
      ],
    ),
  );
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const Text(
        'Настройки',
        style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 22),
      const CircleAvatar(
        radius: 38,
        backgroundColor: accent,
        child: Icon(Icons.person, size: 42),
      ),
      const SizedBox(height: 10),
      const Center(
        child: Text(
          'Мой профиль',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
      ),
      const Center(
        child: Text(
          'Plyrgram ID не назначен',
          style: TextStyle(color: Colors.white54),
        ),
      ),
      const SizedBox(height: 20),
      for (final item in [
        (Icons.person_outline, 'Изменить профиль'),
        (Icons.notifications_none, 'Уведомления'),
        (Icons.palette_outlined, 'Оформление'),
        (Icons.card_giftcard, 'Подарки и стикеры'),
        (Icons.stars_outlined, 'Plyr Stars · тестовый баланс'),
        (Icons.lock_outline, 'Конфиденциальность'),
        (Icons.help_outline, 'Помощь'),
      ])
        Card(
          color: panel,
          child: ListTile(
            leading: Icon(item.$1, color: accent),
            title: Text(item.$2),
            trailing: const Icon(Icons.chevron_right),
          ),
        ),
      const Center(
        child: Text(
          'Plyrgram · Starter 0.1.0',
          style: TextStyle(color: Colors.white38),
        ),
      ),
    ],
  );
}
