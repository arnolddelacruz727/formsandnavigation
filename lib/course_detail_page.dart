import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'courses.dart';

// stateless, the dialog result is used right away so nothing to store
class CourseDetailPage extends StatelessWidget {
  final String id; // id comes from the route path
  const CourseDetailPage({super.key, required this.id});

  // asks first, snackbar only shows if the user pressed Enroll
  Future<void> enroll(BuildContext context, Course course) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Enroll?'),
        content: Text('Enroll in ${course.code}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Enroll'),
          ),
        ],
      ),
    );

    // tapping outside the dialog gives null, so check ok == true
    if (ok == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Enrolled in ${course.code}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final course = findCourse(id); // null when the id is not in the list

    // these are empty and the if else fills in what should show
    String appBarTitle = 'Course';
    String message = '';
    String titleText = '';
    String idText = '';
    bool notFound = false;

    // if else statement
    // course is null when the id is unknown, so show a friendly message
    if (course == null) {
      notFound = true;
      message = 'Course not found';
    } else {
      appBarTitle = course.code;
      titleText = course.title;
      idText = 'Course ID: ${course.id}';
    }

    return Scaffold(
      appBar: AppBar(title: Text(appBarTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // only has text when the course is missing
            Text(message, style: const TextStyle(fontSize: 20)),
            Text(titleText, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 8),
            Text(idText),
            const SizedBox(height: 16),

            // enroll button only when the course exists
            if (course != null)
              FilledButton(
                onPressed: () => enroll(context, course),
                child: const Text('Enroll'),
              ),

            // button only shows when course is missing
            // go because there may be nothing to go back to
            if (notFound)
              FilledButton(
                onPressed: () => context.go('/'),
                child: const Text('Back to courses'),
              ),
          ],
        ),
      ),
    );
  }
}
