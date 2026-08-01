import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:one_love/models/signup_data.dart';
import 'signup_five.dart';

class SignupFourPage extends StatefulWidget {
  const SignupFourPage({super.key, this.data});

  final SignupData? data;

  @override
  State<SignupFourPage> createState() => _SignupFourPageState();
}

class _SignupFourPageState extends State<SignupFourPage> {
  bool _isPaystack = true;
  final _amountController = TextEditingController(text: "250,000");

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _continue() {
    final data = widget.data ?? SignupData();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => SignupFivePage(data: data)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              _buildBackButton(),
              const SizedBox(height: 16),
              _buildStepIndicator(4, "FORM FEE"),
              const SizedBox(height: 8),
              _buildProgressBar(4),
              const SizedBox(height: 24),
              Text(
                "Pay the application form fee",
                style: GoogleFonts.bitter(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "A non-refundable ₦250,000 form fee is required to submit your application.",
                style: GoogleFonts.bitter(
                  fontSize: 13,
                  color: Colors.black54,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              _buildSegmentedToggle(),
              const SizedBox(height: 24),
              if (_isPaystack) _buildPaystackView() else _buildTransferView(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton() {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: const Center(
          child: Icon(Icons.arrow_back, size: 18, color: Colors.black54),
        ),
      ),
    );
  }

  Widget _buildStepIndicator(int step, String label) {
    return Text(
      "STEP $step of 5  ·  $label",
      style: GoogleFonts.bitter(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: const Color(0xFF8B2F2F),
        letterSpacing: 1,
      ),
    );
  }

  Widget _buildProgressBar(int currentStep) {
    return Row(
      children: List.generate(5, (index) {
        return Expanded(
          child: Container(
            height: 3,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: index < currentStep ? const Color(0xFF8B2F2F) : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildSegmentedToggle() {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _isPaystack = true),
              child: Container(
                decoration: BoxDecoration(
                  color: _isPaystack ? Colors.black87 : Colors.white,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Center(
                  child: Text(
                    "Pay with Paystack",
                    style: GoogleFonts.bitter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _isPaystack ? Colors.white : Colors.black54,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _isPaystack = false),
              child: Container(
                decoration: BoxDecoration(
                  color: _isPaystack ? Colors.white : Colors.black87,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Center(
                  child: Text(
                    "I'll Transfer Directly",
                    style: GoogleFonts.bitter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _isPaystack ? Colors.black54 : Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaystackView() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "AMOUNT DUE",
            style: GoogleFonts.bitter(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: Colors.white54,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "₦250,000",
            style: GoogleFonts.bitter(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Card or bank transfer, processed and verified instantly via Paystack",
            style: GoogleFonts.bitter(
              fontSize: 12,
              color: Colors.white60,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: _continue,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black87,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
              child: Text(
                "Pay Now",
                style: GoogleFonts.bitter(fontSize: 13, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransferView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFFDF0E0),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFE8C97A), width: 0.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Bank Transfer Details",
                style: GoogleFonts.bitter(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFFC68A28),
                ),
              ),
              const SizedBox(height: 8),
              _buildDetailRow("Account Name:", "One Love Int'l Noble Club"),
              _buildDetailRow("Account Number:", "0123456789"),
              _buildDetailRow("Bank:", "GTBank"),
              _buildDetailRow("Reference:", "Use your full name as narration"),
            ],
          ),
        ),
        const SizedBox(height: 20),
        _buildLabel("AMOUNT TRANSFERRED (₦)"),
        const SizedBox(height: 6),
        TextFormField(
          controller: _amountController,
          keyboardType: TextInputType.number,
          style: GoogleFonts.bitter(fontSize: 13),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFF8B2F2F), width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          ),
        ),
        const SizedBox(height: 16),
        _buildLabel("UPLOAD PROOF OF PAYMENT"),
        const SizedBox(height: 6),
        TextFormField(
          style: GoogleFonts.bitter(fontSize: 13),
          decoration: InputDecoration(
            hintText: "Attachment receipt or screenshot",
            hintStyle: GoogleFonts.bitter(color: Colors.black26, fontSize: 13),
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFF8B2F2F), width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Your application won't be tabled at the General Assembly until this is verified by the Financial Secretary.",
          style: GoogleFonts.bitter(fontSize: 11, color: Colors.black45, height: 1.4),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            onPressed: _continue,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF8B2F2F),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              elevation: 0,
            ),
            child: Text(
              "Submit proof of Payment",
              style: GoogleFonts.bitter(fontSize: 14, fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        "$label $value",
        style: GoogleFonts.bitter(fontSize: 12, color: Colors.black87, height: 1.5),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.black45, letterSpacing: 1.5),
    );
  }
}
