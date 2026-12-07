import 'package:flutter/material.dart';
import 'b03page_ui.dart';

class B02pageUi extends StatefulWidget {
  const B02pageUi({super.key});

  @override
  State<B02pageUi> createState() => _B02pageUiState();
}

class _B02pageUiState extends State<B02pageUi> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Widget _buildSocialButton({
    required String assetPath,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10.0),
      child: Container(
        width: 60.0,
        height: 44.0,
        decoration: BoxDecoration(
          color: const Color(0xFFECECEC),
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Center(
          child: Image.asset(
            assetPath,
            width: 22.0,
            height: 22.0,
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
                    const SizedBox(height: 60.0),
                    // หัวข้อหลัก
                    const Text(
                      'Login here',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30.0,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F41BB),
                      ),
                    ),
                    const SizedBox(height: 22.0),
                    // ข้อความรอง
                    const Text(
                      "Welcome back you've\nbeen missed!",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 19.0,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 55.0),
                    // ช่องกรอก Email
                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      style: const TextStyle(
                        fontSize: 15.0,
                        color: Colors.black87,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Email',
                        hintStyle: const TextStyle(
                          color: Color(0xFF626262),
                          fontSize: 15.0,
                          fontWeight: FontWeight.w500,
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF1F4FF),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20.0,
                          vertical: 19.0,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                          borderSide: const BorderSide(
                            color: Color(0xFF1F41BB),
                            width: 1.8,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                          borderSide: const BorderSide(
                            color: Color(0xFF1F41BB),
                            width: 2.0,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 22.0),
                    // ช่องกรอก Password
                    TextField(
                      controller: _passwordController,
                      obscureText: true,
                      style: const TextStyle(
                        fontSize: 15.0,
                        color: Colors.black87,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Password',
                        hintStyle: const TextStyle(
                          color: Color(0xFF626262),
                          fontSize: 15.0,
                          fontWeight: FontWeight.w500,
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF1F4FF),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20.0,
                          vertical: 19.0,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                          borderSide: const BorderSide(
                            color: Color(0xFF1F41BB),
                            width: 1.8,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 22.0),
                    // ปุ่ม Forgot your password?
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {},
                        child: const Text(
                          'Forgot your password?',
                          style: TextStyle(
                            color: Color(0xFF1F41BB),
                            fontSize: 14.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28.0),
                    // ปุ่ม Sign in
                    SizedBox(
                      width: double.infinity,
                      height: 58.0,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1F41BB),
                          elevation: 8.0,
                          shadowColor: const Color(0xFFCBD6FF),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                        ),
                        child: const Text(
                          'Sign in',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32.0),
                    // ลิงก์ Create new account
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const B03pageUi(),
                          ),
                        );
                      },
                      child: const Text(
                        'Create new account',
                        style: TextStyle(
                          color: Color(0xFF494949),
                          fontSize: 14.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 58.0),
                    // ข้อความ Or continue with
                    const Text(
                      'Or continue with',
                      style: TextStyle(
                        color: Color(0xFF1F41BB),
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 18.0),
                    // ปุ่มโซเชียล Google, Facebook, Apple
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildSocialButton(
                          assetPath: 'assets/icon/ph_google-logo-bold.png',
                          onTap: () {},
                        ),
                        const SizedBox(width: 12.0),
                        _buildSocialButton(
                          assetPath: 'assets/icon/ic_sharp-facebook.png',
                          onTap: () {},
                        ),
                        const SizedBox(width: 12.0),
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
            ),
          ),
        ],
      ),
    );
  }
}
