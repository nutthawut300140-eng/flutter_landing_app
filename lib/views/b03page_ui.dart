import 'package:flutter/material.dart';
import 'b02page_ui.dart';

class B03pageUi extends StatefulWidget {
  const B03pageUi({super.key});

  @override
  State<B03pageUi> createState() => _B03pageUiState();
}

class _B03pageUiState extends State<B03pageUi> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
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
                      'Create Account',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30.0,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F41BB),
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    // ข้อความรอง
                    const Text(
                      'Create an account so you can explore all the\nexisting jobs',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 45.0),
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
                    const SizedBox(height: 20.0),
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
                    const SizedBox(height: 20.0),
                    // ช่องกรอก Confirm Password
                    TextField(
                      controller: _confirmPasswordController,
                      obscureText: true,
                      style: const TextStyle(
                        fontSize: 15.0,
                        color: Colors.black87,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Confirm Password',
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
                    const SizedBox(height: 36.0),
                    // ปุ่ม Sign up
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
                          'Sign up',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32.0),
                    // ลิงก์ Already have an account
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const B02pageUi(),
                          ),
                        );
                      },
                      child: const Text(
                        'Already have an account',
                        style: TextStyle(
                          color: Color(0xFF494949),
                          fontSize: 14.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 55.0),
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
