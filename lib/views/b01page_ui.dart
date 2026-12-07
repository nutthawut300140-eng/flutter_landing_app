import 'package:flutter/material.dart';
import 'b02page_ui.dart';
import 'b03page_ui.dart';

class B01pageUi extends StatelessWidget {
  const B01pageUi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // วงกลมตกแต่งพื้นหลังมุมขวาบน
          Positioned(
            top: -180,
            right: -180,
            child: Container(
              width: 450,
              height: 450,
              decoration: const BoxDecoration(
                color: Color(0xFFF8F9FF),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: -130,
            right: -130,
            child: Container(
              width: 470,
              height: 470,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFF1F4FF),
                  width: 2.0,
                ),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28.0),
                child: Column(
                  children: [
                    const SizedBox(height: 24.0),
                    // รูปภาพประกอบหลัก
                    Image.asset(
                      'assets/images/img_b1.png',
                      height: MediaQuery.of(context).size.height * 0.42,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 36.0),
                    // หัวข้อหลัก
                    const Text(
                      'Discover Your\nDream Job here',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 34.0,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F41BB),
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 18.0),
                    // ข้อความรอง
                    const Text(
                      'Explore all the existing job roles based on your\ninterest and study major',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.0,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 70.0),
                    // ปุ่ม Login และ Register
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 58.0,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const B02pageUi(),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF1F41BB),
                                elevation: 8.0,
                                shadowColor: const Color(0xFFCBD6FF),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                              child: const Text(
                                'Login',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16.0),
                        Expanded(
                          child: SizedBox(
                            height: 58.0,
                            child: TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const B03pageUi(),
                                  ),
                                );
                              },
                              style: TextButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                              child: const Text(
                                'Register',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40.0),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
