import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class CoursesSection extends StatelessWidget {
  const CoursesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tiêu đề chung
          Row(
            children: const [
              Icon(Icons.school, color: Colors.white, size: 30),
              SizedBox(width: 10),
              Text(
                "Khóa học",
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

          // Khóa học thường
          _buildCourseCard(
            title: "📘 Khóa học thường",
            description:
            "Các khóa học cơ bản phù hợp cho người mới bắt đầu. "
                "Bạn sẽ được làm quen với các kỹ năng trang điểm nền tảng, "
                "nắm vững các bước cơ bản và tạo phong cách tự tin hàng ngày.",
            courses: const [
              "Trang điểm cá nhân",
              "Trang điểm dạo phố",
              "Trang điểm dự tiệc",
            ],
            delay: 200.ms,
          ),

          const SizedBox(height: 28),

          // Khóa học chuyên nghiệp
          _buildCourseCard(
            title: "🌟 Khóa học chuyên nghiệp",
            description:
            "Chương trình nâng cao dành cho học viên muốn phát triển sự nghiệp "
                "chuyên gia trang điểm. Học cách xử lý chuyên sâu, kỹ thuật nâng cao "
                "và phong cách đa dạng từ cô dâu, sân khấu cho đến chụp ảnh nghệ thuật.",
            courses: const [
              "Trang điểm cô dâu chuyên nghiệp",
              "Trang điểm sân khấu & nghệ thuật",
              "Kỹ thuật tạo khối & highlight nâng cao",
              "Styling & tư vấn hình ảnh",
            ],
            delay: 400.ms,
          ),
        ],
      ),
    );
  }

  // Hàm dựng card hiển thị khóa học
  Widget _buildCourseCard({
    required String title,
    required String description,
    required List<String> courses,
    Duration delay = Duration.zero,
  }) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.65),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tiêu đề khóa học
          Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),

          // Mô tả ngắn
          Text(
            description,
            style: const TextStyle(
              fontSize: 15,
              height: 1.6,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 14),

          // Danh sách khóa học
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: courses
                .map(
                  (course) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      color: Colors.amberAccent,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        course,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 15.5,
                        ),
                        softWrap: true, // ✅ cho phép xuống hàng
                      ),
                    ),
                  ],
                ),
              ),
            )
                .toList(),
          ),

          // CTA button

        ],
      ),
    ).animate().fadeIn(duration: 1.seconds, delay: delay).slideY(begin: 0.2);
  }
}