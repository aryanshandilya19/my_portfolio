import 'package:flutter/material.dart';
import 'package:my_portfolio/presentation/widgets/sections/about_section.dart';
import 'package:my_portfolio/presentation/widgets/sections/contact_section.dart';
import 'package:my_portfolio/presentation/widgets/sections/hero_section.dart';
import 'package:my_portfolio/presentation/widgets/sections/projects_section.dart';

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final homeKey = GlobalKey();
  final aboutKey = GlobalKey();
  final projectsKey = GlobalKey();
  final contactKey = GlobalKey();

  Future<void> _scrollToSection(GlobalKey key) async {
    final context = key.currentContext;
    if (context != null) {
      await Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xff1f1f1f),
        elevation: 4.0,
        title: const Text(
          'Aryan Shandilya',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: isMobile
            ? null
            : [
                _navButton('Home', () => _scrollToSection(homeKey)),
                _navButton('About', () => _scrollToSection(aboutKey)),
                _navButton('Projects', () => _scrollToSection(projectsKey)),
                _navButton('Contact', () => _scrollToSection(contactKey)),
                const SizedBox(width: 20),
              ],
      ),
      drawer: isMobile
          ? Drawer(
              backgroundColor: const Color(0xff1f1f1f),
              child: ListView(
                children: [
                  _drawerItem('Home', () => _scrollToSection(homeKey)),
                  _drawerItem('About', () => _scrollToSection(aboutKey)),
                  _drawerItem('Projects', () => _scrollToSection(projectsKey)),
                  _drawerItem('Contact', () => _scrollToSection(contactKey)),
                ],
              ),
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              key: homeKey,
              padding: const EdgeInsets.only(top: 20),
              child: const HeroSection(),
            ),
            Padding(
              key: aboutKey,
              padding: const EdgeInsets.only(top: 20),
              child: const AboutMeSection(),
            ),
            Padding(
              key: projectsKey,
              padding: const EdgeInsets.only(top: 20),
              child: const ProjectsSection(),
            ),
            Padding(
              key: contactKey,
              padding: const EdgeInsets.only(top: 20),
              child: const ContactSection(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _navButton(String text, VoidCallback onPressed) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: TextButton(
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }

  Widget _drawerItem(String text, VoidCallback onPressed) {
    return ListTile(
      title: Text(text, style: const TextStyle(fontSize: 18)),
      onTap: () {
        onPressed();
        Navigator.pop(context);
      },
    );
  }
}
