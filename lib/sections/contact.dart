import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Không mở được liên kết $url");
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isMobile = size.width < 600;

    return Container(
      width: double.infinity,
      color: Colors.black.withOpacity(0.7),
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tiêu đề
          Row(
            children: [
              const Icon(Icons.contact_mail, color: Colors.blueAccent, size: 28),
              const SizedBox(width: 8),
              const Text(
                "Liên hệ",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ).animate().fadeIn(duration: 800.ms).slideX(begin: -0.2),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            height: 3,
            width: 80,
            color: Colors.blueAccent,
          ).animate().fadeIn(duration: 1.seconds).slideX(begin: -0.3),
          const SizedBox(height: 24),

          // Card chứa QR + nút liên hệ
          Container(
            width: isMobile ? double.infinity : size.width * 0.7,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.6),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.blueAccent.withOpacity(0.4)),
              boxShadow: [
                BoxShadow(
                  color: Colors.blueAccent.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Scan QR để liên hệ nhanh 🎯",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.3),
                const SizedBox(height: 16),
                const Text('Zalo: 0348801819',
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.3),

                const SizedBox(height: 16),
                Wrap(
                  spacing: 40,
                  runSpacing: 16,
                  children: [
                    // QR Zalo


                    // Nút Zalo
                    ElevatedButton.icon(
                      onPressed: () {
                        _launchURL("https://zalo.me/0348801819"); // Link Zalo trực tiếp
                      },
                      icon: const Icon(Icons.phone, color: Colors.white),
                      label: const Text("Liên hệ Zalo"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    // Nút Messenger
                    ElevatedButton.icon(
                      onPressed: () {
                        _launchURL("https://m.me/ty.makeup.academy"); // Thay bằng username fanpage của bạn
                      },
                      icon: const Icon(Icons.message, color: Colors.white),
                      label: const Text("Liên hệ Messenger"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
