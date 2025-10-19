// lib/presentation/widgets/common/project_card.dart
import 'package:flutter/material.dart';
import 'package:my_portfolio/core/utils/url_launcher_helper.dart';
import 'package:my_portfolio/presentation/widgets/common/skill_chip.dart';

class ProjectCard extends StatelessWidget {
  final String title;
  final String description;
  final List<String> features;
  final List<String> technologies;
  final String githubUrl;
  final String? image;

  const ProjectCard({
    super.key,
    required this.title,
    required this.description,
    List<String>? features,
    List<String>? technologies,
    required this.githubUrl,
    this.image,
  }) : features = features ?? const [],
       technologies = technologies ?? const [];

  void _showAssetImageDialog(BuildContext context, String assetPath) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(16),
        child: GestureDetector(
          onTap: () => Navigator.of(ctx).pop(),
          child: InteractiveViewer(
            panEnabled: true,
            minScale: 0.5,
            maxScale: 4.0,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                assetPath,
                fit: BoxFit.contain,
                errorBuilder: (c, e, st) {
                  debugPrint('Image.asset error for "$assetPath": $e');
                  return const SizedBox(
                    width: 300,
                    height: 300,
                    child: Center(
                      child: Text(
                        'Unable to load image',
                        style: TextStyle(color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xff2a2a2a),
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: (image != null && image!.isNotEmpty)
                  ? InkWell(
                      onTap: () => _showAssetImageDialog(context, image!),
                      child: Image.asset(
                        image!,
                        fit: BoxFit.contain,
                        width: double.infinity,
                      ),
                    )
                  : Container(
                      color: Colors.grey[800],
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        vertical: 40,
                        horizontal: 16,
                      ),
                      child: const Center(
                        child: Text(
                          'App Screenshot Here',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              description,
              style: TextStyle(color: Colors.grey[300], height: 1.5),
            ),
            const SizedBox(height: 16),
            if (features.isNotEmpty) ...[
              const Text(
                'Key Features:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              ...features.map(
                (feature) => Text(
                  '• $feature',
                  style: TextStyle(color: Colors.grey[300]),
                ),
              ),
              const SizedBox(height: 16),
            ],
            Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              children: technologies
                  .map((tech) => SkillChip(label: tech))
                  .toList(),
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.code),
                label: const Text('Source Code'),
                onPressed: () => launchUrlHelper(githubUrl),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
