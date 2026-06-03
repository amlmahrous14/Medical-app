import 'package:flutter/material.dart';
import 'package:medical_center/Presentation/ui/auth/forget_password.dart';
import 'package:medical_center/Presentation/ui/auth/success_login.dart';
import 'package:medical_center/Presentation/ui/common/custom_button.dart';
import 'package:medical_center/Presentation/ui/auth/signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>(); // مفتاح النموذج للتحقق من صحة البيانات
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
          child: Form(
            key: _formKey, // ربط النموذج بالمفتاح
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  "Login",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 40),
                
                // حقل البريد الإلكتروني
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: "Email",
                    hintText: "Enter your email",
                    prefixIcon: const Icon(Icons.email),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your email"; // رسالة الخطأ
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                // حقل كلمة المرور
                TextFormField(
                  controller: _passwordController,
                  obscureText: !_isPasswordVisible,
                  decoration: InputDecoration(
                    labelText: "Password",
                    hintText: "Enter your password",
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off),
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                    ),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your password"; // رسالة الخطأ
                    }
                    return null;
                  },
                ),
                
                const SizedBox(height: 10),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ForgotPasswordScreen()),
                      );
                    },
                    child: const Text("Forget your password?", style: TextStyle(color: Colors.green)),
                  ),
                ),
                
                const SizedBox(height: 10),

                // زر تسجيل الدخول
                CustomButton(
                  text: "Login",
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // إذا كان الإدخال صحيحًا، انتقل إلى الشاشة التالية
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => SuccessScreen()),
                      );
                    }
                  },
                ),

                const SizedBox(height: 20),

                // خط "أو" بين الزر الرئيسي وزرار تسجيل الدخول بوسائل أخرى
                Row(
                  children: [
                    Expanded(child: Divider(thickness: 1, color: Colors.grey[400])),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 90),
                      child: Text("OR", style: TextStyle(fontSize: 16, color: Colors.grey)),
                    ),
                    Expanded(child: Divider(thickness: 1, color: Colors.grey[400])),
                  ],
                ),

                const SizedBox(height: 20),

                // أزرار تسجيل الدخول عبر Google, Apple, Facebook
                _buildSocialButton("Sign in with Google", "assets/google.png", Colors.white, Colors.black),
                const SizedBox(height: 12),
                _buildSocialButton("Sign in with Apple", "assets/apple.png", Colors.black, Colors.white),
                const SizedBox(height: 12),
                _buildSocialButton("Sign in with Facebook", "assets/facebook.png", Colors.blue, Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // دالة إنشاء زر وسائل التواصل الاجتماعي
  Widget _buildSocialButton(String text, String asset, Color bgColor, Color textColor) {
    return ElevatedButton(
      onPressed: () {
        // تنفيذ تسجيل الدخول عبر الوسائط الاجتماعية
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        minimumSize: const Size(double.infinity, 50),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(asset, width: 24, height: 24),
          const SizedBox(width: 15),
          Text(
            text,
            style: TextStyle(fontSize: 16, color: textColor, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
