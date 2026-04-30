import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Biodata Haikal',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF02C4FF)),
      ),
      home: const MyHomePage(title: 'Biodata Haikal'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final double coverHeight = 260;
  final double profileHeight = 150;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F0),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          _buildTopSection(),
          const SizedBox(height: 24),
          _buildInfoCard(),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildTopSection() {
    final top = coverHeight - profileHeight / 2;
    final totalHeight = coverHeight + profileHeight / 2 + 180;

    return SizedBox(
      height: totalHeight,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          _buildCoverImage(),

          Positioned(top: top, child: _buildProfileImage()),

          Positioned(
            top: coverHeight + profileHeight / 2 + 16,
            left: 0,
            right: 0,

            child: Column(
              children: [
                const Text(
                  'Haikal',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 255, 255, 255),
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 32, 201, 252),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'SOFTWARE DEVELOPER',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color.fromARGB(255, 6, 2, 255),
                      letterSpacing: 1.8,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            _buildInfoRow(Icons.location_on_outlined, 'Johor, Malaysia'),
            const Divider(height: 24),
            _buildInfoRow(Icons.phone_outlined, '017-6670823'),
            const Divider(height: 24),
            _buildInfoRow(Icons.email_outlined, 'haikaldaniel6983@gmail.com'),
            const Divider(height: 24),
            _buildInfoRow(Icons.cake_outlined, 'October 5, 2003'),
            const Divider(height: 24),
            _buildInfoRow(
              Icons.school_outlined,
              'Kick the logic out and do the impossible',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF02C4FF).withOpacity(0.10),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 22, color: const Color(0xFF0D7C9E)),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 16, color: Color(0xFF333344)),
          ),
        ),
      ],
    );
  }

  Widget _buildCoverImage() => SizedBox.expand(
    child: Image.asset('assets/CodingBackground.jpg', fit: BoxFit.cover),
  );

  Widget _buildProfileImage() => Container(
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: Colors.white, width: 5),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.18),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ],
    ),
    child: CircleAvatar(
      radius: profileHeight / 2,
      backgroundColor: Colors.grey.shade300,
      backgroundImage: const AssetImage('assets/Profile.jpg'),
    ),
  );
}
