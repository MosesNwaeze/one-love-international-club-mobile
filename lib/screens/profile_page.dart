import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilePage extends StatelessWidget {
  final VoidCallback? onBack;

  const ProfilePage({super.key, this.onBack});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          _buildHeader(context),
          const SizedBox(height: 20),
          Text("Member profile", style: GoogleFonts.bitter(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.black87)),
          const SizedBox(height: 8),
          Text("Standing, personal details, and ledger history – same record in both modes.", style: GoogleFonts.bitter(fontSize: 13, color: Colors.black54, height: 1.4)),
          const SizedBox(height: 24),
          _buildStandingSection(),
          const SizedBox(height: 28),
          _buildAboutSection(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: onBack ?? () => Navigator.pop(context),
          child: Image.asset('asset/red_one_love_logo.png', width: 40, height: 40),
        ),
        const Spacer(),
        Container(
          width: 36, height: 36,
          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.grey.shade300)),
          child: const Center(child: Icon(Icons.notifications_outlined, size: 18, color: Colors.black54)),
        ),
        const SizedBox(width: 10),
        Container(
          width: 36, height: 36,
          decoration: const BoxDecoration(color: Colors.black87, shape: BoxShape.circle),
          child: Center(child: Text("NA", style: GoogleFonts.bitter(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700))),
        ),
      ],
    );
  }

  Widget _buildStandingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("STANDING", style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.black45, letterSpacing: 1)),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildStatCard("22", "MEETINGS ATTENDED", Colors.black87),
            const SizedBox(width: 12),
            _buildStatCard("N210,000", "TOTAL DONATIONS", Colors.black87),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildStatCard("N0", "GRANTS", Colors.black87),
            const SizedBox(width: 12),
            _buildStatCard("0", "OPEN PENALTY", Colors.black87),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(String value, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: GoogleFonts.bitter(fontSize: 16, fontWeight: FontWeight.w800, color: color)),
            const SizedBox(height: 4),
            Text(label, style: GoogleFonts.bitter(fontSize: 9, color: Colors.black45, letterSpacing: 1)),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutSection() {
    final fields = [
      _ProfileField("FULL NAME", "Nonso Aginwa"),
      _ProfileField("TITLE", "Mr."),
      _ProfileField("EMAIL", "nonso@onelove.ng"),
      _ProfileField("DATE OF BIRTH", "12 Jan 1979"),
      _ProfileField("GENDER", "Male"),
      _ProfileField("MARITAL STATUS", "Married"),
      _ProfileField("OCCUPATION", "Business Consultant"),
      _ProfileField("CURRENT ADDRESS", "9 Kofo Abayomi Street, Victoria Island, Lagos"),
      _ProfileField("PERMANENT ADDRESS", "17 Awolowo Road, Ikoyi, Lagos"),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("ABOUT", style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.black45, letterSpacing: 1)),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
          child: Column(
            children: [
              for (int i = 0; i < fields.length; i++) ...[
                _buildFieldRow(fields[i]),
                if (i < fields.length - 1) Divider(height: 1, color: Colors.grey.shade200),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFieldRow(_ProfileField field) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            field.label,
            style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.black45, letterSpacing: 1),
          ),
          const Spacer(),
          SizedBox(
            width: 180,
            child: Text(
              field.value,
              textAlign: TextAlign.end,
              style: GoogleFonts.bitter(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileField {
  final String label;
  final String value;
  _ProfileField(this.label, this.value);
}
