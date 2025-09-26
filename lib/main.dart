import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:async';
import 'dart:math';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Portfolio',
      theme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        primaryColor: Colors.blueGrey,
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blueGrey,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.blueGrey,
          selectedItemColor: Colors.lightBlueAccent,
          unselectedItemColor: Colors.grey,
          elevation: 10,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white70),
          headlineSmall: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.lightBlueAccent,
          ),
          bodyLarge: TextStyle(
            fontSize: 16,
            color: Colors.white70,
          ),
        ),
        cardTheme: const CardThemeData(
          color: Colors.blueGrey,
          margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          elevation: 5,
        ),
      ),
      home: const PortfolioHomePage(),
    );
  }
}

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  int _selectedIndex = 0;

  static const List<Widget> _sections = <Widget>[
    BioSection(),
    ProjectsSection(),
    ContactSection(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Portfolio'),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: _sections.elementAt(_selectedIndex),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            activeIcon: Icon(Icons.person, color: Colors.white),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.work),
            activeIcon: Icon(Icons.work, color: Colors.white),
            label: 'Projects',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.black,
        onTap: _onItemTapped,
      ),
    );
  }
}

class BioSection extends StatelessWidget {
  const BioSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 20),
        // Profile picture
        Center(
          child: Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage('assets/ProfilePicture.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Name
        const Text(
          'CHLOE ANGELA CRAUSOS',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        // Bio
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            '“I’m Chloe Angela Crausos, a 4th-year IT student who values how technology connects people and ideas. I enjoy learning, collaborating, and turning concepts into simple, creative, and meaningful solutions.”',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
          ),
        ),
        const SizedBox(height: 32), // Increased space between bio and skills
        // Skills Header
        const Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'Skills',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Skills List
        const Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              '1. Project Management: Task coordination, Documentation, Research, Team collaboration, Agile methods (basic)\n'
              '2. Technical Writing: User manuals, Project documentation, Reports, Research papers\n'
              '3. Design & Prototyping: Figma, Wireframing, User interface design concepts\n'
              '4. General IT Knowledge: Basic programming (Dart/Flutter), Database concepts, Web systems understanding',
              textAlign: TextAlign.left,
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
          ),
        ),
        const SizedBox(height: 32),
        // Contact Details
        const Text(
          'Contact',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.email, color: Colors.lightBlue),
              onPressed: () async {
                final Uri emailUri = Uri(
                  scheme: 'mailto',
                  path: 'ccrausos_220000000812@uic.edu.ph',
                );
                if (await canLaunchUrl(emailUri)) {
                  await launchUrl(emailUri);
                }
              },
            ),
            IconButton(
              icon: const Icon(Icons.facebook, color: Colors.blueAccent),
              onPressed: () async {
                final Uri facebookUri =
                    Uri.parse('https://www.facebook.com/chloe.crausos');
                if (await canLaunchUrl(facebookUri)) {
                  await launchUrl(facebookUri);
                }
              },
            ),
            IconButton(
              icon: const Icon(Icons.code, color: Colors.lightBlueAccent),
              onPressed: () async {
                final Uri githubUri =
                    Uri.parse('https://github.com/ChloeAngela');
                if (await canLaunchUrl(githubUri)) {
                  await launchUrl(githubUri);
                }
              },
            ),
          ],
        ),
        const SizedBox(height: 32),
        // Bible API Section
        const BibleVerseWidget(),
      ],
    );
  }
}

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My Skills',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 16),
          Text(
            'Project Management:',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white70,
            ),
          ),
          Text(
            'Task coordination, Documentation, Research, Team collaboration, Agile methods (basic)',
            style: TextStyle(fontSize: 16, color: Colors.white70),
          ),
          SizedBox(height: 16),
          Text(
            'Technical Writing:',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white70,
            ),
          ),
          Text(
            'User manuals, Project documentation, Reports, Research papers',
            style: TextStyle(fontSize: 16, color: Colors.white70),
          ),
          SizedBox(height: 16),
          Text(
            'Design & Prototyping:',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white70,
            ),
          ),
          Text(
            'Figma, Wireframing, User interface design concepts',
            style: TextStyle(fontSize: 16, color: Colors.white70),
          ),
          SizedBox(height: 16),
          Text(
            'General IT Knowledge:',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white70,
            ),
          ),
          Text(
            'Basic programming (Dart/Flutter), Database concepts, Web systems understanding',
            style: TextStyle(fontSize: 16, color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Projects',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          // Financial Tracker Project
          GestureDetector(
            onTap: () async {
              final Uri url = Uri.parse(
                  'https://www.figma.com/design/ttajUGkSClcgz6X2S2ny3y/Financial-Tracker?node-id=0-1&t=mEOvAm5kIzn72wHU-1');
              if (await canLaunchUrl(url)) {
                await launchUrl(url);
              }
            },
            child: Row(
              children: [
                Image.asset('assets/FinancialTracker.png',
                    height: 150,
                    width: MediaQuery.of(context).size.width * 0.5,
                    fit: BoxFit.cover),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Financial Tracker',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.lightBlueAccent,
                        ),
                      ),
                      const Text(
                        'This is my first web development project design. It focuses on tracking financial expenses and income.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // LabEase Project
          GestureDetector(
            onTap: () async {
              final Uri url = Uri.parse(
                  'https://www.figma.com/design/Jjxfz8e6n68XX83mjKSatG/SE?t=mEOvAm5kIzn72wHU-1');
              if (await canLaunchUrl(url)) {
                await launchUrl(url);
              }
            },
            child: Row(
              children: [
                Image.asset('assets/LabEase.png',
                    height: 150,
                    width: MediaQuery.of(context).size.width * 0.5,
                    fit: BoxFit.cover),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'LabEase',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.lightBlueAccent,
                        ),
                      ),
                      const Text(
                        'LabEase is a Computer Laboratory Booking System designed for our Software Engineering subject.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // MentalHealth Project
          GestureDetector(
            onTap: () async {
              final Uri url = Uri.parse(
                  'https://www.figma.com/design/P3RMNJbNE2D2ds8SZFBBzA/ML?node-id=0-1&t=vOpyXZ4uDbUeCW48-1');
              if (await canLaunchUrl(url)) {
                await launchUrl(url);
              }
            },
            child: Row(
              children: [
                Image.asset('assets/MentalHealth.png',
                    height: 150,
                    width: MediaQuery.of(context).size.width * 0.5,
                    fit: BoxFit.cover),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'MindCare Solutions',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.lightBlueAccent,
                        ),
                      ),
                      const Text(
                        'MindCare Solutions is our Machine Learning project focused on mental health solutions.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.purpleAccent,
      padding: const EdgeInsets.all(16.0),
      child: const Text(
        'Contact: Provide your contact information here.',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 18, color: Colors.white),
      ),
    );
  }
}

class BibleVerseWidget extends StatefulWidget {
  const BibleVerseWidget({super.key});

  @override
  _BibleVerseWidgetState createState() => _BibleVerseWidgetState();
}

class _BibleVerseWidgetState extends State<BibleVerseWidget> {
  late Timer _timer;
  String _verse = '';
  final List<String> _verseReferences = [
    'Jeremiah 29:11',
    'Psalm 71:14',
    'Isaiah 40:31',
    'Lamentations 3:24',
    'Romans 5:3-5',
    'Romans 15:13',
    'Hebrews 10:23',
    '1 Peter 1:3',
    '1 Thessalonians 1:3',
    'Colossians 1:27'
  ];

  @override
  void initState() {
    super.initState();
    _fetchAndSetVerse();
    _timer = Timer.periodic(const Duration(seconds: 30), (timer) {
      _fetchAndSetVerse();
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  Future<void> _fetchAndSetVerse() async {
    try {
      final random = Random();
      final reference =
          _verseReferences[random.nextInt(_verseReferences.length)];
      final verse = await _fetchBibleVerse(reference);
      setState(() {
        _verse = verse;
      });
    } catch (e) {
      setState(() {
        _verse = 'Failed to load verse.';
      });
    }
  }

  Future<String> _fetchBibleVerse(String reference) async {
    final url = Uri.parse('https://bible-api.com/$reference');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return '${data['text']} - ${data['reference']}';
    } else {
      throw Exception('Failed to load Bible verse');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'Bible Verse of the Moment',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          _verse,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }
}
