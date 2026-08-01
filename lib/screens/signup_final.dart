import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignupFinalPage extends StatelessWidget {
  const SignupFinalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 40),
              _buildSuccessBanner(),
              const SizedBox(height: 32),
              _buildHeader(),
              const SizedBox(height: 8),
              _buildSubheader(),
              const SizedBox(height: 32),
              _buildTimeline(),
              const SizedBox(height: 32),
              _buildBackButton(context),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F0EB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE8C97A), width: 1),
      ),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: Color(0xFFD4796A),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text("🎉", style: TextStyle(fontSize: 20)),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            "Application Submitted",
            style: GoogleFonts.bitter(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "Reference OLC-APP-2712 · Awaiting guarantor confirmation and General Assembly review.",
            textAlign: TextAlign.center,
            style: GoogleFonts.bitter(
              fontSize: 12,
              color: Colors.black54,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Text(
      "Review your application",
      style: GoogleFonts.bitter(
        fontSize: 24,
        fontWeight: FontWeight.w800,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildSubheader() {
    return Text(
      "Confirm your details before submitting to the General Assembly.",
      style: GoogleFonts.bitter(
        fontSize: 13,
        color: Colors.black54,
        height: 1.5,
      ),
    );
  }

  Widget _buildTimeline() {
    return Column(
      children: [
        _buildTimelineItem(
          step: 1,
          title: "Application received",
          subtitle: "23 Jul 2026",
          status: _TimelineStatus.completed,
        ),
        _buildTimelineItem(
          step: 2,
          title: "Guarantor confirmation",
          subtitle: "Fidelis Dike · pending",
          status: _TimelineStatus.pending,
        ),
        _buildTimelineItem(
          step: 3,
          title: "General Assembly review",
          subtitle: "2/3 majority vote, next meeting",
          status: _TimelineStatus.upcoming,
        ),
        _buildTimelineItem(
          step: 4,
          title: "Outcome & registration fees",
          subtitle: "Notified either way",
          status: _TimelineStatus.upcoming,
          isLast: true,
        ),
      ],
    );
  }

  Widget _buildTimelineItem({
    required int step,
    required String title,
    required String subtitle,
    required _TimelineStatus status,
    bool isLast = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            _buildStepCircle(step, status),
            if (!isLast)
              Container(
                width: 2,
                height: 40,
                color: status == _TimelineStatus.completed
                    ? const Color(0xFF8B2F2F)
                    : Colors.grey.shade300,
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.bitter(
                    fontSize: 14,
                    fontWeight: status == _TimelineStatus.completed
                        ? FontWeight.w700
                        : FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: GoogleFonts.bitter(
                    fontSize: 12,
                    color: status == _TimelineStatus.completed
                        ? Colors.black87
                        : Colors.black45,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStepCircle(int step, _TimelineStatus status) {
    if (status == _TimelineStatus.completed) {
      return Container(
        width: 28,
        height: 28,
        decoration: const BoxDecoration(
          color: Color(0xFF4CAF50),
          shape: BoxShape.circle,
        ),
        child: const Center(
          child: Icon(Icons.check, size: 16, color: Colors.white),
        ),
      );
    }

    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(
          color: status == _TimelineStatus.pending
              ? const Color(0xFF8B2F2F)
              : Colors.grey.shade300,
          width: 1.5,
        ),
      ),
      child: Center(
        child: Text(
          "$step",
          style: GoogleFonts.bitter(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: status == _TimelineStatus.pending
                ? const Color(0xFF8B2F2F)
                : Colors.black45,
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton(
        onPressed: () {
          Navigator.of(context).popUntil((route) => route.isFirst);
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.black87,
          side: BorderSide(color: Colors.grey.shade300),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          "Back to Start",
          style: GoogleFonts.bitter(fontSize: 14, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

enum _TimelineStatus { completed, pending, upcoming }
