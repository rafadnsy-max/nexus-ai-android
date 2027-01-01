import 'package:flutter/material.dart';

void main() {
  runApp(const NexusApp());
}

class NexusApp extends StatelessWidget {
  const NexusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NEXUS AI',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF16C8E8),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF080E19),
      ),
      home: const NexusHome(),
    );
  }
}

class NexusHome extends StatefulWidget {
  const NexusHome({super.key});

  @override
  State<NexusHome> createState() => _NexusHomeState();
}

class _NexusHomeState extends State<NexusHome> {
  int selectedPage = 0;

  final List<String> pages = [
    'Home',
    'AI Chat',
    'AI Tools',
    'Settings',
  ];

  final List<IconData> icons = [
    Icons.home_rounded,
    Icons.chat_rounded,
    Icons.build_rounded,
    Icons.settings_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF080E19),
        title: const Row(
          children: [
            Icon(Icons.auto_awesome, color: Color(0xFF16C8E8)),
            SizedBox(width: 10),
            Text(
              'NEXUS AI',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 18),
            child: Icon(Icons.account_circle_outlined),
          ),
        ],
      ),
      body: IndexedStack(
        index: selectedPage,
        children: [
          const HomePage(),
          const ChatPage(),
          const ToolsPage(),
          const SettingsPage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedPage,
        onDestinationSelected: (index) {
          setState(() => selectedPage = index);
        },
        destinations: List.generate(4, (index) {
          return NavigationDestination(
            icon: Icon(icons[index]),
            label: pages[index],
          );
        }),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final tools = [
      [Icons.chat, 'AI Chat', 'AI assistant'],
      [Icons.code, 'Coding', 'HTML, CSS, JS'],
      [Icons.language, 'Website Builder', 'Create websites'],
      [Icons.bug_report, 'Debugging', 'Fix code errors'],
      [Icons.image, 'Image Generator', 'Create images'],
      [Icons.android, 'Android Tools', 'Technical help'],
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF124B70),
                  Color(0xFF14243D),
                ],
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.auto_awesome,
                  color: Color(0xFF64E5FF),
                  size: 36,
                ),
                SizedBox(height: 16),
                Text(
                  'Hello, Welcome!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Your multifunctional AI assistant.',
                  style: TextStyle(color: Colors.white70),
                ),
                SizedBox(height: 16),
                Text(
                  'NEXUS AI • VERSION 1.0',
                  style: TextStyle(
                    color: Color(0xFF64E5FF),
                    fontSize: 11,
                    letterSpacing: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          const Text(
            'AI FEATURES',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: tools.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.15,
            ),
            itemBuilder: (context, index) {
              final item = tools[index];
              return Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: const Color(0xFF121E30),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: const Color(0xFF24384E),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      item[0] as IconData,
                      color: const Color(0xFF48D8F5),
                      size: 29,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      item[1] as String,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      item[2] as String,
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 22),
          const Text(
            'SYSTEM STATUS',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Card(
            color: Color(0xFF121E30),
            child: ListTile(
              leading: Icon(
                Icons.check_circle,
                color: Colors.greenAccent,
              ),
              title: Text('Application Interface'),
              subtitle: Text('Running in demo mode'),
              trailing: Text('READY'),
            ),
          ),
        ],
      ),
    );
  }
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final controller = TextEditingController();

  final messages = <String>[
    'Halo! Saya NEXUS AI. Saat ini saya berjalan dalam mode demo.',
  ];

  void sendMessage() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add('Kamu: $text');
      messages.add(
        'NEXUS AI: Pesan diterima! AI API akan dihubungkan pada tahap berikutnya.',
      );
    });

    controller.clear();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(15),
          child: Text(
            'NEXUS AI CHAT • DEMO MODE',
            style: TextStyle(color: Colors.cyanAccent),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(15),
            itemCount: messages.length,
            itemBuilder: (context, index) {
              return Card(
                color: const Color(0xFF15243A),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Text(messages[index]),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  onSubmitted: (_) => sendMessage(),
                  decoration: InputDecoration(
                    hintText: 'Tulis pesan...',
                    filled: true,
                    fillColor: const Color(0xFF15243A),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: sendMessage,
                icon: const Icon(
                  Icons.send,
                  color: Colors.cyanAccent,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ToolsPage extends StatelessWidget {
  const ToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'AI Tools\nModules will be added soon.',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 20),
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'NEXUS AI Settings\nVersion 1.0.0',
        textAlign: TextAlign.center,
      ),
    );
  }
}
