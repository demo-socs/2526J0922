import 'package:material_ui/material_ui.dart';

import 'providers/auth_controller.dart';
import 'providers/learning_controller.dart';
import 'screens/glossary_screen.dart';
import 'screens/guides_screen.dart';
import 'screens/home_screen.dart';
import 'screens/practice_screen.dart';
import 'screens/saved_screen.dart';
import 'theme/app_theme.dart';

class WorkTermsApp extends StatefulWidget {
  const WorkTermsApp({
    super.key,
    this.controller,
    this.authController,
  });

  final LearningController? controller;
  final AuthController? authController;

  @override
  State<WorkTermsApp> createState() => _WorkTermsAppState();
}

class _WorkTermsAppState extends State<WorkTermsApp> {
  late final LearningController _controller;
  late final AuthController _authController;
  late final bool _ownsController;
  late final bool _ownsAuthController;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _ownsAuthController = widget.authController == null;
    _controller = widget.controller ?? LearningController();
    _authController = widget.authController ?? AuthController();
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    if (_ownsAuthController) {
      _authController.dispose();
    }
    super.dispose();
  }

  void _navigateToTab(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([_controller, _authController]),
      builder: (context, _) {
        final destinations = <Widget>[
          HomeScreen(
            controller: _controller,
            authController: _authController,
            onOpenGlossary: () => _navigateToTab(1),
            onOpenPractice: () => _navigateToTab(2),
            onOpenSaved: () => _navigateToTab(3),
            onOpenGuides: () => _navigateToTab(4),
          ),
          GlossaryScreen(controller: _controller),
          PracticeScreen(controller: _controller),
          SavedScreen(
            controller: _controller,
            onBrowseGlossary: () => _navigateToTab(1),
            onStartPractice: () => _navigateToTab(2),
          ),
          GuidesScreen(controller: _controller),
        ];

        return MaterialApp(
          title: 'WorkTerms Glossary',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _controller.themeMode,
          home: Scaffold(
            body: IndexedStack(index: _selectedIndex, children: destinations),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: _navigateToTab,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.menu_book_outlined),
                  selectedIcon: Icon(Icons.menu_book),
                  label: 'Glossary',
                ),
                NavigationDestination(
                  icon: Icon(Icons.quiz_outlined),
                  selectedIcon: Icon(Icons.quiz),
                  label: 'Practice',
                ),
                NavigationDestination(
                  icon: Icon(Icons.bookmark_outline),
                  selectedIcon: Icon(Icons.bookmark),
                  label: 'Saved',
                ),
                NavigationDestination(
                  icon: Icon(Icons.checklist_outlined),
                  selectedIcon: Icon(Icons.checklist),
                  label: 'Guides',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
