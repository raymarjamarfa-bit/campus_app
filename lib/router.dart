import 'package:go_router/go_router.dart';

import 'pages/signup_page.dart';
import 'pages/home_tabs.dart';
import 'pages/course_detail_page.dart';

final appRouter = GoRouter(
  initialLocation: '/signup',
  routes: [
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignUpPage(),
    ),
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeTabs(),
      routes: [
        GoRoute(
          path: 'courses/:id',
          builder: (context, state) => CourseDetailPage(
            courseId: state.pathParameters['id']!,
          ),
        ),
      ],
    ),
  ],
);
