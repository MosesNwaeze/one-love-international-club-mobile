import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_page.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: const Color(0xFFF5F0EB),
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F0EB),
        body: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildHeroSection(context),
                    _buildBottomSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return Container(
      color: const Color(0xFFF5F0EB),
      padding: EdgeInsets.fromLTRB(20, topPadding + 8, 20, 14),
      child: Row(
        children: [
          _buildLogoAsset(40),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "One Love Int'l",
                  style: GoogleFonts.bitter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  "CLUB",
                  style: GoogleFonts.bitter(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Colors.black54,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.menu, size: 22),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildLogoAsset(double size) {
    return ClipOval(
      child: Image.asset(
        'asset/red_one_love_logo.png',
        width: size,
        height: size,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.black,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFFC62828),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                "Est. Nigeria · 12 Chapters",
                style: GoogleFonts.bitter(
                  fontSize: 11,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            "Community,\nbusiness,",
            style: GoogleFonts.bitter(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            "bound by one love.",
            style: GoogleFonts.bitter(
              fontSize: 20,
              fontWeight: FontWeight.w400,
              fontStyle: FontStyle.italic,
              color: Colors.white,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "The digital home of our physical values: unity, professional excellence, and mutual welfare - carried through a searchable business network, seminar archive, and transparent welfare pipeline.",
            style: GoogleFonts.bitter(
              fontSize: 13,
              color: Colors.white70,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8B2F2F),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              child: Text(
                "Apply to Join",
                style: GoogleFonts.bitter(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              "See how it works",
              style: GoogleFonts.bitter(
                fontSize: 13,
                color: Colors.white,
                decoration: TextDecoration.underline,
                decorationColor: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Center(child: _buildWhiteLogo(80)),
          const SizedBox(height: 20),
          Container(height: 1, color: Colors.white24),
          const SizedBox(height: 12),
          _buildCitiesMarquee(),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildWhiteLogo(double size) {
    return SizedBox(
      width: size,
      height: size,
      child: Image.asset(
        'asset/onelove_logo.png',
        width: size,
        height: size,
        color: Colors.white,
        colorBlendMode: BlendMode.srcIn,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildCitiesMarquee() {
    final cities = [
      "Lagos",
      "Port Harcourt",
      "Kano",
      "Enugu",
      "Abuja",
      "Ibadan",
      "Kaduna",
    ];

    return SizedBox(
      height: 28,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: cities.length,
        separatorBuilder: (context, index) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Center(
            child: Container(
              width: 16,
              height: 2,
              color: const Color(0xFF8B2F2F),
            ),
          ),
        ),
        itemBuilder: (context, index) {
          return Center(
            child: Text(
              cities[index],
              style: GoogleFonts.bitter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF3A3A3A),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomSection() {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF5F0EB),
      padding: const EdgeInsets.all(20),
      child: RichText(
        text: TextSpan(
          style: GoogleFonts.bitter(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
            height: 1.5,
          ),
          children: [
            const TextSpan(text: "We exist to bind "),
            TextSpan(
              text: "community unity",
              style: TextStyle(color: Color(0xFFC62828)),
            ),
            const TextSpan(text: ", "),
            TextSpan(
              text: "business prosperity",
              style: TextStyle(color: Color(0xFFC62828)),
            ),
            const TextSpan(text: ", and "),
            TextSpan(
              text: "mutual welfare",
              style: TextStyle(color: Color(0xFFC62828)),
            ),
            const TextSpan(
              text:
                  " into one operational framework — building networks that strengthen individuals, families, and enterprises across Nigeria and beyond.",
            ),
          ],
        ),
      ),
    );
  }
}
