import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:irontrack/theme/app_theme.dart';
import 'package:intl/intl.dart'; // For date formatting

// Placeholder: In a real app, this would come from a workout_provider
class WorkoutSummary {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  WorkoutSummary({required this.title, required this.description, required this.icon, required this.color});
}

// Placeholder: In a real app, this would come from a class_booking_provider
class UpcomingClass {
  final String name;
  final String trainer;
  final DateTime time;

  UpcomingClass({required this.name, required this.trainer, required this.time});
}

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    // Dummy data for demonstration
    final List<WorkoutSummary> dailySummary = [
      WorkoutSummary(
        title: 'Total Workouts',
        description: '3 this week',
        icon: Icons.fitness_center,
        color: Colors.blueAccent,
      ),
      WorkoutSummary(
        title: 'Calories Burned',
        description: '1500 kcal',
        icon: Icons.local_fire_department,
        color: Colors.orangeAccent,
      ),
      WorkoutSummary(
        title: 'Personal Bests',
        description: '2 new PBs!',
        icon: Icons.star,
        color: Colors.greenAccent,
      ),
    ];

    final List<UpcomingClass> upcomingClasses = [
      UpcomingClass(name: 'HIIT Express', trainer: 'Coach Emily', time: DateTime.now().add(const Duration(hours: 2))),
      UpcomingClass(name: 'Strength & Core', trainer: 'Trainer Mike', time: DateTime.now().add(const Duration(days: 1, hours: 10))),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('IronTrack Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {
              // Handle notifications
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // Handle settings
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome back, Iron!', style: textTheme.headlineMedium),
            const SizedBox(height: 24),

            // Daily Summary Section
            Text('Your Progress Snapshot', style: textTheme.headlineSmall?.copyWith(color: AppTheme.primaryRed)),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.2,
              ),
              itemCount: dailySummary.length,
              itemBuilder: (context, index) {
                final summary = dailySummary[index];
                return Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(summary.icon, size: 36, color: summary.color),
                        const SizedBox(height: 8),
                        Text(summary.title, style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                        Text(summary.description, style: textTheme.bodySmall?.copyWith(color: Colors.white70)),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 32),

            // Quick Actions
            Text('Quick Actions', style: textTheme.headlineSmall?.copyWith(color: AppTheme.primaryRed)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildQuickActionButton(
                  context,
                  icon: Icons.add_circle_outline,
                  label: 'Log Workout',
                  onTap: () => context.go('/workouts/create'),
                ),
                _buildQuickActionButton(
                  context,
                  icon: Icons.calendar_month,
                  label: 'Book Class',
                  onTap: () => context.go('/classes'),
                ),
                _buildQuickActionButton(
                  context,
                  icon: Icons.chat_bubble_outline,
                  label: 'Chat',
                  onTap: () => context.go('/messages'),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Upcoming Classes Section
            Text('Your Schedule', style: textTheme.headlineSmall?.copyWith(color: AppTheme.primaryRed)),
            const SizedBox(height: 16),
            upcomingClasses.isEmpty
                ? Center(
                    child: Text(
                      'No upcoming classes.',
                      style: textTheme.bodyLarge?.copyWith(color: Colors.white70),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: upcomingClasses.length,
                    itemBuilder: (context, index) {
                      final gymClass = upcomingClasses[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        elevation: 2,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            children: [
                              Icon(Icons.calendar_today, color: colorScheme.primary, size: 28),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      gymClass.name,
                                      style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      'with ${gymClass.trainer}',
                                      style: textTheme.bodyMedium?.copyWith(color: Colors.white70),
                                    ),
                                    Text(
                                      DateFormat('EEE, MMM d, hh:mm a').format(gymClass.time),
                                      style: textTheme.bodySmall?.copyWith(color: Colors.white54),
                                    ),
                                  ],
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  // Navigate to class detail
                                  context.go('/classes/class${index + 1}');
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppTheme.primaryRed.withOpacity(0.2),
                                  foregroundColor: AppTheme.primaryRed,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                ),
                                child: const Text('View'),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
            const SizedBox(height: 32),
            Center(
              child: TextButton(
                onPressed: () {
                  // Navigate to full progress charts
                  context.go('/progress');
                },
                child: Text('View All Progress', style: textTheme.labelLarge?.copyWith(color: AppTheme.primaryRed)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionButton(BuildContext context, {required IconData icon, required String label, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).cardTheme.color,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Icon(icon, size: 36, color: Theme.of(context).colorScheme.primary),
          ),
          const SizedBox(height: 8),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}