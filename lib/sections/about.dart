import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  static Widget _buildTimeRow(String day, String time) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            "$day: ",
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          Text(
            time,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tiêu đề
          Row(
            children: [
              const Icon(Icons.brush, color: Colors.white, size: 28),
              const SizedBox(width: 8),
              const Text(
                "Giới thiệu",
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
            width: 100,
            color: Colors.white,
          ).animate().fadeIn(duration: 1.seconds).slideX(begin: -0.3),
          const SizedBox(height: 24),

          // Thông tin liên hệ
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.6),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withOpacity(0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "💄 Tên doanh nghiệp: Ty Make Up Academy",
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
                const Text(
                  "📞 Hotline: 0969 908 239",
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
                SizedBox(height: 4),
                const Text(
                  "📧 Email: tyle199420206@gmail.com",
                  style: TextStyle(color: Colors.white70, fontSize: 15,),
                ),
                const SizedBox(height: 4),
                const Text(
                  "🏠 Địa chỉ 1: 964/25 Đ. Nguyễn Văn Quá, P, Quận 12, Hồ Chí Minh 71508, Việt Nam",
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
                const SizedBox(height: 4),
                const Text(
                  "🏠 Địa chỉ 2: 388/5 Huỳnh Tấn Phát, Bình Thuận, Quận 7, Hồ Chí Minh 70000, Việt Nam",
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
                const SizedBox(height: 8),
                const Text(
                  "⏰ Giờ hoạt động",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTimeRow("Thứ Hai", "08:00 - 21:00"),
                    _buildTimeRow("Thứ Ba", "08:00 - 21:00"),
                    _buildTimeRow("Thứ Tư", "08:00 - 21:00"),
                    _buildTimeRow("Thứ Năm", "08:00 - 21:00"),
                    _buildTimeRow("Thứ Sáu", "08:00 - 21:00"),
                    _buildTimeRow("Thứ Bảy", "08:00 - 21:00"),
                    _buildTimeRow("Chủ Nhật", "08:00 - 21:00"),
                  ],
                ),

              ],
            ),
          ).animate().fadeIn(duration: 800.ms, delay: 200.ms),

          const SizedBox(height: 24),

          // Nội dung trong card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.7),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.4)),
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tiêu đề chào mừng
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Icon(Icons.school, color: Colors.white, size: 26),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "Chào mừng đến với Ty Make Up Academy",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Giới thiệu
                const Text(
                  "Ty Make Up Academy là học viện đào tạo trang điểm chuyên nghiệp tại TP.HCM, "
                      "với đội ngũ giảng viên giàu kinh nghiệm và giáo trình đạt chuẩn quốc tế. "
                      "Chúng tôi mang đến các khóa học từ cơ bản đến nâng cao, "
                      "giúp học viên tự tin theo đuổi nghề làm đẹp.",
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.6,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 12),

                // Sứ mệnh
                Row(
                  children: const [
                    Icon(Icons.star, color: Colors.white, size: 22),
                    SizedBox(width: 6),
                    Text(
                      "Sứ mệnh của chúng tôi",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  "Giúp bạn phát triển kỹ năng, tư duy sáng tạo và phong cách riêng "
                      "để trở thành chuyên gia trang điểm được công nhận trong ngành làm đẹp.",
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.6,
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 20),

                // Khóa học nổi bật
                Row(
                  children: const [
                    Icon(Icons.star_border, color: Colors.white, size: 22),
                    SizedBox(width: 6),
                    Text(
                      "Khóa học nổi bật",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    _buildChip("Make up cá nhân"),
                    _buildChip("Make up cô dâu"),
                    _buildChip("Make up sân khấu"),
                    _buildChip("Make up chụp ảnh"),
                    _buildChip("Kỹ thuật tạo khối & highlight"),
                    _buildChip("Styling & tư vấn hình ảnh"),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // chip hiển thị khóa học
  static Widget _buildChip(String text) {
    return Chip(
      label: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      backgroundColor: Colors.black.withOpacity(0.8),
      side: BorderSide(color: Colors.white.withOpacity(0.5)),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
