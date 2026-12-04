import 'package:flutter/material.dart';
import '../models/video_project.dart';
import '../utils/formatters.dart';
import '../widgets/edit_ledger_header.dart';

/// Form screen for creating a new video project with validation and error handling
class AddProjectScreen extends StatefulWidget {
  final Function(VideoProject) onSaveProject;

  const AddProjectScreen({super.key, required this.onSaveProject});

  @override
  State<AddProjectScreen> createState() => _AddProjectScreenState();
}

class _AddProjectScreenState extends State<AddProjectScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _clientController = TextEditingController();
  final _rateController = TextEditingController();
  final _notesController = TextEditingController();

  String _selectedFormat = 'TikTok / Reels';
  DateTime _selectedDeadline = DateTime.now().add(const Duration(days: 7));

  final List<String> _formats = [
    'TikTok / Reels',
    'YouTube Long-form',
    'Commercial / Ads',
    'Podcast / Talking Head',
    'Event Highlight',
  ];

  Future<void> _pickDeadline() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDeadline,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF7B88FF),
              surface: Color(0xFF171C2B),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() => _selectedDeadline = picked);
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final newProject = VideoProject(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text.trim(),
        clientName: _clientController.text.trim(),
        format: _selectedFormat,
        rate: double.parse(_rateController.text.trim()),
        deadline: _selectedDeadline,
        notes: _notesController.text.trim(),
      );
      widget.onSaveProject(newProject);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _clientController.dispose();
    _rateController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const EditLedgerHeader(title: 'New project'),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Start a new edit',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'A few details keep your studio organized.',
                    style: TextStyle(fontSize: 13, color: Color(0xFF8E96AA)),
                  ),
                  const SizedBox(height: 18),

                  // Video Title
                  TextFormField(
                    controller: _titleController,
                    style: const TextStyle(color: Colors.white),
                    decoration: _inputDecoration(
                      hint: 'Video title',
                      icon: Icons.movie_creation_outlined,
                    ),
                    validator: (value) => (value == null || value.trim().isEmpty)
                        ? 'Please enter a video title'
                        : null,
                  ),
                  const SizedBox(height: 12),

                  // Client Name
                  TextFormField(
                    controller: _clientController,
                    style: const TextStyle(color: Colors.white),
                    decoration: _inputDecoration(
                      hint: 'Client name',
                      icon: Icons.person_outline,
                    ),
                    validator: (value) => (value == null || value.trim().isEmpty)
                        ? 'Please enter a client name'
                        : null,
                  ),
                  const SizedBox(height: 12),

                  // Video Format Dropdown
                  DropdownButtonFormField<String>(
                    value: _selectedFormat,
                    dropdownColor: const Color(0xFF1D243B),
                    style: const TextStyle(color: Colors.white, fontSize: 15),
                    decoration: _inputDecoration(
                      label: 'Video format',
                      icon: Icons.aspect_ratio_outlined,
                    ),
                    items: _formats
                        .map((fmt) => DropdownMenuItem(
                              value: fmt,
                              child: Text(fmt),
                            ))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) setState(() => _selectedFormat = val);
                    },
                  ),
                  const SizedBox(height: 12),

                  // Project Rate
                  TextFormField(
                    controller: _rateController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    style: const TextStyle(color: Colors.white),
                    decoration: _inputDecoration(hint: 'Project rate'),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter the project rate';
                      }
                      final parsed = double.tryParse(value.trim());
                      if (parsed == null || parsed <= 0) {
                        return 'Enter a valid amount greater than 0';
                      }
                      return null;
                    },
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 12, top: 6, bottom: 12),
                    child: Text(
                      'Enter the agreed amount in Philippine pesos.',
                      style: TextStyle(fontSize: 12, color: Color(0xFF8E96AA)),
                    ),
                  ),

                  // Deadline DatePicker
                  InkWell(
                    onTap: _pickDeadline,
                    borderRadius: BorderRadius.circular(14),
                    child: InputDecorator(
                      decoration: _inputDecoration(
                        label: 'Deadline',
                        icon: Icons.calendar_today_outlined,
                        suffixIcon: Icons.event,
                      ),
                      child: Text(
                        AppFormatters.formatDate(_selectedDeadline),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Notes Field
                  TextFormField(
                    controller: _notesController,
                    maxLines: 3,
                    maxLength: 4000,
                    style: const TextStyle(color: Colors.white),
                    decoration: _inputDecoration(hint: 'Notes').copyWith(
                      counterStyle: const TextStyle(
                          color: Color(0xFF8E96AA), fontSize: 11),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Submit CTA Button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: _submitForm,
                      icon: const Icon(Icons.check, color: Color(0xFF141824)),
                      label: const Text(
                        'Add project',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF141824),
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF8C9EFF),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(26),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Center(
                    child: Text(
                      'Your project details are private to your account.',
                      style: TextStyle(fontSize: 11, color: Color(0xFF8E96AA)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration({
    String? hint,
    String? label,
    IconData? icon,
    IconData? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      labelText: label,
      hintStyle: const TextStyle(color: Color(0xFF8E96AA)),
      labelStyle: const TextStyle(color: Color(0xFF9AA3B8)),
      prefixIcon:
          icon != null ? Icon(icon, color: const Color(0xFF9AA3B8)) : null,
      suffixIcon: suffixIcon != null
          ? Icon(suffixIcon, color: const Color(0xFF9AA3B8))
          : null,
      filled: true,
      fillColor: const Color(0xFF1A2033),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFF7B88FF), width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFFF6B6B), width: 1.2),
      ),
    );
  }
}
