import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Me, Myself & I App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2F20DB)),
        useMaterial3: true,
      ),
      home: const StudentInfoApp(),
    );
  }
}

class StudentInfoApp extends StatefulWidget {
  const StudentInfoApp({super.key});

  @override
  State<StudentInfoApp> createState() => _StudentInfoAppState();
}

class _StudentInfoAppState extends State<StudentInfoApp> {
  int _currentPage = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < 2) {
      _pageController.animateToPage(
        _currentPage + 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _pageController.animateToPage(0,
          duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentPage = index;
          });
        },
        children: [
          _buildWelcomePage(),
          _buildStudentInfoPage(),
          _buildSchedulePage(),
        ],
      ),
    );
  }

  // PAGE 1: Welcome Page
  Widget _buildWelcomePage() {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2F20DB),
        title: Text(
          'Welcome, Lyceans!',
          style: GoogleFonts.interTight(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w500,
          ),
        ),
        elevation: 2,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Me, Myself & I\nAPP',
              textAlign: TextAlign.center,
              style: GoogleFonts.montserrat(
                fontSize: 45,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'A Student Info Application',
              style: GoogleFonts.inter(fontSize: 16, color: Colors.black87),
            ),
            const SizedBox(height: 80),
            InkWell(
              onTap: _nextPage,
              child: Container(
                width: 267,
                height: 55,
                decoration: BoxDecoration(
                  color: const Color(0xFFF4BE29),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    'Let\'s GO!',
                    style: GoogleFonts.inter(
                      color: Colors.black,
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // PAGE 2: Student Information Page
  Widget _buildStudentInfoPage() {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2F20DB),
        title: Text(
          'Pookyla\'s Information',
          style: GoogleFonts.interTight(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Image
            Container(
              width: 177,
              height: 154,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.person, size: 80),
            ),
            const SizedBox(height: 30),

            // Student Information Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow('Name:', 'Brioso Princess Kyla Gosim'),
                  _buildInfoRow('Student ID:', '223895-51'),
                  _buildInfoRow('School:', 'Lyceum of San Pedro'),
                  _buildInfoRow('Program:',
                      'Bachelor of Science in Information Technology'),
                  _buildInfoRow('Year Level:', 'FOURTH YEAR'),
                  _buildInfoRow('Contact:', '09298836281'),
                  _buildInfoRow(
                      'Address:', 'Phase 3b Milagrosa Carmona Cavite'),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // Next Button
            InkWell(
              onTap: _nextPage,
              child: Container(
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFF4BE29),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    'NEXT',
                    style: GoogleFonts.roboto(
                      color: Colors.black,
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // PAGE 3: Class Schedule Page
  Widget _buildSchedulePage() {
    final schedule = [
      {
        'time': 'Monday\n9:00AM-12:00PM',
        'subject': 'ICT Trends & Seminar',
        'instructor': 'Sir. Ray Centeno',
      },
      {
        'time': 'Thursday (lec)\n10:00AM-12:00PM',
        'subject': 'Application Development\n& Emerging Technologies',
        'instructor': 'Ms. Milky Delosantos',
      },
      {
        'time': 'Thursday (lab)\n1:00PM-4:00PM',
        'subject': 'Application Development\n& Emerging Technologies',
        'instructor': 'Ms. Milky Delosantos',
      },
      {
        'time': 'Saturday\n9:00AM-12:00PM',
        'subject': 'Information Assurance\n& Security 2',
        'instructor': 'Sir. Francis Torino',
      },
      {
        'time': 'Saturday\n4:00PM-7:00PM',
        'subject': 'Advance Web Development',
        'instructor': 'Sir. Jino Barrantes',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2F20DB),
        title: Text(
          'Pookyla\'s Information',
          style: GoogleFonts.interTight(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w500,
          ),
        ),
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'My Class',
              style: GoogleFonts.interTight(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '2nd Semester 2025-2026',
              style: GoogleFonts.interTight(fontSize: 16, color: Colors.black87),
            ),
            const SizedBox(height: 30),

            // Table Header
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(8)),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text('Time',
                        style: GoogleFonts.interTight(
                            fontSize: 14, fontWeight: FontWeight.bold)),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text('Subject',
                        style: GoogleFonts.interTight(
                            fontSize: 14, fontWeight: FontWeight.bold)),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text('Instructor',
                        style: GoogleFonts.interTight(
                            fontSize: 14, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),

            // Schedule List
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius:
                    const BorderRadius.vertical(bottom: Radius.circular(8)),
              ),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: schedule.length,
                separatorBuilder: (context, index) =>
                    Divider(height: 1, color: Colors.grey[300]),
                itemBuilder: (context, index) {
                  final item = schedule[index];
                  return Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 2,
                          child: Text(item['time']!,
                              style: GoogleFonts.inter(
                                  fontSize: 12, height: 1.4)),
                        ),
                        Expanded(
                          flex: 3,
                          child: Text(item['subject']!,
                              style: GoogleFonts.inter(
                                  fontSize: 12, height: 1.4)),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(item['instructor']!,
                              style: GoogleFonts.inter(
                                  fontSize: 12, height: 1.4)),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 40),

            // Done Button
            InkWell(
              onTap: _nextPage,
              child: Container(
                width: double.infinity,
                height: 54,
                decoration: BoxDecoration(
                  color: const Color(0xFFF4BE29),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    'DONE',
                    style: GoogleFonts.inter(
                      color: Colors.black,
                      fontSize: 35,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.interTight(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.interTight(fontSize: 16, color: Colors.black),
          ),
        ],
      ),
    );
  }
}