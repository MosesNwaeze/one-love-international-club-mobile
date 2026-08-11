class Validators {
  static String? required(String? value, {String field = "This field"}) {
    if (value == null || value.trim().isEmpty) {
      return "$field is required";
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email is required";
    }
    final emailRegex = RegExp(r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$');
    if (!emailRegex.hasMatch(value.trim())) {
      return "Enter a valid email";
    }
    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Phone number is required";
    }
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 10 || digits.length > 15) {
      return "Enter a valid phone number";
    }
    return null;
  }

  static String? name(String? value, {String field = "Name"}) {
    if (value == null || value.trim().isEmpty) {
      return "$field is required";
    }
    if (value.trim().length < 2) {
      return "$field must be at least 2 characters";
    }
    return null;
  }

  static String? occupation(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Occupation is required";
    }
    return null;
  }

  static String? address(String? value, {String field = "Address"}) {
    if (value == null || value.trim().isEmpty) {
      return "$field is required";
    }
    if (value.trim().length < 5) {
      return "Enter a valid $field";
    }
    return null;
  }

  static String? date(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Date of birth is required";
    }
    final parsed = DateTime.tryParse(value.trim());
    if (parsed == null) {
      return "Select a valid date";
    }
    return null;
  }

  static String? letter(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Letter of application is required";
    }
    if (value.trim().length < 20) {
      return "Letter must be at least 20 characters";
    }
    return null;
  }

  static String? amount(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Amount is required";
    }
    final cleaned = value.replaceAll(',', '').replaceAll('₦', '').trim();
    final parsed = double.tryParse(cleaned);
    if (parsed == null || parsed <= 0) {
      return "Enter a valid amount";
    }
    return null;
  }

  static String? dropdown(String? value, {String field = "This field"}) {
    if (value == null || value.trim().isEmpty) {
      return "Select $field";
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }
    if (value.length < 6) {
      return "At least 6 characters";
    }
    if (!RegExp(r'[A-Za-z]').hasMatch(value)) {
      return "Include at least one letter";
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return "Include at least one number";
    }
    return null;
  }

  static String? proof(String? value) {
    if (value == null || value.isEmpty) {
      return "Upload proof of payment";
    }
    return null;
  }
}
