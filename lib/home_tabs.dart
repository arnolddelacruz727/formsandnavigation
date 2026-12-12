import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'courses.dart';
import 'signup_page.dart'; // for signedUpName

// StatefulWidget because the selected tab changes while the app runs
class HomeTabs extends StatefulWidget {
  const HomeTabs({super.key});

  @override
  State<HomeTabs> createState() => _HomeTabsState();
}

class _HomeTabsState extends State<HomeTabs> {
  int index = 0; // which tab is showing, 0 is Courses

  @override
  Widget build(BuildContext context) {
    // the three pages, same order as the destinations below
    final pages = [
      const CoursesTab(),
      const Center(child: Text('Search coming soon')), // placeholder tab
      const ProfileTab(),
    ];

    return Scaffold(
      // IndexedStack keeps every tab alive so scroll position is not lost
      body: IndexedStack(index: index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.school), label: 'Courses'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// list of courses, tapping one opens its detail page
class CoursesTab extends StatelessWidget {
  const CoursesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Courses')),
      body: ListView.builder(
        itemCount: courses.length,
        itemBuilder: (context, i) {
          final course = courses[i];
          return ListTile(
            title: Text(course.code),
            subtitle: Text(course.title),
            // push so the back button returns to this list
            onTap: () => context.push('/courses/${course.id}'),
          );
        },
      ),
    );
  }
}

// shows the name from sign up and a sign out button
class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  // asks first, only signs out if the user pressed Sign out
  Future<void> signOut(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Sign out?'),
        content: const Text('You will go back to the sign up page.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Sign out'),
          ),
        ],
      ),
    );

    // null (tapped outside) and false both do nothing
    if (ok == true && context.mounted) {
      context.go('/signup'); // go replaces the stack
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(signedUpName, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => signOut(context),
              child: const Text('Sign out'),
            ),
          ],
        ),
      ),
    );
  }
}
