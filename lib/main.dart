import 'package:flutter/material.dart';
import 'package:ramdhani_4/pages/login_page.dart';
import 'package:ramdhani_4/widgets/chip_widget.dart';
import 'package:ramdhani_4/widgets/header_widget.dart';
import 'package:ramdhani_4/widgets/quest_widget.dart';
import 'package:ramdhani_4/data/quest_data.dart';
import 'package:ramdhani_4/models/quest_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adventure Guild',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.purple, useMaterial3: true),
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginPage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/') {
          if (settings.arguments == null || settings.arguments is! Map) {
            return MaterialPageRoute(builder: (_) => const LoginPage());
          }
          final args = Map<String, dynamic>.from(settings.arguments as Map);
          return MaterialPageRoute(builder: (_) => HomePage(userData: args));
        }
        return null;
      },
    );
  }
}

class HomePage extends StatefulWidget {
  final Map<String, dynamic> userData;
  const HomePage({super.key, required this.userData});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<QuestModel> _quests = questData;

  int get _takenCount => _quests.where((q) => q.isTaken).length;

  @override
  Widget build(BuildContext context) {
    final String name = widget.userData['name'] ?? 'Petualang';
    final int level = widget.userData['level'] ?? 1;
    final String rank = widget.userData['rank'] ?? 'E';
    final String job = widget.userData['job'] ?? 'Novice';

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0D0D2B), Color(0xFF1A0A3D), Color(0xFF2D0060)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // AppBar area
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    const Text('ADVENTURE GUILD',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 2)),
                    const Spacer(),
                    const Icon(Icons.shield, color: Colors.purpleAccent),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header with user data from register
                      HeaderWidget(name: name, role: job, level: level, rank: rank),
                      const SizedBox(height: 12),

                      // Chips
                      Row(
                        children: [
                          ChipWidget(color: Colors.redAccent, label: 'Quest Diambil', icon: Icons.check_circle, value: _takenCount),
                          const SizedBox(width: 8),
                          ChipWidget(color: Colors.amberAccent, label: 'Total Quest', icon: Icons.list_alt, value: _quests.length),
                          const SizedBox(width: 8),
                          ChipWidget(color: Colors.purpleAccent, label: 'Level', icon: Icons.star, value: level),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Quest List Header
                      Row(
                        children: [
                          const Icon(Icons.list_alt, color: Colors.amber, size: 20),
                          const SizedBox(width: 8),
                          const Text('Daftar Quest',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                          const Spacer(),
                          Text('${_quests.length} Quest Tersedia',
                              style: TextStyle(color: Colors.purple.shade300, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Quest List
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _quests.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          return QuestWidget(
                            quest: _quests[index],
                            onUpdate: () => setState(() {}),
                          );
                        },
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}