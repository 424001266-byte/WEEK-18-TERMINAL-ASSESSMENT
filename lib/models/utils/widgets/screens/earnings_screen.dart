import 'package:flutter/material.dart';
import '../models/video_project.dart';
import '../utils/formatters.dart';
import '../widgets/edit_ledger_header.dart';

/// Tracks paid vs. unpaid client balances with interactive status toggles
class EarningsScreen extends StatelessWidget {
  final List<VideoProject> projects;
  final Function(VideoProject) onTogglePaid;

  const EarningsScreen({
    super.key,
    required this.projects,
    required this.onTogglePaid,
  });

  @override
  Widget build(BuildContext context) {
    final double toCollect = projects
        .where((p) => !p.isPaid)
        .fold(0.0, (sum, p) => sum + p.rate);
    final double paidTotal = projects
        .where((p) => p.isPaid)
        .fold(0.0, (sum, p) => sum + p.rate);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const EditLedgerHeader(title: 'Earnings'),
          // Income Summary Card
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF161B29),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFF232A3E)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Your project income',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'TO COLLECT',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.0,
                              color: Color(0xFFF5B041),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            AppFormatters.formatPeso(toCollect),
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'PAID',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.0,
                              color: Color(0xFF4ADE80),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            AppFormatters.formatPeso(paidTotal),
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.fromLTRB(20, 14, 20, 😎,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'By client',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  "Balances are based on each project's payment status.",
                  style: TextStyle(fontSize: 13, color: Color(0xFF8E96AA)),
                ),
              ],
            ),
          ),

          if (projects.isEmpty)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 😎,
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
              decoration: BoxDecoration(
                color: const Color(0xFF161B29),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFF232A3E)),
              ),
              child: const Column(
                children: [
                  Icon(Icons.receipt_long_outlined,
                      color: Color(0xFF7B88FF), size: 32),
                  SizedBox(height: 12),
                  Text(
                    'Your client balances start here',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Add a project and its earnings will show up here.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: Color(0xFF8E96AA)),
                  ),
                ],
              ),
            )
          else
            ...projects.map((project) => Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF161B29),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFF252D42)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              project.clientName,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${project.title} • ${AppFormatters.formatPeso(project.rate)}',
                              style: const TextStyle(
                                  fontSize: 13, color: Color(0xFF8E96AA)),
                            ),
                          ],
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () => onTogglePaid(project),
                        icon: Icon(
                          project.isPaid
                              ? Icons.check_circle
                              : Icons.pending_outlined,
                          size: 18,
                          color: project.isPaid
                              ? const Color(0xFF4ADE80)
                              : const Color(0xFFF5B041),
                        ),
                        label: Text(
                          project.isPaid ? 'Paid' : 'To Collect',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: project.isPaid
                                ? const Color(0xFF4ADE80)
                                : const Color(0xFFF5B041),
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
        ],
      ),
    );
  }
}
