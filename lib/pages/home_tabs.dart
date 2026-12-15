import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/course.dart';
import '../app_state.dart';

class HomeTabs extends StatefulWidget {
  const HomeTabs({super.key});

  @override
  State<HomeTabs> createState() => _HomeTabsState();
}

class _HomeTabsState extends State<HomeTabs> {
  int selectedIndex = 0;
  String searchText = '';

  @override
  Widget build(BuildContext context) {
    final pages = [
      coursesPage(),
      searchPage(),
      profilePage(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text(
          'Campus Connect',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF19376D),
        foregroundColor: Colors.white,
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Courses',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget coursesPage() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Text(
          'Welcome, ${signedUpName.isEmpty ? 'Student' : signedUpName}!',
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF19376D),
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Your subjects for Academic Year 2026–2027',
          style: TextStyle(color: Colors.blueGrey),
        ),
        const SizedBox(height: 22),
        const Text(
          'My Courses',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        ...sampleCourses.map((course) {
          return Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFE5ECF8),
                child: Icon(
                  Icons.book,
                  color: Color(0xFF19376D),
                ),
              ),
              title: Text(
                course.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                course.id,
                style: const TextStyle(color: Colors.blueGrey),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                context.push('/courses/${course.id}');
              },
            ),
          );
        }),
      ],
    );
  }

  Widget searchPage() {
    final results = sampleCourses.where((course) {
      return course.title.toLowerCase().contains(
                searchText.toLowerCase(),
              ) ||
          course.id.toLowerCase().contains(
                searchText.toLowerCase(),
              );
    }).toList();

    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Search Courses',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            decoration: const InputDecoration(
              hintText: 'Search for a subject...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
              filled: true,
              fillColor: Colors.white,
            ),
            onChanged: (value) {
              setState(() {
                searchText = value;
              });
            },
          ),
          const SizedBox(height: 12),
          Expanded(
            child: results.isEmpty
                ? const Center(child: Text('No courses found.'))
                : ListView.builder(
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final course = results[index];

                      return Card(
                        color: Colors.white,
                        child: ListTile(
                          title: Text(course.title),
                          subtitle: Text(course.id),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () {
                            context.push('/courses/${course.id}');
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget profilePage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 20),
        const CircleAvatar(
          radius: 42,
          backgroundColor: Color(0xFFE5ECF8),
          child: Icon(
            Icons.person,
            size: 48,
            color: Color(0xFF19376D),
          ),
        ),
        const SizedBox(height: 15),
        Center(
          child: Text(
            signedUpName.isEmpty ? 'Student' : signedUpName,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const Center(
          child: Text(
            'Information Technology Student',
            style: TextStyle(color: Colors.blueGrey),
          ),
        ),
        const SizedBox(height: 30),
        const ListTile(
          leading: Icon(Icons.school, color: Color(0xFF19376D)),
          title: Text('Program'),
          subtitle: Text('Information Technology'),
        ),
        const ListTile(
          leading: Icon(Icons.calendar_today, color: Color(0xFF19376D)),
          title: Text('Academic Year'),
          subtitle: Text('2026–2027'),
        ),
        ListTile(
          leading: const Icon(
            Icons.menu_book,
            color: Color(0xFF19376D),
          ),
          title: const Text('Total Subjects'),
          subtitle: Text('${sampleCourses.length} Subjects'),
        ),
        const SizedBox(height: 20),
        OutlinedButton.icon(
          onPressed: () {
            showDialog(
              context: context,
              builder: (dialogContext) {
                return AlertDialog(
                  title: const Text('Sign Out'),
                  content: const Text(
                    'Are you sure you want to sign out?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(dialogContext);
                      },
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(dialogContext);
                        context.go('/signup');
                      },
                      child: const Text('Sign Out'),
                    ),
                  ],
                );
              },
            );
          },
          icon: const Icon(Icons.logout),
          label: const Text('Sign Out'),
        ),
      ],
    );
  }
}
