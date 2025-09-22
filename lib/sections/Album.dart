import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AlbumPage extends StatefulWidget {
  final bool isEmbedded;
  const AlbumPage({super.key, this.isEmbedded = false});

  @override
  State<AlbumPage> createState() => _AlbumPageState();
}

class _AlbumPageState extends State<AlbumPage> {
  final DatabaseReference _ref = FirebaseDatabase.instance.ref("posts");

  @override
  Widget build(BuildContext context) {
    Widget content = StreamBuilder(
      stream: _ref.onValue,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data?.snapshot.value == null) {
          return const Center(child: Text("Chưa có ảnh nào"));
        }

        final rawData = snapshot.data!.snapshot.value;
        if (rawData is! Map) {
          return const Center(child: Text("Dữ liệu không hợp lệ"));
        }

        final data = rawData as Map<dynamic, dynamic>;
        List<List<String>> allGroups = [];

        // ✅ Gom nhóm ảnh từ Firebase
        data.forEach((key, value) {
          if (value is Map && value["imageUrls"] != null) {
            final imgs = value["imageUrls"];
            List<String> group = [];
            if (imgs is Map) {
              imgs.forEach((k, v) => group.add(v.toString()));
            } else if (imgs is List) {
              for (var v in imgs) {
                if (v != null) group.add(v.toString());
              }
            }
            if (group.isNotEmpty) {
              allGroups.add(group);
            }
          }
        });

        if (allGroups.isEmpty) {
          return const Center(child: Text("Không có ảnh để hiển thị"));
        }

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ Tiêu đề "Bộ sưu tập" + gạch ngang
              Row(
                children: const [
                  Icon(Icons.photo_library, color: Colors.white, size: 30),
                  SizedBox(width: 10),
                  Text(
                    "Bộ sưu tập",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2),

              const SizedBox(height: 8),

              Container(
                height: 3,
                width: 120,
                color: Colors.white,
              ).animate().fadeIn(duration: 800.ms).slideX(begin: -0.3),

              const SizedBox(height: 32),

              // ✅ Grid hiển thị album ảnh
              GridView.builder(
                shrinkWrap: true,
                physics: widget.isEmbedded
                    ? const NeverScrollableScrollPhysics()
                    : const BouncingScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1,
                ),
                itemCount: allGroups.length,
                itemBuilder: (context, index) {
                  final group = allGroups[index];
                  final firstImage = group.first;

                  return GestureDetector(
                    onTap: () {
                      _showImageDialog(context, group);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.65),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.white24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.4),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.network(
                              firstImage,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Center(
                                  child: Icon(Icons.error, color: Colors.red),
                                );
                              },
                            ),
                            if (group.length > 1)
                              Positioned(
                                left: 6,
                                bottom: 6,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 5, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.black54,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    "+${group.length - 1}",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );

    if (!widget.isEmbedded) {
      return Scaffold(
        appBar: AppBar(title: const Text("Album ảnh")),
        body: content,
      );
    }

    return content;
  }

  // ✅ Dialog xem ảnh ngang
  void _showImageDialog(BuildContext context, List<String> group) {
    PageController controller = PageController();
    ValueNotifier<int> currentIndex = ValueNotifier(0);

    showDialog(
      context: context,
      builder: (_) => Dialog(
        insetPadding: EdgeInsets.zero,
        backgroundColor: Colors.black,
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  PageView.builder(
                    controller: controller,
                    scrollDirection: Axis.horizontal,
                    onPageChanged: (i) => currentIndex.value = i,
                    itemCount: group.length,
                    itemBuilder: (context, i) {
                      return InteractiveViewer(
                        child: Center(
                          child: Image.network(
                            group[i],
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(
                                Icons.broken_image,
                                color: Colors.white,
                                size: 50,
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
                  Positioned(
                    top: 32,
                    right: 16,
                    child: IconButton(
                      icon: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 32,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  Positioned(
                    bottom: 70,
                    left: 0,
                    right: 0,
                    child: ValueListenableBuilder<int>(
                      valueListenable: currentIndex,
                      builder: (context, value, _) {
                        return Center(
                          child: Text(
                            "${value + 1} / ${group.length}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            // ✅ Thumbnails nhỏ
            SizedBox(
              height: 60,
              child: ValueListenableBuilder<int>(
                valueListenable: currentIndex,
                builder: (context, value, _) {
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    itemCount: group.length,
                    itemBuilder: (context, i) {
                      return GestureDetector(
                        onTap: () {
                          controller.jumpToPage(i);
                          currentIndex.value = i;
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: i == value
                                  ? Colors.blueAccent
                                  : Colors.transparent,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Image.network(
                              group[i],
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.error,
                                    color: Colors.red);
                              },
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
