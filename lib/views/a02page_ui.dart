import 'package:flutter/material.dart';

class A02pageUi extends StatefulWidget {
  const A02pageUi({super.key});

  @override
  State<A02pageUi> createState() => _A02pageUiState();
}

class _A02pageUiState extends State<A02pageUi> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hintText,
    bool obscureText = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF3F3F3),
        borderRadius: BorderRadius.circular(15.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 3.0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        style: const TextStyle(
          fontSize: 15.0,
          color: Color(0xFF464444),
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Color(0xFF666161),
            fontSize: 15.0,
            fontWeight: FontWeight.w500,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20.0,
            vertical: 19.0,
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton({
    required String assetPath,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30.0),
      child: Container(
        width: 54.0,
        height: 54.0,
        decoration: BoxDecoration(
          color: const Color(0xFFECE9EC),
          shape: BoxShape.circle,
          border: Border.all(
            color: const Color(0xFFF89AEE).withValues(alpha: 0.55),
            width: 1.0,
          ),
        ),
        child: Center(
          child: Image.asset(
            assetPath,
            width: 28.0,
            height: 28.0,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // แถบ Status Bar ด้านบนสุด
            Image.asset(
              'assets/images/status_bar.png',
              width: double.infinity,
              fit: BoxFit.fitWidth,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 26.0),
              child: Column(
                children: [
                  const SizedBox(height: 32.0),
                  // หัวข้อหลัก
                  const Text(
                    'Welcome to SAU',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF464444),
                      fontSize: 30.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  // ข้อความรอง
                  const Text(
                    'ยินดีต้อนรับสู่มหาวิทยาลัยเอเชียอาคเนย์',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF464444),
                      fontSize: 13.5,
                    ),
                  ),
                  const SizedBox(height: 58.0),
                  // ช่องกรอก Username , Email & Phone Number
                  _buildInputField(
                    controller: _usernameController,
                    hintText: 'Username , Email & Phone Number',
                  ),
                  const SizedBox(height: 12.0),
                  // ช่องกรอก Password
                  _buildInputField(
                    controller: _passwordController,
                    hintText: 'Password',
                    obscureText: true,
                  ),
                  const SizedBox(height: 14.0),
                  // ปุ่ม Forgot Password ?
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {},
                      child: const Text(
                        'Forgot Password ?',
                        style: TextStyle(
                          color: Color(0xFF2D2626),
                          fontSize: 15.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 26.0),
                  // ปุ่ม Sign in
                  SizedBox(
                    width: double.infinity,
                    height: 58.0,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF89AEE),
                        elevation: 3.0,
                        shadowColor: Colors.black26,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                      ),
                      child: const Text(
                        'Sign in',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30.0),
                  // เส้นคั่น Or Sign up With แบบไล่สีชมพู
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 3.0,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0x00F89AEE),
                                Color(0xFFF89AEE),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.0),
                        child: Text(
                          'Or Sign up With',
                          style: TextStyle(
                            color: Color(0xFF555252),
                            fontSize: 13.0,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 3.0,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFFF89AEE),
                                Color(0x00F89AEE),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28.0),
                  // ปุ่มโซเชียล Google, Facebook, Apple
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildSocialButton(
                        assetPath: 'assets/icon/google_logo.png',
                        onTap: () {},
                      ),
                      const SizedBox(width: 18.0),
                      _buildSocialButton(
                        assetPath: 'assets/icon/facebook_logo.png',
                        onTap: () {},
                      ),
                      const SizedBox(width: 18.0),
                      _buildSocialButton(
                        assetPath: 'assets/icon/apple_logo.png',
                        onTap: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 40.0),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
