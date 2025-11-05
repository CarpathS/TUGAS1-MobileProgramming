import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sleepy_pandas/login.dart';
import 'package:sleepy_pandas/RegisterPage/name.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});
//ALFYO SANJAYA - 4182301036 :D
  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final confirmPasswordController = TextEditingController();
//ALFYO SANJAYA - 4182301036 :D
    void showAlert(String message) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: const Color(0xFF2A2C52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            "Peringatan",
            style: GoogleFonts.urbanist(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          content: Text(
            message,
            style: GoogleFonts.urbanist(color: Colors.white70, fontSize: 14),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "OK",
                style: GoogleFonts.urbanist(
                  color: const Color(0xFF00B8B8),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFF20223F),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/images/panda.png", width: 150),

                Text(
                  "Daftar menggunakan email yang valid",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.urbanist(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 120),

                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A2C52),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    controller: emailController,
                    style: GoogleFonts.urbanist(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                      decorationStyle: TextDecorationStyle.solid,
                      decorationColor: const Color.fromARGB(255, 255, 255, 255),
                      letterSpacing: 0.0,
                    ),
                    decoration: InputDecoration(
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Image.asset(
                          "assets/images/mail-icon.png",
                          width: 20,
                          height: 20,
                          color: const Color.fromARGB(255, 255, 255, 255),
                        ),
                      ),
                      hintText: "Email",
                      hintStyle: GoogleFonts.urbanist(
                        color: const Color.fromARGB(169, 255, 255, 255),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 26),

                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A2C52),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    controller: passwordController,
                    obscureText: true,
                    obscuringCharacter: '*',
                    enableSuggestions: false,
                    autocorrect: false,
                    style: const TextStyle(
                      color: Color.fromARGB(255, 255, 255, 255),
                    ),
                    decoration: InputDecoration(
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Image.asset(
                          "assets/images/lock-icon.png",
                          width: 20,
                          height: 20,
                          color: const Color.fromARGB(255, 255, 255, 255),
                        ),
                      ),
                      hintText: "Password",
                      hintStyle: GoogleFonts.urbanist(
                        color: const Color.fromARGB(169, 255, 255, 255),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),

                const SizedBox(height: 26),

                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A2C52),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    controller: confirmPasswordController,
                    obscureText: true,
                    obscuringCharacter: '*',
                    enableSuggestions: false,
                    autocorrect: false,
                    style: const TextStyle(
                      color: Color.fromARGB(255, 255, 255, 255),
                    ),
                    decoration: InputDecoration(
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Image.asset(
                          "assets/images/lock-icon.png",
                          width: 20,
                          height: 20,
                          color: const Color.fromARGB(255, 255, 255, 255),
                        ),
                      ),
                      hintText: "Confirm Password",
                      hintStyle: GoogleFonts.urbanist(
                        color: const Color.fromARGB(169, 255, 255, 255),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),

                const SizedBox(height: 120),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: proses daftar
                      final email = emailController.text.trim();
                      final password = passwordController.text.trim();
                      final confirmPassword = confirmPasswordController.text.trim();

                      if (email.isEmpty ||
                          password.isEmpty ||
                          confirmPassword.isEmpty) {
                        showAlert("Harap isi semua informasi yang diperlukan.");
                        return;
                      }

                      if (!email.contains("@") ||
                          !email.endsWith("gmail.com")) {
                        showAlert("Email harus menggunakan format @gmail.com");
                        return;
                      }

                      if (password != confirmPassword) {
                        showAlert(
                          "Password dan konfirmasi password tidak sama.",
                        );
                        return;
                      }

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const NamePage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF009090),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      "Daftar",
                      style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Sudah memiliki akun? ",
                      style: GoogleFonts.urbanist(
                        color: const Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // TODO: navigate ke halaman login
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginPage(),
                          ),
                        );
                      },
                      child: Text(
                        "Masuk sekarang",
                        style: GoogleFonts.urbanist(
                          color: const Color(0xFF009090),
                          fontWeight: FontWeight.w600,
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
    );
  }
}
//ALFYO SANJAYA - 4182301036 :D
//ALFYO SANJAYA - 4182301036 :D