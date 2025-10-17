import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class HistoryCardPage extends StatelessWidget {
  const HistoryCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0D0D0D), Color(0xFF1A1A40)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                /// Profile Photo
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1F1F3D),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                        child: Image.asset(
                          "assets/guwa.jpeg",
                          height: 200,
                          width: 200,
                        ),
                      ),
                      const SizedBox(height: 16),

                      /// Name & Username
                      const Text(
                        "Dhiyaul Aulia Putra Amana",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Backend Developer",
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 16),

                      /// Skills
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildInfoRow(
                            FontAwesomeIcons.laravel,
                            "Laravel",
                            const Color(0xFFFF2D20),
                          ),
                          _buildInfoRow(
                            FontAwesomeIcons.mobile,
                            "Flutter",
                            const Color(0xFF02569B),
                          ),
                          _buildInfoRow(
                            FontAwesomeIcons.codeBranch,
                            "Git",
                            const Color(0xFFF1502F),
                          ),
                          _buildInfoRow(
                            FontAwesomeIcons.database,
                            "PHP",
                            const Color(0xFF00618A),
                          ),
                          _buildInfoRow(
                            FontAwesomeIcons.code,
                            "Java Script",
                            const Color(0xFFEE4323),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// About Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1F1F3D),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "About Me",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Hi, saya Dhiyaul. "
                        "Saya seorang developer yang fokus pada Web Development. "
                        "Passionate membangun aplikasi dengan desain modern dan performa optimal.",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// Contact Cards
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1.3,
                  children: [
                    _buildContactCard(
                      icon: Icons.email,
                      title: "Email",
                      subtitle: "dhiyaulsjr@gmail.com",
                      color: const Color(0xFF1F4FFF),
                    ),
                    _buildContactCard(
                      icon: FontAwesomeIcons.instagram,
                      title: "Instagram",
                      subtitle: "@dhiyaull_jr",
                      color: const Color.fromARGB(255, 242, 24, 180),
                    ),
                    _buildContactCard(
                      icon: FontAwesomeIcons.github,
                      title: "GitHub",
                      subtitle: "@akagamidhiyaul",
                      color: Colors.black,
                      showFollowButton: true,
                    ),
                    _buildContactCard(
                      icon: FontAwesomeIcons.figma,
                      title: "Figma",
                      subtitle: "UI/UX Designs",
                      color: const Color(0xFF9B51E0),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// Back Card (full width)
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Color(0xFF1F1F3D),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text(
                        "Back",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Helper Widget Info Row
  static Widget _buildInfoRow(IconData icon, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          FaIcon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          Text(text, style: TextStyle(color: Colors.white.withOpacity(0.9))),
        ],
      ),
    );
  }

  /// Contact Card
  static Widget _buildContactCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    bool showFollowButton = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1F3D),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 28, color: color),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: TextStyle(color: Colors.white.withOpacity(0.7)),
          ),
          if (showFollowButton) ...[
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () async {
                const url = "https://github.com/akagamidhiyaul";
                if (await canLaunchUrl(Uri.parse(url))) {
                  await launchUrl(
                    Uri.parse(url),
                    mode: LaunchMode.externalApplication,
                  );
                } else {
                  throw "Tidak bisa membuka $url";
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  "Follow",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
