import 'package:flutter/material.dart';
import '../models/video_project.dart';
import '../utils/formatters.dart';
import '../widgets/edit_ledger_header.dart';

/// Filterable list of video editing projects by production status
class ProjectsScreen extends StatefulWidget {
  final List<VideoProject> projects;
  final VoidCallback onNavigateToAdd;
  final Function(VideoProject) onOpenDetails;

  const ProjectsScreen({
    super.key,
    required this.projects,
    required this.onNavigateToAdd,
    required this.onOpenDetails,
  });

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  String _selectedFilter = 'All';
  final List<String> _filters = [
    'All',
    'In progress',
    'For revision',
    'Completed'
  ];

  @override
  Widget build(BuildContext context) {
    final filteredProjects = _selectedFilter == 'All'
        ? widget.projects
        : widget.projects.where((p) => p.status == _selectedFilter).toList();

    return Column(
      children: [
        const EditLedgerHeader(title: 'Projects'),
        // Status Filter Chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 😎,
          child: Row(
            children: _filters.map((filter) {
              final bool isSelected = _selectedFilter == filter;
              return Padding(
                padding: const EdgeInsets.only(right: 😎,
                child: ChoiceChip(
                  label: Text(filter),
                  selected: isSelected,
                  onSelected: (_) => setState(() => _selectedFilter = filter),
                  selectedColor: const Color(0xFF394159),
                  backgroundColor: const Color(0xFF161B29),
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xFF9AA3B8),
                    fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                  side: BorderSide(
                    color: isSelected
                        ? const Color(0xFF566287)
                        : const Color(0xFF252D42),
                  ),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  showCheckmark: false,
                ),
              );
            }).toList(),
          ),
        ),

        // Project Cards List or Empty State
        Expanded(
          child: filteredProjects.isEmpty
              ? Container(
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFF161B29),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFF232A3E)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.video_library_outlined,
                          color: Color(0xFF7B88FF), size: 36),
                      const SizedBox(height: 14),
                      const Text(
                        'No projects here yet',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Add your next video edit and keep the details close.',
                        textAlign: TextAlign.center,
                        style:
                            TextStyle(fontSize: 13, color: Color(0xFF8E96AA)),
                      ),
                      const SizedBox(height: 18),
                      OutlinedButton(
                        onPressed: widget.onNavigateToAdd,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF7B88FF),
                          side: const BorderSide(color: Color(0xFF3A4466)),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Text('Add project'),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                  itemCount: filteredProjects.length,
                  itemBuilder: (context, index) {
                    final project = filteredProjects[index];
                    return GestureDetector(
                      onTap: () => widget.onOpenDetails(project),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF161B29),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFF252D42)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    project.title,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                _buildStatusBadge(project.status),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${project.clientName}  •  ${project.format}',
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF9AA3B8),
                              ),
                            ),
                            const Divider(
                                height: 22, color: Color(0xFF232A3E)),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.calendar_today_outlined,
                                        size: 14, color: Color(0xFF8E96AA)),
                                    const SizedBox(width: 6),
                                    Text(
                                      AppFormatters.formatDate(
                                          project.deadline),
                                      style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF8E96AA)),
                                    ),
                                    const SizedBox(width: 14),
                                    const Icon(Icons.refresh,
                                        size: 14, color: Color(0xFFF5B041)),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Rev: ${project.revisions}',
                                      style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFFF5B041)),
                                    ),
                                  ],
                                ),
                                Text(
                                  AppFormatters.formatPeso(project.rate),
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildStatusBadge(String status) {
    Color bgColor;
    Color textColor;
    switch (status) {
      case 'For revision':
        bgColor = const Color(0xFF3B2E1E);
        textColor = const Color(0xFFF5B041);
        break;
      case 'Completed':
        bgColor = const Color(0xFF1A362D);
        textColor = const Color(0xFF4ADE80);
        break;
      default:
        bgColor = const Color(0xFF232B47);
        textColor = const Color(0xFF7B88FF);
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(😎,
      ),
      child: Text(
        status,
        style: TextStyle(
            fontSize: 11, fontWeight: FontWeight.w600, color: textColor),
      ),
    );
  }
}
