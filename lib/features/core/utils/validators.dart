class Validators {
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }
  
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    
    return null;
  }
  
  static String? validateMobile(String? value) {
    if (value == null || value.isEmpty) {
      return 'Mobile number is required';
    }
    
    final mobileRegex = RegExp(r'^[0-9]{10}$');
    
    if (!mobileRegex.hasMatch(value)) {
      return 'Please enter a valid 10-digit mobile number';
    }
    
    return null;
  }
  
  static String? validateAge(String? value) {
    if (value == null || value.isEmpty) {
      return 'Age is required';
    }
    
    final age = int.tryParse(value);
    
    if (age == null) {
      return 'Please enter a valid number';
    }
    
    if (age < 1 || age > 120) {
      return 'Please enter a valid age (1-120)';
    }
    
    return null;
  }
  
  static String? validateIDNumber(String? value, String idProofType) {
    if (value == null || value.isEmpty) {
      return 'ID Number is required';
    }
    
    // Different validation for different ID types
    switch (idProofType) {
      case 'Aadhar':
        final aadharRegex = RegExp(r'^\d{12}$');
        if (!aadharRegex.hasMatch(value)) {
          return 'Aadhar must be 12 digits';
        }
        break;
        
      case 'Passport':
        final passportRegex = RegExp(r'^[A-Z][0-9]{7}$');
        if (!passportRegex.hasMatch(value)) {
          return 'Invalid passport format';
        }
        break;
        
      case 'Driving License':
        if (value.length < 5) {
          return 'Invalid driving license number';
        }
        break;
        
      case 'Voter ID':
        final voterIdRegex = RegExp(r'^[A-Z]{3}[0-9]{7}$');
        if (!voterIdRegex.hasMatch(value)) {
          return 'Invalid voter ID format';
        }
        break;
        
      case 'PAN Card':
        final panRegex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$');
        if (!panRegex.hasMatch(value)) {
          return 'Invalid PAN card format';
        }
        break;
    }
    
    return null;
  }
  
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }
    
    final nameRegex = RegExp(r'^[a-zA-Z\s]+$');
    
    if (!nameRegex.hasMatch(value)) {
      return 'Name should contain only letters and spaces';
    }
    
    if (value.length < 2) {
      return 'Name must be at least 2 characters';
    }
    
    return null;
  }
  
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter';
    }
    
    if (!value.contains(RegExp(r'[a-z]'))) {
      return 'Password must contain at least one lowercase letter';
    }
    
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number';
    }
    
    return null;
  }
}