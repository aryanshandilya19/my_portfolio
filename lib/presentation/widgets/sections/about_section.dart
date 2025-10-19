import 'package:flutter/material.dart';
import 'package:my_portfolio/presentation/widgets/common/skill_chip.dart';

class AboutMeSection extends StatelessWidget {
  const AboutMeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xff1f1f1f),
      padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 60.0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'About Me ',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              Text(
                "I am a skilled mobile application developer specializing in Flutter and Dart. With a strong foundation in creating intuitive and high-performance applications, I enjoy turning complex problems into elegant user experiences. My internship at Codec Technologies gave me hands-on experience in the complete development lifecycle, from concept to deployment.\n\nI'm also deeply interested in the fundamentals of computing, from database design and network protocols to microprocessor architecture. This broad interest in technology helps me write better, more efficient code.",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[300],
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Key Skills:',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              const Wrap(
                spacing: 12.0,
                runSpacing: 12.0,
                children: [
                  SkillChip(label: 'Flutter'),
                  SkillChip(label: 'Dart'),
                  SkillChip(label: 'Firebase'),
                  SkillChip(label: 'REST APIs'),
                  SkillChip(label: 'SQL'),
                  SkillChip(label: 'Git & GitHub'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
