import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth_platform_interface/firebase_auth_platform_interface.dart';

class CommonOtpVerificationScreen extends StatefulWidget {
  const CommonOtpVerificationScreen({Key? key}) : super(key: key);

  @override
  _CommonOtpVerificationScreenState createState() => _CommonOtpVerificationScreenState();
}

class _CommonOtpVerificationScreenState extends State<CommonOtpVerificationScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final TextEditingController _otpController = TextEditingController();

  String _verificationId = '';
  bool _isLoading = false;
  String? _error;

  late String phoneNumber;
  late String role; // 'customer' or 'owner'
  late String redirectRoute;

  // For web: ConfirmationResult from web phone auth flow
  ConfirmationResult? confirmationResult;

  @override
  void initState() {
    super.initState();
    // Receive arguments passed from previous screen
    final args = Get.arguments as Map<String, dynamic>? ?? {};

    phoneNumber = args['mobile'] ?? '';
    role = args['role'] ?? 'customer';
    redirectRoute = args['redirectRoute'] ?? (role == 'customer' ? '/c/home' : '/o/dashboard');

    _verificationId = args['verificationId'] ?? '';
    confirmationResult = args['confirmationResult'];

    // Validation for required data, redirect back if missing
    if (!kIsWeb && _verificationId.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.snackbar('Error', 'Verification ID missing. Please request OTP again.');
        Get.back();
      });
    }
    if (kIsWeb && confirmationResult == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.snackbar('Error', 'ConfirmationResult missing for web. Please request OTP again.');
        Get.back();
      });
    }
  }

  // Verify OTP entered by user
  void _verifyOtp() async {
    final smsCode = _otpController.text.trim();
    if (smsCode.length != 6) {
      setState(() => _error = 'Please enter a valid 6-digit OTP');
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      if (kIsWeb) {
        if (confirmationResult == null) {
          setState(() {
            _error = 'Confirmation result missing. Please request OTP again.';
            _isLoading = false;
          });
          return;
        }
        // Web flow uses confirmationResult to confirm OTP
        await confirmationResult!.confirm(smsCode);
      } else {
        // Native flow uses verificationId and smsCode to create credential
        final credential = PhoneAuthProvider.credential(
          verificationId: _verificationId,
          smsCode: smsCode,
        );
        await _auth.signInWithCredential(credential);
      }
      _navigateAfterSuccess();
    } on FirebaseAuthException catch (e) {
      setState(() {
        _error = e.message;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  // Navigate to appropriate screen after successful login
  void _navigateAfterSuccess() {
    Get.offAllNamed(redirectRoute);
  }

  // Resend OTP (works on both web and native)
  void _resendOtp() async {
    if (phoneNumber.isEmpty) {
      Get.snackbar('Error', 'Phone number missing.');
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      if (kIsWeb) {
        // For web, get a new confirmationResult from signInWithPhoneNumber
        final newConfirmationResult = await _auth.signInWithPhoneNumber(
          phoneNumber,
          RecaptchaVerifier(
            auth: FirebaseAuthPlatform.instance,
            container: 'recaptcha-container',
            size: RecaptchaVerifierSize.normal,
            theme: RecaptchaVerifierTheme.light,
          ),
        );

        setState(() {
          confirmationResult = newConfirmationResult;
          _isLoading = false;
        });

        Get.snackbar('Success', 'OTP resent successfully');
      } else {
        // For native mobile, call verifyPhoneNumber again
        await _auth.verifyPhoneNumber(
          phoneNumber: phoneNumber,
          timeout: const Duration(seconds: 60),
          verificationCompleted: (PhoneAuthCredential credential) async {
            await _auth.signInWithCredential(credential);
            _navigateAfterSuccess();
          },
          verificationFailed: (FirebaseAuthException e) {
            setState(() {
              _error = e.message;
              _isLoading = false;
            });
          },
          codeSent: (String verificationId, int? resendToken) {
            setState(() {
              _verificationId = verificationId;
              _isLoading = false;
            });
            Get.snackbar('Success', 'OTP resent successfully');
          },
          codeAutoRetrievalTimeout: (String verificationId) {
            setState(() {
              _verificationId = verificationId;
              _isLoading = false;
            });
          },
        );
      }
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Verify OTP'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              'Enter the 6-digit code sent to $phoneNumber',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _otpController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: const InputDecoration(
                labelText: 'OTP',
                border: OutlineInputBorder(),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 10),
              Text(
                _error!,
                style: const TextStyle(color: Colors.red),
              ),
            ],
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isLoading ? null : _verifyOtp,
              child: _isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('Verify'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
            ),
            TextButton(
              onPressed: _isLoading ? null : _resendOtp,
              child: const Text('Resend OTP'),
            ),
            // For web, the recaptcha container must be present in your index.html
          ],
        ),
      ),
    );
  }
}
