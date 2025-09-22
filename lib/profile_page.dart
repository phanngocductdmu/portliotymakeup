import 'package:flutter/material.dart';
import 'sections/about.dart';
import 'sections/contact.dart';
import 'sections/courses.dart';
import 'sections/feedback.dart';
import 'sections/maps.dart';
import 'sections/Album.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_animate/flutter_animate.dart';


class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _isScrolled = false;
  bool _isScrollingByMenu = false;

  final homeKey = GlobalKey();
  final aboutKey = GlobalKey();
  final coursesKey = GlobalKey();
  final albumKey = GlobalKey();
  // final feedbackKey = GlobalKey();
  // final blogKey = GlobalKey();
  // final contactKey = GlobalKey();
  final mapsKey = GlobalKey();


  String _selectedMenu = "Trang chủ";

  final Map<String, GlobalKey> _sections = {};

  @override
  void initState() {
    super.initState();
    _sections.addAll({
      "Trang chủ": homeKey,
      "Giới thiệu": aboutKey,
      "Khóa học": coursesKey,
      "Bộ sưu tập": albumKey,
      // "Feedback": feedbackKey,
      // "Blog": blogKey,
      // "Liên hệ": contactKey,
      "Maps": mapsKey,
    });

    _scrollController.addListener(() {
      if (_scrollController.offset > 50 && !_isScrolled) {
        setState(() => _isScrolled = true);
      } else if (_scrollController.offset <= 50 && _isScrolled) {
        setState(() => _isScrolled = false);
      }
      _updateCurrentSection();
    });
  }

  void _updateCurrentSection() {
    if (_isScrollingByMenu) return;
    for (var entry in _sections.entries) {
      final context = entry.value.currentContext;
      if (context != null) {
        final box = context.findRenderObject() as RenderBox;
        final y = box.localToGlobal(Offset.zero).dy;
        const headerHeight = 70.0;
        if (y - headerHeight <= 50) {
          if (_selectedMenu != entry.key) setState(() => _selectedMenu = entry.key);
        }
      }
    }
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Không mở được liên kết $url");
    }
  }

  void _scrollToSection(GlobalKey key, String menu) {
    _isScrollingByMenu = true;
    final context = key.currentContext;
    if (context != null) {
      final box = context.findRenderObject() as RenderBox;
      final offset = box.localToGlobal(Offset.zero).dy;
      const headerHeight = 65;
      _scrollController.animateTo(
        _scrollController.offset + offset - headerHeight,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      ).then((_) {
        setState(() => _selectedMenu = menu);
        _isScrollingByMenu = false;
      });
    }
  }

  Widget _buildMenuItem(String title, GlobalKey key) {
    final bool isSelected = _selectedMenu == title;
    return InkWell(
      onTap: () => _scrollToSection(key, title),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
            if (isSelected)
              Container(
                margin: const EdgeInsets.only(top: 4),
                height: 2,
                width: 60,
                color: Colors.white,
              ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isMobile = size.width < 1000;
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.black,
      endDrawer: SizedBox(
        width: MediaQuery.of(context).size.width * 0.4,
        child: Drawer(
          backgroundColor: const Color(0xFF121212),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                child: Center(
                  child: Image.asset(
                    "assets/images/logo.png",
                    height: 100,
                    fit: BoxFit.contain,
                  ),
                ),

              ),
              ..._sections.entries.map((entry) => Column(
                children: [
                  ListTile(
                    title: Text(
                      entry.key,
                      style: const TextStyle(color: Colors.white),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollToSection(entry.value, entry.key);
                    },
                  ),
                  const Divider(
                    color: Colors.white54,
                    thickness: 0.5,
                    height: 0.5,
                  ),
                ],
              )),
            ],
          ),
        ),
      ),

      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                Container(
                  key: homeKey,
                  height: size.height,
                  width: size.width,
                  decoration: const BoxDecoration(
                    color: Colors.black,
                  ),
                  child: Container(
                    color: Colors.black.withOpacity(0.5),
                    child: Center(
                      child: isMobile
                          ? Stack(
                        children: [
                          Positioned.fill(
                            child: Image.asset(
                              "assets/images/anhdaidien.jpg",
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned.fill(
                            child: Container(color: Colors.black.withOpacity(0.5)),
                          ),
                          Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(50.0),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        "assets/images/logo.png",
                                        height: 130,
                                      ),
                                      const SizedBox(height: 20),
                                      const Text(
                                        "TY MAKE UP ACADEMY",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 1.2,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                      const SizedBox(height: 6),
                                      Container(
                                        height: 2,
                                        width: 150,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ],
                      )
                          : Row(
                        children: [
                          // Logo + Tên căn giữa
                          Expanded(
                            child: Align(
                              alignment: Alignment.center,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/images/logo.png",
                                    height: 300,
                                  ),
                                  const SizedBox(height: 50),
                                  const Text(
                                    "TY MAKE UP ACADEMY",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Container(
                                    height: 2,
                                    width: 200,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // Ảnh đại diện bên phải
                          Image.asset(
                            "assets/images/anhdaidien.jpg",
                            height: double.infinity,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Container(key: aboutKey, child: const AboutSection()),
                Container(key: coursesKey, child: const CoursesSection()),
                Container(key: albumKey, child: const AlbumPage(isEmbedded: true)),

                // Container(key: feedbackKey, child: const FeedbackSection()),
                // Container(key: contactKey, child: const ContactSection()),
                Container(key: mapsKey, child: const MapsScreen()),
              ],
            ),
          ),

          // AppBar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
              color: Colors.black.withOpacity(0.7),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (isMobile)
                    const Text(
                      "TY MAKE UP ACADEMY",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  const Spacer(),
                  if (!isMobile)
                    Row(
                      children: _sections.entries
                          .map((e) => _buildMenuItem(e.key, e.value))
                          .toList(),
                    )
                  else
                    Builder(
                      builder: (context) {
                        return IconButton(
                          icon: const Icon(Icons.menu, color: Colors.white),
                          onPressed: () => Scaffold.of(context).openEndDrawer(),
                        );
                      },
                    ),
                ],
              ),
            ),
          ),

      Positioned(
      right: 16,
      bottom: 20,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: "zalo_btn",
            backgroundColor: Colors.blue, // màu xanh dương cho nổi bật
            onPressed: () {
              _launchURL("https://zalo.me/0969908239");
            },
            child: SizedBox(
              width: 35,
              height: 35,
              child: Image.asset(
                "assets/images/logozl.webp",
                fit: BoxFit.contain,
              ),
            ),
          ).animate(
            onPlay: (controller) => controller.repeat(reverse: true),
          ).scaleXY(
            begin: 1.0,   // gốc
            end: 1.2,     // phóng to 20%
            duration: 600.ms,
          ).then() // chuỗi hiệu ứng khác nếu muốn
          ,

          const SizedBox(height: 12),

          FloatingActionButton(
            heroTag: "messenger_btn",
            backgroundColor: Colors.blue, // màu xanh dương
            onPressed: () async {
              final Uri url = Uri.parse("https://m.me/ty.makeup.academy");
              if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
                throw Exception("Không mở được Messenger");
              }
            },
            child: SizedBox(
              width: 35,
              height: 35,
              child: Image.asset(
                "assets/images/logofb.png",
                fit: BoxFit.contain,
              ),
            ),
          ).animate(
            onPlay: (controller) => controller.repeat(reverse: true),
          ).scaleXY(
            begin: 1.0,   // gốc
            end: 1.2,     // phóng to 20%
            duration: 600.ms,
          ),
        ],
      ),
    )

    ],
      ),
    );
  }
}