import 'package:material_ui/material_ui.dart';

import '../data/strings.dart';
import '../theme.dart';
import 'basics_screen.dart';
import 'home_screen.dart';
import 'library_screen.dart';

/// The three main tabs.
class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context), c = GymColors.of(context);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: IndexedStack(index: _tab, children: const [
          HomeScreen(),
          LibraryScreen(),
          BasicsScreen(),
        ]),
      ),
      bottomNavigationBar: DecoratedBox(
        decoration:
            BoxDecoration(border: Border(top: BorderSide(color: c.line))),
        child: BottomNavigationBar(
          currentIndex: _tab,
          onTap: (i) => setState(() => _tab = i),
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          backgroundColor: c.card,
          selectedItemColor: c.blueText,
          unselectedItemColor: c.muted,
          selectedFontSize: 15,
          unselectedFontSize: 15,
          selectedLabelStyle: bold,
          iconSize: 27,
          items: [
            BottomNavigationBarItem(
                icon: const Icon(Icons.fitness_center_rounded),
                label: s.tabWorkout),
            BottomNavigationBarItem(
                icon: const Icon(Icons.grid_view_rounded), label: s.tabLibrary),
            BottomNavigationBarItem(
                icon: const Icon(Icons.menu_book_rounded), label: s.tabBasics),
          ],
        ),
      ),
    );
  }
}
