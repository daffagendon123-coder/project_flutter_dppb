import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_page.dart';

class LoginGooglePage extends StatefulWidget {
  const LoginGooglePage({Key? key}) : super(key: key);

  @override
  State<LoginGooglePage> createState() => _LoginGooglePageState();
}

class _LoginGooglePageState extends State<LoginGooglePage> {
  double scale = 1.0;

  // Fungsi animasi tombol
  void animateButton() async {
    setState(() => scale = 0.9); // tombol mengecil
    await Future.delayed(const Duration(milliseconds: 120));

    setState(() => scale = 1.0); // kembali normal

    // Pindah halaman
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Background Gambar
            Image.asset(
              "assets/OIP.jpg",
              fit: BoxFit.cover,
              height: double.infinity,
              width: double.infinity,
              alignment: Alignment.center,
            ),

            // Judul Atas
            Positioned(
              top: 40,
              child: Text(
                "NGOPI YUK",
                style: GoogleFonts.montserrat(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Card Login
            Positioned(
              bottom: 50,
              left: 50,
              right: 10,
              child: Card(
                color: Colors.black.withOpacity(0.3),
                elevation: 8.0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    // Judul Card
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Cari tempat ngopi, sekarang",
                        style: GoogleFonts.montserrat(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // Subtext
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Untuk menikmati semua fitur kami, anda perlu terhubung dahulu",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.montserrat(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    // TOMBOL LOGIN DENGAN ANIMASI
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 16,
                        right: 16,
                        bottom: 32,
                      ),
                      child: GestureDetector(
                        onTap: animateButton,
                        child: AnimatedScale(
                          scale: scale,
                          duration: const Duration(milliseconds: 120),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(14.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/logo_google.png",
                                    width: 30,
                                  ),
                                  const SizedBox(width: 30),
                                  Text(
                                    "Login Sekarang",
                                    style: GoogleFonts.montserrat(fontSize: 20),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
