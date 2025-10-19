import 'package:flutter/material.dart';
import 'package:my_portfolio/core/utils/url_launcher_helper.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xff1f1f1f),
      padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 60.0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            children: [
              const Text(
                "Let's Connect! 🤝",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Text(
                "I'm currently looking for new opportunities and challenges. If you have a project in mind or just want to chat, feel free to reach out!",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.grey[300]),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _contactButton(
                    Icons.email,
                    'aryanshandilya1975@gmail.com',
                    'mailto:aryanshandilya1975@gmail.com',
                  ),
                  const SizedBox(width: 20),
                  _contactButton(
                    Icons.link,
                    'LinkedIn',
                    'https://www.linkedin.com/in/aryan-shandilya-8b2b042b1/',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _contactButton(IconData icon, String text, String url) {
    return ElevatedButton.icon(
      icon: Icon(icon),
      label: Text(text),
      onPressed: () => launchUrlHelper(url),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      ),
    );
  }
}
