import 'package:flutter/material.dart';

void main() {
  runApp(const GPAPlannerApp());
}

class GPAPlannerApp extends StatelessWidget {
  const GPAPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GPA Planner',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF246BFD),
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<String> titles = [
    'Dashboard',
    'My Courses',
    'GPA Simulator',
    'My Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF246BFD),
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Icon(Icons.school, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 10),
            const Text(
              'GPA Planner',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF17233D),
                fontSize: 19,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none,
                color: Color(0xFF17233D)),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: selectedIndex == 0
          ? const DashboardPage()
          : PlaceholderPage(title: titles[selectedIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE7EEFF),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Courses',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights),
            label: 'Simulator',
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
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Good day, Student 👋',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Color(0xFF17233D),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Track your academic progress and plan your success.',
            style: TextStyle(fontSize: 13, color: Color(0xFF7B8497)),
          ),
          const SizedBox(height: 24),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF246BFD), Color(0xFF1746B5)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF246BFD).withValues(alpha: 0.20),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Cumulative GPA',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    Icon(Icons.school_outlined,
                        color: Colors.white.withValues(alpha: 0.8), size: 25),
                  ],
                ),
                const SizedBox(height: 12),
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '--',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        height: 1,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(bottom: 5, left: 7),
                      child: Text('/ 4.00',
                          style:
                              TextStyle(color: Colors.white70, fontSize: 16)),
                    ),
                  ],
                ),
                const SizedBox(height: 17),
                const Divider(color: Colors.white30),
                const SizedBox(height: 5),
                const Text(
                  'Add your academic record to get started.',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),
          const Text(
            'Academic Overview',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF17233D),
            ),
          ),
          const SizedBox(height: 13),

          Row(
            children: const [
              Expanded(
                child: StatCard(
                  title: 'Semester GPA',
                  value: '--',
                  icon: Icons.trending_up,
                  color: Color(0xFF16A085),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  title: 'GPA Hours',
                  value: '--',
                  icon: Icons.access_time,
                  color: Color(0xFF8B5CF6),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: const [
              Expanded(
                child: StatCard(
                  title: 'Earned Hours',
                  value: '--',
                  icon: Icons.check_circle_outline,
                  color: Color(0xFFE59A24),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  title: 'Registered Hours',
                  value: '--',
                  icon: Icons.book_outlined,
                  color: Color(0xFF246BFD),
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF17233D),
                ),
              ),
            ],
          ),
          const SizedBox(height: 13),

          ActionTile(
            icon: Icons.add_chart,
            title: 'Set up academic record',
            subtitle: 'Enter your previous GPA and credit hours',
            onTap: () {
              showDialog(
                context: context,
                builder: (_) => const SetupDialog(),
              );
            },
          ),
          const SizedBox(height: 10),
          const ActionTile(
            icon: Icons.calculate_outlined,
            title: 'GPA What-If Simulator',
            subtitle: 'Explore how improving grades changes your GPA',
          ),

          const SizedBox(height: 25),
          const Text(
            'Your Semesters',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF17233D),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 27, horizontal: 15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(17),
              border: Border.all(color: const Color(0xFFE9EDF4)),
            ),
            child: const Column(
              children: [
                Icon(Icons.calendar_month_outlined,
                    size: 34, color: Color(0xFF9AA5B5)),
                SizedBox(height: 10),
                Text(
                  'No semesters added yet',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF39445A),
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Your academic history will appear here.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Color(0xFF8993A5)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: const Color(0xFFE9EDF4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 13),
          Text(
            value,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Color(0xFF17233D),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(fontSize: 11, color: Color(0xFF8993A5)),
          ),
        ],
      ),
    );
  }
}

class ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const ActionTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: const Color(0xFFE9EDF4)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF0FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: const Color(0xFF246BFD)),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF26334D))),
                    const SizedBox(height: 4),
                    Text(subtitle,
                        style: const TextStyle(
                            fontSize: 11, color: Color(0xFF8993A5))),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Color(0xFF9AA5B5)),
            ],
          ),
        ),
      ),
    );
  }
}

class SetupDialog extends StatefulWidget {
  const SetupDialog({super.key});

  @override
  State<SetupDialog> createState() => _SetupDialogState();
}

class _SetupDialogState extends State<SetupDialog> {
  final gpaController = TextEditingController();
  final hoursController = TextEditingController();

  @override
  void dispose() {
    gpaController.dispose();
    hoursController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Academic Record'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'We will use your previous academic record as the starting point.',
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 17),
          TextField(
            controller: gpaController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Old Cumulative GPA',
              hintText: 'Example: 3.75',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 13),
          TextField(
            controller: hoursController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Previous GPA Hours',
              hintText: 'Example: 34',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            final gpa = double.tryParse(gpaController.text);
            final hours = int.tryParse(hoursController.text);
            if (gpa == null || gpa < 0 || gpa > 4 || hours == null || hours < 0) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Please enter valid values.')),
              );
              return;
            }
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Initial setup UI completed. Data engine comes next.'),
              ),
            );
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}

class PlaceholderPage extends StatelessWidget {
  final String title;

  const PlaceholderPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.construction_outlined,
              size: 48, color: Color(0xFF246BFD)),
          const SizedBox(height: 14),
          Text(title,
              style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF17233D))),
          const SizedBox(height: 7),
          const Text(
            'This section is under development.',
            style: TextStyle(color: Color(0xFF8993A5)),
          ),
        ],
      ),
    );
  }
}
