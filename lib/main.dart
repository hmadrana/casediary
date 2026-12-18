import 'package:flutter/material.dart';
import 'models/court_case.dart';
import 'navigation/main_shell.dart';

void main() => runApp(const CaseDiaryApp());

class CaseDiaryApp extends StatelessWidget {
  const CaseDiaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CaseDiary',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF0F2B46),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginPlaceholderScreen(),
        '/home': (_) => const MainShell(),
        '/add-case': (_) => const AddCasePlaceholderScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/case-detail') {
          final c = settings.arguments as CourtCase;
          return MaterialPageRoute(
            builder: (_) => Scaffold(
              appBar: AppBar(title: Text(c.caseNumber)),
              body: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      c.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('Court: ${c.courtName}'),
                    Text('Judge: ${c.judgeName}'),
                    Text('Client: ${c.clientName} (${c.clientPhone})'),
                    Text('Next Hearing: ${c.nextHearingDate}'),
                    Text('Purpose: ${c.purpose}'),
                    Text('Status: ${c.status}'),
                  ],
                ),
              ),
            ),
          );
        }
        return null;
      },
    );
  }
}

class LoginPlaceholderScreen extends StatelessWidget {
  const LoginPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.gavel, size: 64, color: Color(0xFF0F2B46)),
            const SizedBox(height: 12),
            const Text(
              'CaseDiary',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Offline-First Legal Practice SaaS',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () =>
                  Navigator.pushReplacementNamed(context, '/home'),
              child: const Text('Login (Milestone 1 Demo)'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () =>
                  Navigator.pushReplacementNamed(context, '/home'),
              icon: const Icon(Icons.login),
              label: const Text('Continue with Google'),
            ),
          ],
        ),
      ),
    );
  }
}

class AddCasePlaceholderScreen extends StatelessWidget {
  const AddCasePlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Case')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const TextField(
            decoration: InputDecoration(
              labelText: 'Case Number',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Case Title',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Court Name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Next Hearing Date',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Save Case (SQLite in Milestone 2)'),
          ),
        ],
      ),
    );
  }
}
