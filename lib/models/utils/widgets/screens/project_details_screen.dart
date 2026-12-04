import 'package:flutter/material.dart';
import '../models/video_project.dart';
import '../utils/formatters.dart';

/// Detail view for updating project status, revision count, payment status, or deleting
class ProjectDetailsScreen extends StatefulWidget {
  final VideoProject project;
  final Function(VideoProject) onUpdate;
  final VoidCallback onDelete;

  const ProjectDetailsScreen({
    super.key,
    required this.project,
    required this.onUpdate,
    required this.onDelete,
  });

  @override
  State<ProjectDetailsScreen> createState() => _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends State<ProjectDetailsScreen> {
  late String _status;
  late int _revisions;
  late bool _isPaid;

  @override
  void initState() {
    super.initState();
    _status = widget.project.status;
    _revisions = widget.project.revisions;
    _isPaid = widget.project.isPaid;
  }

  void _saveChanges() {
    widget.project.status = _status;
    widget.project.revisions = _revisions;
    widget.project.isPaid = _isPaid;
    widget.onUpdate(widget.project);
    Navigator.pop(context);
  }

  void _confirmDelete() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A2033),
        title: const Text('Delete Project?',
            style: TextStyle(color: Colors.white)),
        content: Text(
          'Are you sure you want to delete "${widget.project.title}"? This action cannot be undone.',
          style: const TextStyle(color: Color(0xFFB4BCD0)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel',
                style: TextStyle(color: Color(0xFF8E96AA))),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              widget.onDelete();
            },
            child: const Text('Delete',
                style: TextStyle(color: Color(0xFFFF6B6B))),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Project Details',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Color(0xFFFF6B6B)),
            onPressed: _confirmDelete,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.project.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Client: ${widget.project.clientName}  •  ${widget.project.format}',
              style: const TextStyle(fontSize: 14, color: Color(0xFF9AA3B8)),
            ),
            const SizedBox(height: 4),
            Text(
              'Deadline: ${AppFormatters.formatDate(widget.project.deadline)}  •  Rate: ${AppFormatters.formatPeso(widget.project.rate)}',
              style: const TextStyle(fontSize: 14, color: Color(0xFF7B88FF)),
            ),
            const SizedBox(height: 24),

            // Status Selector
            const Text('Project Status',
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 😎,
            DropdownButtonFormField<String>(
              value: _status,
              dropdownColor: const Color(0xFF1D243B),
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFF1A2033),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
              items: ['In progress', 'For revision', 'Completed']
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (val) {
                if (val != null) setState(() => _status = val);
              },
            ),
            const SizedBox(height: 20),

            // Revision Counter Controls
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF161B29),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF252D42)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Revision Count',
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.white)),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          if (_revisions > 0) setState(() => _revisions--);
                        },
                        icon: const Icon(Icons.remove_circle_outline,
                            color: Color(0xFF8E96AA)),
                      ),
                      Text(
                        '$_revisions',
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFF5B041)),
                      ),
                      IconButton(
                        onPressed: () => setState(() => _revisions++),
                        icon: const Icon(Icons.add_circle_outline,
                            color: Color(0xFF7B88FF)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Payment Status Switch
            SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              tileColor: const Color(0xFF161B29),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: Color(0xFF252D42)),
              ),
              title: const Text('Payment Received',
                  style: TextStyle(color: Colors.white)),
              subtitle: Text(
                _isPaid ? 'Marked as Paid' : 'Pending collection',
                style: const TextStyle(color: Color(0xFF8E96AA), fontSize: 12),
              ),
              value: _isPaid,
              activeColor: const Color(0xFF4ADE80),
              onChanged: (val) => setState(() => _isPaid = val),
            ),

            if (widget.project.notes.isNotEmpty) ...[
              const SizedBox(height: 20),
              const Text('Client Notes',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 6),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF161B29),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  widget.project.notes,
                  style: const TextStyle(color: Color(0xFFB4BCD0)),
                ),
              ),
            ],

            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _saveChanges,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8C9EFF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26),
                  ),
                ),
                child: const Text(
                  'Save Changes',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF141824),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
