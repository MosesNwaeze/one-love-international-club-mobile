import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:one_love/models/signup_data.dart';
import 'package:one_love/services/api_service.dart';
import 'login_page.dart';

class SignupFivePage extends StatefulWidget {
  const SignupFivePage({super.key, this.data});

  final SignupData? data;

  @override
  State<SignupFivePage> createState() => _SignupFivePageState();
}

class _SignupFivePageState extends State<SignupFivePage> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isSubmitting = true);
      try {
        final data = widget.data ?? SignupData();
        final payload = data.toRegisterPayload(password: _passwordController.text.trim());
        final response = await ApiService.register(payload);
        if (!mounted) return;
        setState(() => _isSubmitting = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response['message'] ?? 'Application submitted successfully'),
            backgroundColor: const Color(0xFF8B2F2F),
          ),
        );
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const LoginPage()),
          (route) => false,
        );
      } catch (e) {
        if (!mounted) return;
        setState(() => _isSubmitting = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Submission failed: $e'),
            backgroundColor: const Color(0xFFC62828),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data ?? SignupData();
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                _buildBackButton(context),
                const SizedBox(height: 16),
                _buildStepIndicator(5, "REVIEW & SUBMIT"),
                const SizedBox(height: 8),
                _buildProgressBar(5),
                const SizedBox(height: 24),
                Text(
                  "Review your application",
                  style: GoogleFonts.bitter(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Confirm your details before submitting to the General Assembly.",
                  style: GoogleFonts.bitter(
                    fontSize: 13,
                    color: Colors.black54,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                _buildReviewCard(data),
                const SizedBox(height: 20),
                _buildInfoBox(),
                const SizedBox(height: 24),
                _buildLabel("SET A PASSWORD"),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Password is required";
                    }
                    if (value.length < 6) {
                      return "At least 6 characters";
                    }
                    return null;
                  },
                  style: GoogleFonts.bitter(fontSize: 13),
                  decoration: InputDecoration(
                    hintText: "Used to sign in to your account",
                    hintStyle: GoogleFonts.bitter(color: Colors.black26, fontSize: 13),
                    filled: true,
                    fillColor: Colors.white,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                        color: Colors.black38,
                        size: 20,
                      ),
                      onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                    ),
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
                const SizedBox(height: 32),
                _buildSubmitButton(),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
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

  Widget _buildReviewCard(SignupData data) {
    final name = [data.firstName, data.lastName, data.otherName].where((s) => s.isNotEmpty).join(' ');
    final fullName = name.isNotEmpty ? name : "Nonso Aginwa";
    final guarantor = data.guarantor.isNotEmpty ? data.guarantor : "Fidelis Dike";
    final occupation = data.occupation.isNotEmpty ? data.occupation : "Interior Design";
    final letter = data.letterOfUndertaking.isNotEmpty ? "Written" : "Not written";
    final fee = data.registrationFeeUrl.isNotEmpty ? "₦250,000 - Paid" : "₦250,000 - Pending";

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          _buildReviewRow("Name", fullName),
          _buildReviewRow("Guarantor", guarantor),
          _buildReviewRow("Occupation", occupation),
          _buildReviewRow("Undertaking", letter),
          _buildReviewRow("Form Fee", fee),
        ],
      ),
    );
  }

  Widget _buildReviewRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.bitter(fontSize: 13, color: Colors.black54),
          ),
          Text(
            value,
            style: GoogleFonts.bitter(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFDF0E0),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE8C97A), width: 0.5),
      ),
      child: RichText(
        text: TextSpan(
          style: GoogleFonts.bitter(fontSize: 12, color: Colors.black87, height: 1.5),
          children: [
            TextSpan(
              text: "If accepted: ",
              style: TextStyle(fontWeight: FontWeight.w700, color: const Color(0xFFC68A28)),
            ),
            const TextSpan(
              text: "₦5,000,000 registration plus a ₦250,000 drinks fee (non-refundable) become due, requested only after General Assembly approval.",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.bitter(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        color: Colors.black45,
        letterSpacing: 1.5,
      ),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: _isSubmitting ? null : _submit,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF8B2F2F),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0,
        ),
        child: _isSubmitting
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Colors.white,
                ),
              )
            : Text(
                "Submit Application",
                style: GoogleFonts.bitter(fontSize: 14, fontWeight: FontWeight.w700),
              ),
      ),
    );
  }
}
