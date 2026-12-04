import 'package:flutter/material.dart';
import '../models/video_project.dart';
import 'home_screen.dart';
import 'projects_screen.dart';
import 'add_project_screen.dart';
import 'earnings_screen.dart';
import 'project_details_screen.dart';

/// Controls bottom navigation and centralized in-memory state management
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  // Centralized list storing all video editing projects
  final List<VideoProject> _projects = [];

  void _addProject(VideoProject project) {
    setState(() {
      _projects.add(project);
      _selectedIndex = 1; // Switch to Projects tab after saving
    });
    _showSnackBar('Project "${project.title}" added successfully!');
  }

  void _updateProject(VideoProject updatedProject) {
    setState(() {
      final index = _projects.indexWhere((p) => p.id == updatedProject.id);
      if (index != -1) {
        _projects[index] = updatedProject;
      }
    });
  }

  void _deleteProject(String id) {
    setState(() {
      _projects.removeWhere((p) => p.id == id);
    });
    _showSnackBar('Project deleted.');
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF252D42),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _openProjectDetails(VideoProject project) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProjectDetailsScreen(
          project: project,
          onUpdate: (updated) {
            _updateProject(updated);
            _showSnackBar('Project updated.');
          },
          onDelete: () {
            _deleteProject(project.id);
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      HomeScreen(
        projects: _projects,
        onSeeAllProjects: () => setState(() => _selectedIndex = 1),
        onOpenDetails: _openProjectDetails,
      ),
      ProjectsScreen(
        projects: _projects,
        onNavigateToAdd: () => setState(() => _selectedIndex = 2),
        onOpenDetails: _openProjectDetails,
      ),
      AddProjectScreen(
        onSaveProject: _addProject,
      ),
      EarningsScreen(
        projects: _projects,
        onTogglePaid: (project) {
          project.isPaid = !project.isPaid;
          _updateProject(project);
          _showSnackBar(
            project.isPaid
                ? 'Marked "${project.title}" as Paid'
                : 'Marked "${project.title}" as To Collect',
          );
        },
      ),
    ];

    return Scaffold(
      body: SafeArea(child: screens[_selectedIndex]),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: const Color(0xFF0E111A),
          indicatorColor: const Color(0xFF262E47),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              );
            }
            return const TextStyle(
              fontSize: 12,
              color: Color(0xFF8E96AA),
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const IconThemeData(color: Colors.white, size: 22);
            }
            return const IconThemeData(color: Color(0xFF8E96AA), size: 22);
          }),
        ),
        child: NavigationBar(
          height: 68,
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() => _selectedIndex = index);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.video_library_outlined),
              selectedIcon: Icon(Icons.video_library),
              label: 'Projects',
            ),
            NavigationDestination(
              icon: Icon(Icons.add_circle_outline),
              selectedIcon: Icon(Icons.add_circle),
              label: 'Add project',
            ),
            NavigationDestination(
              icon: Icon(Icons.payments_outlined),
              selectedIcon: Icon(Icons.payments),
              label: 'Earnings',
            ),
          ],
        ),
      ),
    );
  }
}
