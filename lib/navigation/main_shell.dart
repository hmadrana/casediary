import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/court_case.dart';
import '../services/auth_service.dart';


class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  void _openSimplePage(String title, String body) {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(title)),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(body, style: const TextStyle(fontSize: 16)),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      const TodayBoardTab(),
      const CasesDirectoryTab(),
      const OcrScannerTab(),
      const LegalAiChatbotTab(),
    ];

    final titles = [
      "Today's Board",
      'Cases Directory',
      'OCR Scanner',
      'Legal AI Assistant',
    ];

    return Scaffold(
      appBar: AppBar(title: Text(titles[_selectedIndex])),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF0F2B46)),
              accountName: Text('Adv. Muhammad Hammad Rana'),
              accountEmail: Text('Solo Advocate • Free Tier (3/15 Cases)'),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.teal,
                child: Icon(Icons.gavel, color: Colors.white),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.workspace_premium),
              title: const Text('SaaS Plan & Billing'),
              subtitle: const Text('Upgrade to Chamber Pro'),
              onTap: () => _openSimplePage(
                'SaaS Subscription Plan',
                'Current Plan: Solo Advocate (Free)\n• Up to 15 active cases\n• 5 OCR scans/month\n• Local SQLite storage\n\nUpgrade to Chamber Pro for unlimited cases, cloud sync, and multi-associate access.',
              ),
            ),
            ListTile(
              leading: const Icon(Icons.sync),
              title: const Text('Offline Sync Status'),
              subtitle: const Text('SQLite Ready • 0 Pending'),
              onTap: () => _openSimplePage(
                'Offline Sync Queue',
                'All records are stored locally in SQLite.\nPending sync items: 0',
              ),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () => _openSimplePage(
                'Settings',
                'Reminder lead time: 24h & 2h before hearing\nTheme: Light / Dark (SharedPreferences in Milestone 2)',
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Logout', style: TextStyle(color: Colors.red)),
              onTap: () => Navigator.pushReplacementNamed(context, '/login'),
            ),
          ],
        ),
      ),
      body: screens[_selectedIndex],
      floatingActionButton: _selectedIndex == 0 || _selectedIndex == 1
          ? FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/add-case'),
        icon: const Icon(Icons.add),
        label: const Text('Add Case'),
      )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.today_outlined),
            selectedIcon: Icon(Icons.today),
            label: 'Today',
          ),
          NavigationDestination(
            icon: Icon(Icons.folder_outlined),
            selectedIcon: Icon(Icons.folder),
            label: 'Cases',
          ),
          NavigationDestination(
            icon: Icon(Icons.document_scanner_outlined),
            selectedIcon: Icon(Icons.document_scanner),
            label: 'OCR Scan',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_outlined),
            selectedIcon: Icon(Icons.chat),
            label: 'Legal AI',
          ),
        ],
      ),
    );
  }
}

class TodayBoardTab extends StatelessWidget {
  const TodayBoardTab({super.key});

  @override
  Widget build(BuildContext context) {
    final todayCases =
    MockData.cases.where((c) => c.status == 'Upcoming').toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Card(
          color: Color(0xFF0F2B46),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Chamber Overview',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                SizedBox(height: 6),
                Text(
                  '3 Total Cases  •  1 Hearing Soon',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Scheduled Hearings',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...todayCases.map((c) => _CaseCard(courtCase: c)),
      ],
    );
  }
}

class CasesDirectoryTab extends StatelessWidget {
  const CasesDirectoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          const Material(
            color: Color(0xFF0F2B46),
            child: TabBar(
              indicatorColor: Colors.tealAccent,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              tabs: [
                Tab(text: 'Upcoming'),
                Tab(text: 'Adjourned'),
                Tab(text: 'Closed'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                _buildCaseList('Upcoming'),
                _buildCaseList('Adjourned'),
                _buildCaseList('Closed'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCaseList(String status) {
    final filtered = MockData.cases.where((c) => c.status == status).toList();
    if (filtered.isEmpty) {
      return Center(child: Text('No $status cases yet.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filtered.length,
      itemBuilder: (_, i) => _CaseCard(courtCase: filtered[i]),
    );
  }
}

class _CaseCard extends StatelessWidget {
  final CourtCase courtCase;
  const _CaseCard({required this.courtCase});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.balance)),
        title: Text(
          courtCase.title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          '${courtCase.caseNumber} • ${courtCase.courtName}\nNext: ${courtCase.nextHearingDate}',
        ),
        isThreeLine: true,
        trailing: Chip(label: Text(courtCase.status)),
        onTap: () => Navigator.pushNamed(
          context,
          '/case-detail',
          arguments: courtCase,
        ),
      ),
    );
  }
}

class OcrScannerTab extends StatelessWidget {
  const OcrScannerTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade400),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.document_scanner, size: 48, color: Colors.teal),
                SizedBox(height: 8),
                Text('Scan Court Notice / Cause-List'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Mock Extracted Text (ML Kit connects in Milestone 3):',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(MockData.sampleOcrText),

          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => Navigator.pushNamed(context, '/add-case'),
            icon: const Icon(Icons.auto_fix_high),
            label: const Text('Pre-fill New Case Form'),
          ),
        ],
      ),
    );
  }
}

class LegalAiChatbotTab extends StatefulWidget {
  const LegalAiChatbotTab({super.key});

  @override
  State<LegalAiChatbotTab> createState() => _LegalAiChatbotTabState();
}

class _LegalAiChatbotTabState extends State<LegalAiChatbotTab> {
  final _controller = TextEditingController();
  final List<Map<String, String>> _messages = [



  {
  'sender': 'ai',
  'text':
  'Hello! Ask me about your upcoming hearings, case summaries, or request an adjournment draft.',
  },
  ];

  void _sendMockMessage(String text) {
    if (text.trim().isEmpty) return;
    setState(() {
      _messages.add({'sender': 'user', 'text': text.trim()});
      _messages.add({
        'sender': 'ai',
        'text':
        '[Milestone 1 Mock Reply] You have 1 upcoming hearing: Ali Raza vs. State (19 Dec 2026). REST API connects in Milestone 3.',
      });
    });
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _messages.length,
            itemBuilder: (_, i) {
              final isUser = _messages[i]['sender'] == 'user';
              return Align(
                alignment:
                isUser ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isUser
                        ? const Color(0xFF0F2B46)
                        : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _messages[i]['text'] ?? '',
                    style: TextStyle(
                      color: isUser ? Colors.white : Colors.black87,
                    ),
                  ),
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
                  controller: _controller,
                  decoration: const InputDecoration(
                    hintText: 'Ask Legal AI...',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                onPressed: () => _sendMockMessage(_controller.text),
                icon: const Icon(Icons.send),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

