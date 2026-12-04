import 'package:flutter/material.dart';

/// Reusable top app header displaying the clapperboard logo, screen title, and profile icon
class EditLedgerHeader extends StatelessWidget {
  final String title;

  const EditLedgerHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFF6B7BFF),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.movie_creation_outlined,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const Spacer(),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFF1F263B),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF333D5C)),
            ),
            child: const Icon(
              Icons.account_circle_outlined,
              color: Color(0xFF8C9EFF),
              size: 22,
            ),
          ),
        ],
      ),
    );
  }
}
