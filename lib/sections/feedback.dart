import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class FeedbackSection extends StatefulWidget {
  const FeedbackSection({super.key});

  @override
  State<FeedbackSection> createState() => _FeedbackSectionState();
}

class _FeedbackSectionState extends State<FeedbackSection> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final TextEditingController _commentController = TextEditingController();
  int _rating = 0;
  User? _user;

  @override
  void initState() {
    super.initState();
    _user = _auth.currentUser;
  }

  Future<void> _loginWithFacebook() async {
    try {
      FacebookAuthProvider facebookProvider = FacebookAuthProvider();

      if (kIsWeb) {
        // Chỉ chạy trên web
        UserCredential userCredential =
        await _auth.signInWithPopup(facebookProvider);

        setState(() {
          _user = userCredential.user;
        });
      } else {
        // Mobile sẽ phải dùng package flutter_facebook_auth
        throw UnimplementedError("Facebook login chỉ hỗ trợ trên web ở đây");
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Lỗi đăng nhập: $e")),
      );
    }
  }

  Widget _buildStarRating() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        return IconButton(
          icon: Icon(
            index < _rating ? Icons.star : Icons.star_border,
            color: Colors.amber,
            size: 32,
          ),
          onPressed: () {
            setState(() {
              _rating = index + 1;
            });
          },
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      color: Colors.black,
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "Feedback",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          // Nếu chưa đăng nhập thì hiện nút login
          if (_user == null)
            ElevatedButton.icon(
              icon: const Icon(Icons.login, color: Colors.white),
              label: const Text("Đăng nhập bằng Facebook"),
              onPressed: _loginWithFacebook,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
            )
          else ...[
            Text(
              "Xin chào, ${_user!.displayName ?? 'User'}",
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
            const SizedBox(height: 10),
            _buildStarRating(),
            const SizedBox(height: 10),
            TextField(
              controller: _commentController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Nhập đánh giá của bạn...",
                hintStyle: const TextStyle(color: Colors.white54),
                filled: true,
                fillColor: Colors.white12,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                if (_rating == 0 || _commentController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Hãy nhập đủ sao và bình luận")),
                  );
                  return;
                }

                // TODO: Lưu feedback vào Firestore
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Gửi feedback thành công!")),
                );

                setState(() {
                  _rating = 0;
                  _commentController.clear();
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                foregroundColor: Colors.white,
              ),
              child: const Text("Gửi Feedback"),
            ),
          ]
        ],
      ),
    );
  }
}
