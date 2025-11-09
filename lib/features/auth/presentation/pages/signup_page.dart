import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import '../bloc/auth_bloc.dart';
import '../../domain/entities/user.dart';
import '../../../../app/routes.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({Key? key}) : super(key: key);

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  // DEVELOPMENT MODE - Set to false to enable OTP verification
  static const bool SKIP_OTP_VERIFICATION = true;

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _otpController = TextEditingController();

  UserType _selectedUserType = UserType.client;
  bool _isOtpSent = false;
  bool _isPhoneVerified = false;
  String? _verifiedPhoneNumber;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _sendOtp() {
    final phoneNumber = _phoneController.text.trim();
    if (phoneNumber.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter phone number')),
      );
      return;
    }

    // Validate phone number format (basic validation)
    if (!_isValidPhoneNumber(phoneNumber)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid phone number (e.g., +201234567890)')),
      );
      return;
    }

    if (SKIP_OTP_VERIFICATION) {
      // Development mode - skip OTP verification
      setState(() {
        _isPhoneVerified = true;
        _verifiedPhoneNumber = phoneNumber;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Development Mode: Phone verification skipped'),
          backgroundColor: Colors.orange,
        ),
      );
    } else {
      // Production mode - send OTP
      context.read<AuthBloc>().add(SendOtpEvent(phoneNumber));
    }
  }

  void _verifyOtp() {
    final otp = _otpController.text.trim();
    if (otp.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter OTP code')),
      );
      return;
    }

    context.read<AuthBloc>().add(VerifyOtpEvent(_phoneController.text.trim(), otp));
  }

  void _signup() {
    if (!_isPhoneVerified && !SKIP_OTP_VERIFICATION) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please verify your phone number first')),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
            SignupEvent(
              _phoneController.text.trim(),
              _emailController.text.trim(),
              _passwordController.text,
              _nameController.text.trim(),
              _selectedUserType,
            ),
          );
    }
  }

  bool _isValidPhoneNumber(String phone) {
    // Basic phone validation - starts with + and has 10-15 digits
    final phoneRegex = RegExp(r'^\+?[1-9]\d{9,14}$');
    return phoneRegex.hasMatch(phone);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up'),
        backgroundColor: Colors.transparent,
      ),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            Navigator.pushReplacementNamed(context, Routes.mainNavigation);
          } else if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
          } else if (state is OtpSent) {
            setState(() {
              _isOtpSent = true;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('OTP sent to ${state.phoneNumber}'),
                backgroundColor: Colors.green,
              ),
            );
          } else if (state is OtpVerified) {
            setState(() {
              _isPhoneVerified = true;
              _verifiedPhoneNumber = state.phoneNumber;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Phone number verified successfully!'),
                backgroundColor: Colors.green,
              ),
            );
          } else if (state is OtpVerificationFailed) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 40),
                    const Text(
                      'Create Account',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      SKIP_OTP_VERIFICATION
                          ? 'Sign up to get started (Dev Mode)'
                          : 'Sign up to get started',
                      style: TextStyle(
                        fontSize: 16,
                        color: SKIP_OTP_VERIFICATION ? Colors.orange : Colors.grey,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 40),

                    // Full Name Field
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Full Name',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.person_outlined),
                      ),
                      validator: (value) =>
                          value?.isEmpty ?? true ? 'Full name is required' : null,
                    ),
                    const SizedBox(height: 16),

                    // Phone Number Field with Verification
                    TextFormField(
                      controller: _phoneController,
                      decoration: InputDecoration(
                        labelText: 'Phone Number',
                        hintText: '+201234567890',
                        border: const OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.phone_outlined),
                        suffixIcon: _isPhoneVerified
                            ? const Icon(Icons.check_circle, color: Colors.green)
                            : IconButton(
                                icon: const Icon(Icons.send),
                                onPressed: _sendOtp,
                                tooltip: 'Send OTP',
                              ),
                      ),
                      keyboardType: TextInputType.phone,
                      enabled: !_isPhoneVerified,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9+]')),
                      ],
                      validator: (value) {
                        if (value?.isEmpty ?? true) return 'Phone number is required';
                        if (!_isValidPhoneNumber(value!)) {
                          return 'Invalid phone number format';
                        }
                        return null;
                      },
                    ),

                    // OTP Field (shown only when OTP is sent and not in dev mode)
                    if (_isOtpSent && !SKIP_OTP_VERIFICATION && !_isPhoneVerified) ...[
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _otpController,
                        decoration: InputDecoration(
                          labelText: 'Enter OTP Code',
                          border: const OutlineInputBorder(),
                          prefixIcon: const Icon(Icons.lock_outlined),
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.check),
                            onPressed: _verifyOtp,
                            tooltip: 'Verify OTP',
                          ),
                        ),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(6),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton.icon(
                        onPressed: _verifyOtp,
                        icon: const Icon(Icons.verified_user),
                        label: const Text('Verify OTP'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                        ),
                      ),
                      TextButton(
                        onPressed: _sendOtp,
                        child: const Text('Resend OTP'),
                      ),
                    ],

                    // Phone verification indicator
                    if (_isPhoneVerified)
                      Container(
                        margin: const EdgeInsets.only(top: 8),
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.check_circle, color: Colors.green, size: 20),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                SKIP_OTP_VERIFICATION
                                    ? 'Phone verification skipped (Dev Mode)'
                                    : 'Phone verified: $_verifiedPhoneNumber',
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 16),

                    // Email Field
                    TextFormField(
                      controller: _emailController,
                      decoration: const InputDecoration(
                        labelText: 'Email (Optional)',
                        hintText: 'your.email@example.com',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value != null && value.isNotEmpty && !value.contains('@')) {
                          return 'Invalid email format';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Password Field
                    TextFormField(
                      controller: _passwordController,
                      decoration: const InputDecoration(
                        labelText: 'Password',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.lock_outlined),
                      ),
                      obscureText: true,
                      validator: (value) {
                        if (value?.isEmpty ?? true) return 'Password is required';
                        if (value!.length < 6) return 'Password must be at least 6 characters';
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // User Type Dropdown
                    DropdownButtonFormField<UserType>(
                      value: _selectedUserType,
                      decoration: const InputDecoration(
                        labelText: 'I am a',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.work_outlined),
                      ),
                      isExpanded: true,
                      items: const [
                        DropdownMenuItem(
                          value: UserType.client,
                          child: Text('Client (Need services)', overflow: TextOverflow.ellipsis),
                        ),
                        DropdownMenuItem(
                          value: UserType.handyman,
                          child: Text('Handyman (Provide services)', overflow: TextOverflow.ellipsis),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedUserType = value!;
                        });
                      },
                    ),
                    const SizedBox(height: 24),

                    // Sign Up Button
                    ElevatedButton(
                      onPressed: _signup,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Sign Up', style: TextStyle(fontSize: 16)),
                    ),
                    const SizedBox(height: 16),

                    // Login Link
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, Routes.login);
                      },
                      child: const Text('Already have an account? Login'),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
