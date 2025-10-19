import 'package:flutter/material.dart';
import 'package:my_portfolio/presentation/widgets/common/project_card.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 60.0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              const Text(
                'My Projects ',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),
              Flex(
                direction: isMobile ? Axis.vertical : Axis.horizontal,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: isMobile
                    ? CrossAxisAlignment.center
                    : CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ProjectCard(
                      title: 'Personal Expense Tracker',
                      description: 'Personal expense tracker app',
                      features: ['Auth', 'Charts', 'CRUD'],
                      technologies: ['Flutter', 'Dart', 'Firebase'],
                      image: 'assets/images/personal_expense_tracker.jpg',
                      githubUrl: 'https://github.com/aryanshandilya19',
                    ),
                  ),
                  SizedBox(width: isMobile ? 0 : 24, height: isMobile ? 24 : 0),
                  Expanded(
                    child: ProjectCard(
                      title: 'Meals App',
                      description: 'Browse and filter meals',
                      features: ['Categories', 'Favorites'],
                      technologies: ['Flutter', 'Dart'],
                      image: 'assets/images/meals_app.jpg',
                      githubUrl: 'https://github.com/aryanshandilya19/meals',
                    ),
                  ),
                  // SizedBox(width: isMobile ? 0 : 24, height: isMobile ? 24 : 0),
                  // Expanded(
                  //   child: ProjectCard(
                  //     title: 'Dice Roller',
                  //     description: 'A simple and clean Flutter dice roller',
                  //     features: ['Roll dice', 'Random faces'],
                  //     technologies: ['Flutter', 'Dart'],
                  //     image: 'assets/images/dice_roller.jpg',
                  //     githubUrl:
                  //         'https://github.com/aryanshandilya19/dice_roller',
                  //   ),
                  // ),
                  SizedBox(width: isMobile ? 0 : 24, height: isMobile ? 24 : 0),
                  Expanded(
                    child: ProjectCard(
                      title: 'Expense Splitter',
                      description: 'A Flutter app to split group expenses',
                      features: [
                        'Manage groups',
                        'Split bills',
                        'View balances',
                      ],
                      technologies: ['Flutter', 'Dart'],
                      image: 'assets/images/expense_splitter.jpg',
                      githubUrl:
                          'https://github.com/aryanshandilya19/expense_splitter',
                    ),
                  ),
                  SizedBox(width: isMobile ? 0 : 24, height: isMobile ? 24 : 0),
                  Expanded(
                    child: ProjectCard(
                      title: 'Shopping List',
                      description:
                          'A streamlined app to create and manage shopping lists',
                      features: [
                        'Create lists',
                        'Add items',
                        'Check off items',
                      ],
                      technologies: ['Flutter', 'Dart', 'Firebase'],
                      image: 'assets/images/shopping_list.jpg',
                      githubUrl:
                          'https://github.com/aryanshandilya19/shopping_list',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
