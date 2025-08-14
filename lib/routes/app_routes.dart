import 'package:get/get.dart';

// COMMON SCREENS
import '../common/common_about_us_screen.dart';
import '../common/common_change_password_screen.dart';
import '../common/common_help_support_screen.dart';
import '../common/common_language_selection_screen.dart';
import '../common/common_notification_screen.dart';
import '../common/common_privacy_policy_screen.dart';
import '../common/common_splash_screen.dart';
import '../common/common_terms_conditions_screen.dart';
import '../common/common_role_selection_screen.dart';
import '../common/common_login_selection_screen.dart';
import '../common/common_otp_verification_screen.dart';
import '../common/common_language_support_logic.dart';
import '../common/common_mobile_login_screen.dart';
import '../common/common_email_login_screen.dart';
import '../common/common_contact_us_screen.dart';
import '../common/common_welcome_screen.dart';

// CUSTOMER SCREENS
import '../customer/customer_account_screen.dart';
import '../customer/customer_booking_confirmation_screen.dart';
import '../customer/customer_booking_summary_screen.dart';
import '../customer/customer_home_screen.dart';
import '../customer/customer_salon_details_screen.dart';
import '../customer/customer_time_slot_screen.dart';
import '../customer/customer_review_screen.dart';
import '../customer/customer_my_bookings_screen.dart';

// OWNER SCREENS
import '../owner/owner_account_screen.dart';
import '../owner/owner_add_edit_services.dart';
import '../owner/owner_add_employee.dart';
import '../owner/owner_add_timing.dart';
import '../owner/owner_booking_details_screen.dart';
import '../owner/owner_booking_requests_screen.dart';
import '../owner/owner_booking_history_screen.dart';
import '../owner/owner_dashboard_screen.dart';
import '../owner/owner_edit_employee.dart';
import '../owner/owner_edit_timing_screen.dart';
import '../owner/owner_employee_list.dart';
import '../owner/owner_my_customers.dart';
import '../owner/owner_my_earnings_screen.dart';
import '../owner/owner_payment_screen.dart';
import '../owner/owner_schedule_screen.dart';
import '../owner/owner_appointments_screen.dart';

class AppRoutes {
  static final routes = [
    // COMMON
    GetPage(name: '/splash', page: () => const SplashScreen()),
    GetPage(name: '/language', page: () => const CommonLanguageSelectionScreen()),
    GetPage(name: '/about', page: () => const AboutUsScreen()),
    GetPage(
      name: '/change-password',
      page: () => CommonChangePasswordScreen(
        onChangePassword: (oldPassword, newPassword) {
          print("Password changed from $oldPassword to $newPassword");
        },
      ),
    ),
    GetPage(name: '/help-support', page: () => const HelpSupportScreen()),
    GetPage(name: '/notification', page: () => const CommonNotificationScreen()),
    GetPage(name: '/privacy', page: () => const PrivacyPolicyScreen()),
    GetPage(name: '/terms', page: () => const TermsAndConditionsScreen()),
    GetPage(name: '/contact-us', page: () => const CommonContactUsScreen()),

    // LOGIN & ROLE
    GetPage(name: '/c/role-selection', page: () => const RoleSelectionScreen()),
    GetPage(name: '/login', page: () => const CommonLoginSelectionScreen()),
    GetPage(name: '/login/mobile', page: () => const MobileLoginScreen()),
    GetPage(name: '/login/email', page: () => const EmailLoginScreen()),
    GetPage(name: '/c/otp', page: () => const CommonOtpVerificationScreen()),

    // CUSTOMER ROUTES
    GetPage(name: '/c/home', page: () => const CustomerHomeScreen()),
    GetPage(name: '/c/account', page: () => const CustomerAccountScreen()),
    GetPage(name: '/c/my-bookings', page: () => const CustomerMyBookingsScreen()),
    GetPage(
      name: '/c/booking-confirmation',
      page: () => CustomerBookingConfirmationScreen(
        salonName: '',
        serviceName: '',
        price: '',
        selectedDate: DateTime.now(),
        selectedTime: '',
      ),
    ),
    GetPage(
      name: '/c/booking-summary',
      page: () => CustomerBookingSummaryScreen(
        salonName: '',
        serviceName: '',
        price: '',
        selectedDate: DateTime.now(),
        selectedTime: '',
      ),
    ),
    GetPage(
      name: '/c/salon-details',
      page: () => const CustomerSalonDetailsScreen(
        salonName: '',
        salonAddress: '',
      ),
    ),
    GetPage(
      name: '/c/select-slot',
      page: () => const CustomerTimeSlotScreen(
        serviceName: '',
        salonName: '',
        price: '',
      ),
    ),
    GetPage(name: '/welcome', page: () => const CommonWelcomeScreen()),
    GetPage(
      name: '/c/review',
      page: () => const CustomerReviewScreen(
        bookingId: '',
        salonName: '',
      ),
    ),

    // OWNER ROUTES
    GetPage(name: '/o/dashboard', page: () => const OwnerDashboardScreen()),
    GetPage(name: '/o/account', page: () => const OwnerAccountScreen()),
    GetPage(name: '/o/bookings', page: () => const OwnerBookingRequestsScreen()),
    GetPage(name: '/o/appointments', page: () => const OwnerAppointmentsScreen()),
    GetPage(name: '/o/history', page: () => const OwnerBookingHistoryScreen()),
    GetPage(name: '/o/add-edit-service', page: () => const AddEditServicesScreen()),
    GetPage(name: '/o/add-employee', page: () => const OwnerAddEmployeeScreen()),
    GetPage(name: '/o/add-timing', page: () => const OwnerAddTimingScreen()),
    GetPage(
      name: '/o/booking-details',
      page: () => OwnerBookingDetailsScreen(
        bookingId: '',
        customerName: '',
        date: '',
        service: '',
        time: '',
      ),
    ),
    GetPage(
      name: '/o/edit-employee',
      page: () => OwnerEditEmployeeScreen(
        employeeName: '',
        role: '',
      ),
    ),
    GetPage(name: '/o/edit-timing', page: () => const OwnerEditTimingScreen()),
    GetPage(name: '/o/employees', page: () => const OwnerEmployeeListScreen()),
    GetPage(name: '/o/my-customers', page: () => const MyCustomersScreen()),
    GetPage(name: '/o/earnings', page: () => const OwnerMyEarningsScreen()),
    GetPage(name: '/o/payment', page: () => const OwnerPaymentScreen()),
    GetPage(name: '/o/schedule', page: () => const OwnerScheduleScreen()),
  ];
}
