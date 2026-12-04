/// Data model representing a single freelance video editing project
class VideoProject {
  final String id;
  String title;
  String clientName;
  String format; // e.g., TikTok / Reels, YouTube Long-form, Commercial / Ads
  double rate;
  DateTime deadline;
  String notes;
  String status; // 'In progress', 'For revision', 'Completed'
  int revisions;
  bool isPaid;

  VideoProject({
    required this.id,
    required this.title,
    required this.clientName,
    required this.format,
    required this.rate,
    required this.deadline,
    this.notes = '',
    this.status = 'In progress',
    this.revisions = 0,
    this.isPaid = false,
  });
}
