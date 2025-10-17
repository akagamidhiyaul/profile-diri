import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:tes_wikrama/pages/historycard.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // Background hitam keunguan
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0D0D0D), // hitam pekat
            Color(0xFF2D0A4E), // ungu tua
          ],
        ),
      ),
      child: Center(
        child: Container(
          margin: const EdgeInsets.all(16), // fleksibel kalau dalam list
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              alignment: Alignment.bottomLeft,
              children: [
                // Background foto
                Image.asset(
                  'assets/profile.jpeg',
                  width: 500,
                  height: 400,
                  fit: BoxFit.cover,
                ),

                // Overlay gradient + konten
                Container(
                  width: 500,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.8),
                      ],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Nama + verified icon
                      Row(
                        children: const [
                          Text(
                            "Dhiyaul Aulia Putra Amana",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          SizedBox(width: 6),
                          // Icon(Icons.verified, color: Colors.blue, size: 18),
                        ],
                      ),
                      const SizedBox(height: 4),

                      // Deskripsi singkat
                      const Text(
                        "Backend | Frontend",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      const SizedBox(height: 12),

                      // Info + tombol
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: const [
                              FaIcon(
                                FontAwesomeIcons.instagram,
                                color: Colors.white70,
                                size: 18,
                              ),
                              SizedBox(width: 6),             
                              Text(
                                "dhiyaull_jr",
                                style: TextStyle(color: Colors.white70),
                              ),
                              SizedBox(width: 12),
                              // FaIcon(
                              //   FontAwesomeIcons.whatsapp,
                              //   color: Colors.white70,
                              //   size: 18,
                              // ),
                              // SizedBox(width: 6),
                              // Text(
                              //   "+6283869748727",
                              //   style: TextStyle(color: Colors.white70),
                              // ),
                              SizedBox(width: 12),
                              FaIcon(
                                FontAwesomeIcons.bookAtlas,
                                color: Colors.white70,
                                size: 18,
                              ),
                              SizedBox(width: 2),
                              Text(
                                "SMK WIKRAMA BOGOR",
                                style: TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),

                          // Tombol See More
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF1F1F3D),
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const HistoryCardPage(),
                                ),
                              );
                            },
                            icon: const FaIcon(
                              FontAwesomeIcons.arrowRight,
                              color: Colors.white,
                              size: 15,
                            ),
                            label: const Text(
                              "See More",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
