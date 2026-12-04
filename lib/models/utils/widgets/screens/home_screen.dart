import 'package:flutter/material.dart';
import '../models/video_project.dart';
import '../utils/formatters.dart';
import '../widgets/edit_ledger_header.dart';

/// Dashboard screen displaying expected earnings, active counts, and upcoming deadlines
class HomeScreen extends StatelessWidget {
  final List<VideoProject> projects;
  final VoidCallback onSeeAllProjects;
  final Function(VideoProject) onOpenDetails;

  const HomeScreen({
    super.key,
    required this.projects,
    required this.onSeeAllProjects,
    required this.onOpenDetails,
  });

  @override
  Widget build(BuildContext context) {
    final double unpaidBalance = projects
        .where((p) => !p.isPaid)
        .fold(0.0, (sum, p) => sum + p.rate);
    final int activeCount =
        projects.where((p) => p.status != 'Completed').length;
    final int revisionCount =
        projects.where((p) => p.status == 'For revision').length;

    final upcomingProjects = projects
        .where((p) => p.status != 'Completed')
        .toList()
      ..sort((a, b) => a.deadline.compareTo(b.deadline));

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const EditLedgerHeader(title: 'EditLedger'),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 😎,
            child: Text(
              "Let's make something great.",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          // Expected Earnings Card
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 😎,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1D243B), Color(0xFF161B2C)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFF28314D)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.account_balance_wallet_outlined,
                        color: Color(0xFFF5B041), size: 18),
                    SizedBox(width: 😎,
                    Text(
                      'EXPECTED EARNINGS',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.1,
                        color: Color(0xFF9AA3B8),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  AppFormatters.formatPeso(unpaidBalance),
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Unpaid project balances',
                  style: TextStyle(fontSize: 13, color: Color(0xFF8E96AA)),
                ),
              ],
            ),
          ),

          // Active & Revision Stat Cards
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            child: Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.movie_filter_outlined,
                    iconColor: const Color(0xFF7B88FF),
                    count: activeCount.toString(),
                    label: 'Active projects',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.refresh_rounded,
                    iconColor: const Color(0xFFF5B041),
                    count: revisionCount.toString(),
                    label: 'For revision',
                  ),
                ),
              ],
            ),
          ),

          // Coming Up Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 😎,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Coming up',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Your next deadlines',
                      style: TextStyle(fontSize: 13, color: Color(0xFF8E96AA)),
                    ),
                  ],
                ),
                TextButton(
                  onPressed: onSeeAllProjects,
                  child: const Text(
                    'All projects',
                    style: TextStyle(
                      color: Color(0xFF7B88FF),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Deadlines List or Empty State
          if (upcomingProjects.isEmpty)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
              decoration: BoxDecoration(
                color: const Color(0xFF161B29),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFF232A3E)),
              ),
              child: const Column(
                children: [
                  Icon(Icons.event_available_outlined,
                      color: Color(0xFF7B88FF), size: 32),
                  SizedBox(height: 12),
                  Text(
                    'No deadlines on the calendar',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Add a project to make room for your next edit.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: Color(0xFF8E96AA)),
                  ),
                ],
              ),
            )
          else
            ...upcomingProjects.take(3).map((project) => GestureDetector(
                  onTap: () => onOpenDetails(project),
                  child: Container(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF161B29),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFF252D42)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFF232B42),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.calendar_today_outlined,
                              color: Color(0xFF7B88FF), size: 18),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                project.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${project.clientName} • Due ${AppFormatters.formatDate(project.deadline)}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF8E96AA),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          AppFormatters.formatPeso(project.rate),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF7B88FF),
                          ),
                        ),
                      ],
                    ),
                  ),
                )),

          // Workflow Tip Section
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 18, 20, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'A little more room to create',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Keep your client work moving smoothly.',
                  style: TextStyle(fontSize: 13, color: Color(0xFF8E96AA)),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF161B29),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF232A3E)),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.auto_awesome, color: Color(0xFFF5B041), size: 20),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'A clear brief makes a smoother edit. Keep client notes and revision requests with each project so nothing gets lost between cuts.',
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.4,
                      color: Color(0xFFB4BCD0),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required Color iconColor,
    required String count,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF161B29),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF232A3E)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(height: 14),
          Text(
            count,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: Color(0xFF8E96AA)),
          ),
        ],
      ),
    );
  }
}
