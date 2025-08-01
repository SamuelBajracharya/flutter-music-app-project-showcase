import 'package:flutter/material.dart';

class Login extends StatelessWidget {
  final String topImage = 'assets/images/signin.png';

  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 24, 26, 32),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.5,
                  width: double.infinity,
                  child: Image.asset(topImage, fit: BoxFit.cover),
                ),
                const SizedBox(height: 60),
              ],
            ),

            Positioned(
              top: MediaQuery.of(context).size.height * 0.44,
              left: 0,
              right: 0,
              child: Text(
                'Sign In',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  height: 1.1,
                ),
              ),
            ),

            Positioned.fill(
              top: MediaQuery.of(context).size.height * 0.55,
              child: Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        LabelField(
                          hintText: "Email address",
                          isPassword: false,
                        ),
                        const SizedBox(height: 16),
                        LabelField(hintText: "Password", isPassword: true),
                        const SizedBox(height: 12),

                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            "Forgot your password?",

                            style: TextStyle(
                              color: Color(0xFFFF9C00),
                              fontSize: 14,
                            ),
                          ),
                        ),
                        const SizedBox(height: 60),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushNamed(context, '/home');
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFF9C00),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                            child: const Text(
                              'Sign In',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don't have an account?",

                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamed(context, '/signup');
                              },
                              child: Text(
                                "Sign Up",

                                style: TextStyle(
                                  color: Color(0xFFFF9C00),
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LabelField extends StatelessWidget {
  final String hintText;
  final bool isPassword;
  const LabelField({
    super.key,
    required this.hintText,
    required this.isPassword,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: TextField(
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Color.fromARGB(179, 172, 171, 171),
            fontSize: 14,
          ),
          suffixIcon: isPassword
              ? Icon(Icons.visibility, color: Colors.white, size: 20)
              : null,
          filled: true,
          fillColor: const Color.fromARGB(255, 0, 0, 0),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFFF8C42)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFFF8C42), width: 2),
          ),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 20,
            horizontal: 10,
          ),
        ),
      ),
    );
  }
}
