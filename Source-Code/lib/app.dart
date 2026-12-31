import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/worry_entry.dart';
import 'screens/calculator_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/history_screen.dart';
import 'screens/onboarding_screen.dart';
import 'theme/app_theme.dart';

class WorryWindowApp extends StatefulWidget {
  const WorryWindowApp({super.key, this.preferences});

  final SharedPreferences? preferences;

  @override
  State<WorryWindowApp> createState() => _WorryWindowAppState();
}

class _WorryWindowAppState extends State<WorryWindowApp> {
  static const _onboardingCompletedKey = 'onboarding_completed';

  int _selectedIndex = 0;
  final List<WorryEntry> _entries = [];
  SharedPreferences? _preferences;
  bool _isLoading = true;
  bool _onboardingCompleted = false;
  bool _isSavingCompletion = false;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final preferences =
        widget.preferences ?? await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _preferences = preferences;
      _onboardingCompleted =
          preferences.getBool(_onboardingCompletedKey) ?? false;
      _isLoading = false;
    });
  }

  Future<void> _completeOnboarding() async {
    if (_isSavingCompletion) return;
    setState(() => _isSavingCompletion = true);
    try {
      final preferences = _preferences ?? await SharedPreferences.getInstance();
      await preferences.setBool(_onboardingCompletedKey, true);
      if (!mounted) return;
      setState(() {
        _preferences = preferences;
        _onboardingCompleted = true;
        _isSavingCompletion = false;
      });
    } catch (_) {
      if (mounted) setState(() => _isSavingCompletion = false);
      rethrow;
    }
  }

  void _addEntry(String text) {
    setState(() {
      _entries.insert(0, WorryEntry(text: text, createdAt: DateTime.now()));
    });
  }

  void _removeEntry(WorryEntry entry) {
    setState(() => _entries.remove(entry));
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return MaterialApp(
        title: 'WorryWindow',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const Scaffold(body: Center(child: CircularProgressIndicator())),
      );
    }

    if (!_onboardingCompleted) {
      return MaterialApp(
        title: 'WorryWindow',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: OnboardingScreen(
          isSaving: _isSavingCompletion,
          onComplete: _completeOnboarding,
        ),
      );
    }

    final pages = <Widget>[
      DashboardScreen(
        entryCount: _entries.length,
        onWrite: () => setState(() => _selectedIndex = 1),
      ),
      JournalScreen(
        entries: _entries,
        onAdd: _addEntry,
        onDelete: _removeEntry,
      ),
      const CalmScreen(),
      JourneyScreen(entries: _entries),
    ];

    return MaterialApp(
      title: 'WorryWindow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: Scaffold(
        body: SafeArea(
          bottom: false,
          child: IndexedStack(index: _selectedIndex, children: pages),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) =>
              setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.edit_note_rounded),
              selectedIcon: Icon(Icons.edit_note_rounded),
              label: 'Journal',
            ),
            NavigationDestination(
              icon: Icon(Icons.spa_outlined),
              selectedIcon: Icon(Icons.spa_rounded),
              label: 'Calm',
            ),
            NavigationDestination(
              icon: Icon(Icons.auto_awesome_outlined),
              selectedIcon: Icon(Icons.auto_awesome_rounded),
              label: 'My journey',
            ),
          ],
        ),
      ),
    );
  }
}
