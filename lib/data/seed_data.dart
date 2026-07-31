import 'package:up2245302/models/area_of_interest.dart';
import 'package:up2245302/models/project_idea.dart';
import 'package:up2245302/models/staff_profile.dart';

// Sample profiles.
abstract final class SeedData {
  static const profiles = <StaffProfile>[
    StaffProfile(
      id: 'staff-1',
      name: 'Dr Maya Patel',
      email: 'maya.patel@example.edu',
      department: 'Software Engineering',
      officeLocation: 'Technology Building, 2.14',
      bio:
          'Maya supervises applied software engineering projects with an emphasis on maintainability, developer experience, and responsible use of AI.',
      supervisionCapacity: 6,
      currentSupervisees: 4,
      areas: [
        AreaOfInterest(
          id: 'area-1',
          name: 'Software Maintenance',
          description:
              'Techniques for understanding, improving, and evolving existing software systems.',
        ),
        AreaOfInterest(
          id: 'area-2',
          name: 'AI-Assisted Development',
          description:
              'Evaluation and design of tools that support developers with artificial intelligence.',
        ),
      ],
      projectIdeas: [
        ProjectIdea(
          id: 'idea-1',
          title: 'Technical Debt Dashboard',
          summary:
              'Build a dashboard that combines code-quality indicators and repository history to explain where technical debt is increasing.',
          difficulty: 'Intermediate',
          technologies: ['Flutter', 'REST API', 'GitHub'],
        ),
        ProjectIdea(
          id: 'idea-2',
          title: 'AI Code Review Study',
          summary:
              'Create and evaluate a prototype that compares human and AI-generated code review comments.',
          difficulty: 'Advanced',
          technologies: ['Flutter', 'Python', 'LLM API'],
        ),
      ],
    ),
    StaffProfile(
      id: 'staff-2',
      name: 'Prof Daniel Green',
      email: 'daniel.green@example.edu',
      department: 'Data Science',
      officeLocation: 'Technology Building, 3.08',
      bio:
          'Daniel works on visual analytics, data quality, and practical machine-learning systems for public-interest applications.',
      supervisionCapacity: 5,
      currentSupervisees: 4,
      areas: [
        AreaOfInterest(
          id: 'area-3',
          name: 'Data Analysis',
          description:
              'Exploratory analysis, visualisation, and decision support using real-world datasets.',
        ),
        AreaOfInterest(
          id: 'area-4',
          name: 'Machine Learning',
          description:
              'Design and evaluation of predictive models and intelligent applications.',
        ),
      ],
      projectIdeas: [
        ProjectIdea(
          id: 'idea-3',
          title: 'Campus Energy Explorer',
          summary:
              'Visualise building energy data and identify unusual consumption patterns.',
          difficulty: 'Intermediate',
          technologies: ['Flutter', 'Charts', 'CSV'],
        ),
        ProjectIdea(
          id: 'idea-4',
          title: 'Dataset Quality Assistant',
          summary:
              'Develop a tool that profiles uploaded datasets and explains missing, duplicated, or inconsistent data.',
          difficulty: 'Advanced',
          technologies: ['Flutter', 'Python', 'FastAPI'],
        ),
      ],
    ),
    StaffProfile(
      id: 'staff-3',
      name: 'Dr Sofia Ahmed',
      email: 'sofia.ahmed@example.edu',
      department: 'Human-Centred Computing',
      officeLocation: 'Innovation Centre, 1.22',
      bio:
          'Sofia is interested in accessible interfaces, user research, and technology that supports student wellbeing and inclusion.',
      supervisionCapacity: 7,
      currentSupervisees: 3,
      areas: [
        AreaOfInterest(
          id: 'area-5',
          name: 'Human-Computer Interaction',
          description:
              'User-centred design, usability evaluation, and interaction design.',
        ),
        AreaOfInterest(
          id: 'area-6',
          name: 'Accessibility',
          description:
              'Inclusive design and assistive digital experiences for diverse users.',
        ),
      ],
      projectIdeas: [
        ProjectIdea(
          id: 'idea-5',
          title: 'Accessible Campus Navigator',
          summary:
              'Prototype a route-planning app that considers lifts, ramps, quiet spaces, and temporary accessibility barriers.',
          difficulty: 'Intermediate',
          technologies: ['Flutter', 'Maps', 'Firebase'],
        ),
      ],
    ),
    StaffProfile(
      id: 'staff-4',
      name: 'Dr Liam Chen',
      email: 'liam.chen@example.edu',
      department: 'Algorithms and Cyber Security',
      officeLocation: 'Technology Building, 4.03',
      bio:
          'Liam supervises projects involving graph algorithms, secure systems, and explainable network analysis.',
      supervisionCapacity: 4,
      currentSupervisees: 2,
      areas: [
        AreaOfInterest(
          id: 'area-7',
          name: 'Graph Theory',
          description:
              'Graph algorithms, network modelling, path finding, and optimisation.',
        ),
        AreaOfInterest(
          id: 'area-8',
          name: 'Cyber Security',
          description:
              'Secure application design, threat modelling, and usable security.',
        ),
      ],
      projectIdeas: [
        ProjectIdea(
          id: 'idea-6',
          title: 'Visual Network Risk Mapper',
          summary:
              'Model a small organisation as a graph and visualise how security risks can propagate between systems.',
          difficulty: 'Advanced',
          technologies: ['Flutter', 'Graph Algorithms', 'JSON'],
        ),
        ProjectIdea(
          id: 'idea-7',
          title: 'Password Habit Coach',
          summary:
              'Design a privacy-conscious educational app that helps users recognise weak password habits.',
          difficulty: 'Beginner',
          technologies: ['Flutter', 'Local Storage'],
          isAvailable: false,
        ),
      ],
    ),
  ];
}
