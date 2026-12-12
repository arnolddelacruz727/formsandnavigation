import 'package:go_router/go_router.dart';

import 'course_detail_page.dart';
import 'home_tabs.dart';
import 'signup_page.dart';

// router table, every screen has a path
final router = GoRouter(
  initialLocation: '/signup', // starts on the sign up page
  routes: [
    GoRoute(path: '/signup', builder: (_, _) => const SignUpPage()),
    GoRoute(
      path: '/',
      builder: (_, _) => const HomeTabs(),
      routes: [
        GoRoute(
          path: 'courses/:id',
          builder: (context, state) =>
              CourseDetailPage(id: state.pathParameters['id']!),
        ),
      ],
    ),
  ],
);
