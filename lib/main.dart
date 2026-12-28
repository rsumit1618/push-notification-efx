import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'views/docs_web_view_tab.dart';
import 'views/fid_dashboard_tab.dart';
import 'views/step_by_step_guide_tab.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  debugPrint('\n======================================================');
  debugPrint('🔥 Initializing Firebase App...');
  debugPrint('======================================================');

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    debugPrint('✅ Firebase initialized successfully with DefaultFirebaseOptions.');
  } catch (e) {
    debugPrint('⚠️ Initial options setup note: $e');
    try {
      // Fallback for native Android google-services.json configuration
      await Firebase.initializeApp();
      debugPrint('✅ Firebase initialized via native google-services.json.');
    } catch (e2) {
      debugPrint('❌ Firebase initialization error: $e2');
    }
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FID Push Notification Hub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF673AB7),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F5F7),
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    FidDashboardTab(),
    StepByStepGuideTab(),
    DocsWebViewTab(),
  ];

  final List<String> _titles = const [
    'FID Dashboard',
    'Setup & Code Guide',
    'Documentation WebView',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _titles[_currentIndex],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF673AB7),
        centerTitle: true,
        elevation: 2,
        shadowColor: const Color(0xFF673AB7).withAlpha(100),
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.fingerprint_rounded),
            selectedIcon: Icon(Icons.fingerprint_rounded, color: Color(0xFF673AB7)),
            label: 'FID Status',
          ),
          NavigationDestination(
            icon: Icon(Icons.integration_instructions_outlined),
            selectedIcon: Icon(Icons.integration_instructions_rounded, color: Color(0xFF673AB7)),
            label: 'Guide & Code',
          ),
          NavigationDestination(
            icon: Icon(Icons.language_rounded),
            selectedIcon: Icon(Icons.language_rounded, color: Color(0xFF673AB7)),
            label: 'Docs WebView',
          ),
        ],
      ),
    );
  }
}
