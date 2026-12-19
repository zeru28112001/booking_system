import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLanguageProvider extends ChangeNotifier {
  static const String _prefKey = 'app_language_code';

  String _languageCode = 'en';

  String get languageCode => _languageCode;
  bool get isMyanmar => _languageCode == 'my' || _languageCode == 'mm';

  AppLanguageProvider() {
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_prefKey);
      if (saved != null && saved.isNotEmpty) {
        _languageCode = saved;
        notifyListeners();
      }
    } catch (_) {}
  }

  Future<void> setLanguage(String code) async {
    if (code != 'en' && code != 'my' && code != 'mm') {
      code = code.toLowerCase().contains('myanmar') ? 'my' : 'en';
    }
    _languageCode = code;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefKey, code);
    } catch (_) {}
  }

  String translate(String key) {
    if (isMyanmar) {
      return _myanmarTranslations[key] ?? _englishTranslations[key] ?? key;
    }
    return _englishTranslations[key] ?? key;
  }

  static const Map<String, String> _englishTranslations = {
    // Customer Navigation Shell
    'nav_home': 'Home',
    'nav_bookings': 'Bookings',
    'nav_profile': 'Profile',

    // Provider Navigation Shell
    'provider_nav_dashboard': 'Dashboard',
    'provider_nav_bookings': 'Bookings',
    'provider_nav_services': 'Services',
    'provider_nav_staff': 'Staff',
    'provider_nav_profile': 'Shop Profile',

    // Customer Profile Screen
    'my_profile': 'My Profile',
    'edit_profile': 'Edit Profile',
    'edit_profile_desc': 'Update your name & email',
    'my_bookings': 'My Bookings',
    'my_bookings_desc': 'View upcoming and past appointments',
    'settings': 'Settings',
    'settings_desc': 'Language, notifications & app preferences',
    'logout': 'Logout',
    'logout_desc': 'Sign out of your account',
    'confirm_logout_title': 'Logout Confirmation',
    'confirm_logout_msg': 'Are you sure you want to sign out?',
    'save_changes': 'Save Changes',

    // Settings Screen
    'preferences': 'Preferences',
    'push_notifications': 'Push Notifications',
    'push_notif_desc': 'Receive booking updates & reminders',
    'language': 'Language',
    'about_legal': 'About & Legal',
    'privacy_policy': 'Privacy Policy',
    'terms_of_service': 'Terms of Service',
    'app_version': 'App Version',
    'choose_language': 'Choose Language',
    'english': 'English',
    'myanmar': 'Myanmar (မြန်မာ)',
    'cancel': 'Cancel',
    'turn_off': 'Turn Off',
    'confirm_turn_off_title': 'Turn Off Push Notifications?',
    'confirm_turn_off_msg': 'If you turn off push notifications, you may miss critical booking updates, provider arrival alerts, and status reminders.',

    // Home Screen
    'home_title': 'Find Services Near You',
    'search_hint': 'Search services, providers...',
    'explore_categories': 'Explore Categories',
    'top_providers': 'Top Rated Providers',
    'all_providers': 'All Service Providers',
    'view_all': 'View All',
    'no_providers_found': 'No service providers found.',
    'rating': 'Rating',

    // Bookings Screen
    'bookings_title': 'My Appointments',
    'tab_all': 'All',
    'tab_pending': 'Pending',
    'tab_confirmed': 'Confirmed',
    'tab_completed': 'Completed',
    'tab_cancelled': 'Cancelled',
    'no_bookings_found': 'No bookings found.',
    'booking_status': 'Status',
    'date_time': 'Date & Time',
    'service_name': 'Service',
    'total_price': 'Total Price',
    'view_details': 'View Details',
    'book_again': 'Book Again',

    // Provider Detail & Portal Screen
    'book_now': 'Book Now',
    'services': 'Services',
    'reviews': 'Reviews',
    'about': 'About',
    'address': 'Address',
    'working_hours': 'Working Hours',
    'staff': 'Staff',
    'duration': 'Duration',
    'price': 'Price',

    // Provider Portal Specific
    'provider_profile_title': 'Provider Profile',
    'edit_shop_profile': 'Edit Shop Profile',
    'store_status': 'Store Status',
    'status_available': 'Available for new customer bookings',
    'status_busy': 'Currently set to Busy / Offline',
    'business_setup': 'Business Setup',
    'weekly_schedule': 'Weekly Working Hours',
    'schedule_desc': 'Set open days, start & end times',
    'payment_methods': 'Manage Payment Methods',
    'payment_desc':
        'Configure accepted payment options (Cash, Mobile Wallet, Bank QR)',
    'earnings_insights': 'Earnings & Booking Insights',
    'earnings_desc': 'View payout history and daily revenue',
    'edit_description': 'Edit Business Description',
    'account': 'Account',
    'logout_provider': 'Logout Provider Account',
    'dashboard_overview': 'Dashboard Overview',
    'todays_bookings': "Today's Appointments",
    'total_revenue': 'Total Earnings',
    'pending_approvals': 'Pending Requests',
    'manage_services': 'Manage Services',
    'manage_staff': 'Manage Staff',

    // Additional Provider Keys
    'provider_dashboard_title': 'Provider Dashboard',
    'provider_bookings_title': 'Provider Bookings',
    'provider_services_title': 'Manage Services',
    'provider_staff_title': 'Manage Staff',
    'weekly_schedule_title': 'Weekly Working Hours',
    'payment_methods_title': 'Payment Methods',
    'earnings_title': 'Earnings & Payments',
    'payment_history': 'Payment History',
    'accept': 'Accept',
    'reject': 'Reject',
    'tab_accepted': 'Accepted',
    'tab_in_progress': 'In Progress',
    'tab_no_show': 'No-Show',
    'add_service': 'Add Service',
    'add_staff': 'Add Staff',
    'service_groups': 'Manage Service Groups',
    'service_mode_options': 'Service Mode Options (Requires Admin Review)',
    'storefront_shop_mode': 'Storefront / Salon Shop',
    'storefront_shop_desc': 'In-shop bookings with staff options',
    'home_service_mode': 'Home / On-Site Service',
    'home_service_desc': 'Travel to customer location/home',
    'change_pending_admin': 'Change Request Pending Admin Approval',
    'change_pending_desc': 'Your requested service mode / profile updates are currently under review by an Administrator.',
    'pick_location_map': 'Pick Location on Map',
    'submit_to_admin': 'Submit to Admin',
    'confirm_status_change': 'Confirm Status Change',
    'save_schedule': 'Save Weekly Schedule',
    'schedule_hint': 'Set your business open days and working hours for each day of the week.',
    'off_day': 'OFF DAY',
    'active_status': 'Active',
    'day_off_break': 'Day Off or Break',
    'no_pending_requests': 'No pending requests',
    'all_pending_processed':
        'All customer booking requests have been processed.',
    'tap_to_manage': 'Tap to manage',

    // Auth
    'welcome_back': 'Welcome back!',
    'sign_in_subtitle': 'Sign in to book local services',
    'phone_number': 'Phone Number',
    'phone_hint': 'e.g. 09123456789',
    'password': 'Password',
    'enter_password': 'Enter your password',
    'login': 'Login',
    'login_via_otp': 'Login via SMS OTP',
    'dont_have_account': "Don't have an account? ",
    'register': 'Register',
    'phone_required': 'Phone number is required',
    'phone_invalid': 'Enter a valid phone number',
    'password_required': 'Password is required',
    'password_min': 'Password must be at least 6 characters',
    'create_account': 'Create account',
    'join_subtitle': "Join Zeru' Booking and find services near you",
    'full_name': 'Full Name',
    'full_name_hint': 'Enter your full name',
    'confirm_password': 'Confirm Password',
    'confirm_password_hint': 'Re-enter your password',
    'already_have_account': 'Already have an account? ',
    'name_required': 'Full name is required',
    'name_min': 'Name must be at least 2 characters',
    'passwords_not_match': 'Passwords do not match',

    // Common
    'retry': 'Retry',
    'go_back': 'Go back',
    'close': 'Close',
    'save': 'Save',
    'delete': 'Delete',
    'edit': 'Edit',
    'confirm': 'Confirm',
    'continue': 'Continue',
    'yes': 'Yes',
    'no': 'No',
    'loading': 'Loading...',

    // Booking detail/flow
    'booking_details': 'Booking Details',
    'booking_id': 'Booking ID',
    'provider': 'Provider',
    'date': 'Date',
    'time': 'Time',
    'notes': 'Notes',
    'payment_method': 'Payment Method',
    'cancel_booking': 'Cancel Booking',
    'reschedule': 'Reschedule',
    'write_review': 'Write a Review',
    'booking_confirmed': 'Booking Confirmed',
    'booking_confirmed_msg': 'Your booking has been placed successfully.',
    'back_to_home': 'Back to Home',
    'view_my_bookings': 'View My Bookings',
    'select_service': 'Select Service',
    'select_staff': 'Select Staff',
    'select_date_time': 'Select Date & Time',
    'confirm_booking': 'Confirm Booking',
    'any_staff': 'Any Staff',
    'no_staff_available': 'No staff available',
    'available_slots': 'Available Slots',
    'no_slots': 'No available slots for this day',
    'morning': 'Morning',
    'afternoon': 'Afternoon',
    'evening': 'Evening',

    // Provider
    'provider_not_found': 'Provider not found',
    'provider_removed': 'This provider may have been removed.',
    'service_categories': 'Service Categories',
    'no_services': 'No services available',
    'book_service': 'Book Service',
    'location': 'Location',
    'contact': 'Contact',

    // Notifications
    'notifications': 'Notifications',
    'no_notifications': 'No notifications yet',
    'mark_all_read': 'Mark all as read',

    // Legal / misc
    'privacy_policy_title': 'Privacy Policy',
    'terms_title': 'Terms of Service',
    'maintenance_title': 'Under Maintenance',
    'maintenance_msg': 'We are currently performing maintenance. Please try again later.',

    // Phone auth
    'verify_otp_code': 'Verify OTP Code',
    'phone_verification': 'Phone Verification',
    'otp_sent_to': 'Enter the 6-digit verification code sent to',
    'we_will_send_otp': 'We will send a 6-digit SMS OTP verification code to log in securely.',
    'send_otp': 'Send OTP',
    'verify_and_login': 'Verify & Login',
    'resend_code': 'Resend Code',
    'resend_in': 'Resend in',
    'seconds': 's',
    'change_phone_number': 'Change Phone Number',
    'enter_valid_otp': 'Please enter a valid 6-digit OTP code',
    'otp_sent_success': 'OTP Code sent to',
    'invalid_otp': 'Invalid OTP Code. Please try again.',

    // Profile / edit
    'profile_not_found': 'Profile not found',
    'profile_not_found_sub': 'Could not load your account profile.',
    'switch_admin_portal': 'Switch to Admin Portal',
    'switch_admin_portal_desc': 'Manage platform metrics, providers & bookings',
    'switch_provider_portal': 'Switch to Provider Portal',
    'switch_provider_portal_desc': 'Manage shop schedule, services & earnings',
    'name': 'Name',
    'email': 'Email',
    'save_profile': 'Save Profile',
    'profile_updated': 'Profile updated successfully',

    // Reviews / misc
    'no_reviews': 'No reviews yet',
    'write_a_review': 'Write a Review',
    'submit_review': 'Submit Review',
    'comment': 'Comment',

    // Locations & common labels
    'save_location': 'Save Location',
    
    'pin_your_location': 'Pin Your Location',
    'confirm_location': 'Confirm Location',
    'adjust_pin': 'Adjust Pin',
    'add_new_location': 'Add New Location',
    'keep_it': 'Keep it',
    'status': 'Status',
    'confirmation': 'Confirmation',
    'select_date': 'Select date',
    'select_time': 'Select time',
    'total': 'Total',
    
    'select_staff_pro': 'Select Staff / Pro',
    'service_location_mode': 'Service Location Mode',
  };

  static const Map<String, String> _myanmarTranslations = {
    // Customer Navigation Shell
    'nav_home': 'ပင်မ',
    'nav_bookings': 'ဘိုကင်များ',
    'nav_profile': 'ပရိုဖိုင်',

    // Provider Navigation Shell
    'provider_nav_dashboard': 'ဒက်ရှ်ဘုတ်',
    'provider_nav_bookings': 'ရက်ချိန်းများ',
    'provider_nav_services': 'ဝန်ဆောင်မှုများ',
    'provider_nav_staff': 'ဝန်ထမ်းများ',
    'provider_nav_profile': 'ဆိုင် ပရိုဖိုင်',

    // Customer Profile Screen
    'my_profile': 'ကျွန်ုပ်၏ ပရိုဖိုင်',
    'edit_profile': 'ပရိုဖိုင် ပြင်ဆင်ရန်',
    'edit_profile_desc': 'အမည်နှင့် အီးမေးလ် ပြင်ဆင်ရန်',
    'my_bookings': 'ကျွန်ုပ်၏ ဘိုကင်များ',
    'my_bookings_desc': 'ကြိုတင် ရက်ချိန်းများ ကြည့်ရှုရန်',
    'settings': 'ပြင်ဆင်ချက်များ',
    'settings_desc': 'ဘာသာစကား၊ အကြောင်းကြားချက် ပြင်ဆင်ချက်များ',
    'logout': 'ထွက်မည်',
    'logout_desc': 'အကောင့်မှ ထွက်ရန်',
    'confirm_logout_title': 'အကောင့်မှ ထွက်မည်လား?',
    'confirm_logout_msg': 'သင်၏ အကောင့်မှ ထွက်ရန် သေချာပါသလား?',
    'save_changes': 'ပြင်ဆင်ချက် သိမ်းဆည်းမည်',

    // Settings Screen
    'preferences': 'စိတ်ကြိုက်ပြင်ဆင်ချက်များ',
    'push_notifications': 'အကြောင်းကြားချက်များ',
    'push_notif_desc':
        'ကြိုတင်ဘိုကင် အသိပေးချက်များနှင့် သတိပေးချက်များ ရယူရန်',
    'language': 'ဘာသာစကား',
    'about_legal': 'အချက်အလက်များနှင့် စည်းကမ်းချက်များ',
    'privacy_policy': 'ကိုယ်ရေးအချက်အလက် မူဝါဒ',
    'terms_of_service': 'ဝန်ဆောင်မှု စည်းကမ်းချက်များ',
    'app_version': 'ဆော့ဖ်ဝဲလ် ဗားရှင်း',
    'choose_language': 'ဘာသာစကား ရွေးချယ်ပါ',
    'english': 'English',
    'myanmar': 'Myanmar (မြန်မာ)',
    'cancel': 'မလုပ်တော့ပါ',
    'turn_off': 'ပိတ်မည်',
    'confirm_turn_off_title': 'အကြောင်းကြားချက်များ ပိတ်မည်လား?',
    'confirm_turn_off_msg': 'အကြောင်းကြားချက်များ ပိတ်ထားပါက ကြိုတင်ဘိုကင် အခြေအနေများနှင့် သတိပေးချက်များ လွတ်သွားနိုင်ပါသည်။',

    // Home Screen
    'home_title': 'အနီးရှိ ဝန်ဆောင်မှုများ ရှာဖွေပါ',
    'search_hint': 'ဝန်ဆောင်မှုများ သို့မဟုတ် ဝန်ဆောင်မှုပေးသူများ ရှာရန်...',
    'explore_categories': 'ဝန်ဆောင်မှု ကဏ္ဍများ',
    'top_providers': 'ထိပ်တန်း ဝန်ဆောင်မှုပေးသူများ',
    'all_providers': 'ဝန်ဆောင်မှုပေးသူများ အားလုံး',
    'view_all': 'အားလုံးကြည့်ရန်',
    'no_providers_found': 'ဝန်ဆောင်မှုပေးသူ မတွေ့ရှိပါ။',
    'rating': 'အဆင့်သတ်မှတ်ချက်',

    // Bookings Screen
    'bookings_title': 'ကျွန်ုပ်၏ ရက်ချိန်းများ',
    'tab_all': 'အားလုံး',
    'tab_pending': 'စောင့်ဆိုင်းဆဲ',
    'tab_confirmed': 'အတည်ပြုပြီး',
    'tab_completed': 'ပြီးစီးခဲ့ပြီး',
    'tab_cancelled': 'ပယ်ဖျက်ပြီး',
    'no_bookings_found': 'ဘိုကင် မှတ်တမ်း မရှိသေးပါ။',
    'booking_status': 'အခြေအနေ',
    'date_time': 'ရက်စွဲနှင့် အချိန်',
    'service_name': 'ဝန်ဆောင်မှု',
    'total_price': 'စုစုပေါင်း ကျသင့်ငွေ',
    'view_details': 'အသေးစိတ်ကြည့်ရန်',
    'book_again': 'ထပ်မံ ဘိုကင်တင်မည်',

    // Provider Detail & Portal Screen
    'book_now': 'ဘိုကင် တင်မည်',
    'services': 'ဝန်ဆောင်မှုများ',
    'reviews': 'သုံးသပ်ချက်များ',
    'about': 'အချက်အလက်များ',
    'address': 'လိပ်စာ',
    'working_hours': 'ဆိုင်ဖွင့်ချိန်များ',
    'staff': 'ဝန်ထမ်းများ',
    'duration': 'ကြာမြင့်ချိန်',
    'price': 'ကျသင့်ငွေ',

    // Provider Portal Specific
    'provider_profile_title': 'ဆိုင် ပရိုဖိုင်',
    'edit_shop_profile': 'ဆိုင် ပရိုဖိုင် ပြင်ဆင်ရန်',
    'store_status': 'ဆိုင် ဖွင့်/ပိတ် အခြေအနေ',
    'status_available': 'ဘိုကင် အသစ်များ လက်ခံရန် အဆင်သင့်ရှိသည်',
    'status_busy': 'လက်ရှိ အလုပ်ရှုပ် / ပိတ်ထားသည်',
    'business_setup': 'ဆိုင် ပြင်ဆင်ချက်များ',
    'weekly_schedule': 'ဆိုင်ဖွင့်ချိန်များ ပြင်ဆင်ရန်',
    'schedule_desc': 'ဖွင့်ရက်များ၊ စတင်ချိန်နှင့် ပိတ်ချိန်များ သတ်မှတ်ရန်',
    'payment_methods': 'ငွေလက်ခံသည့် နည်းလမ်းများ',
    'payment_desc':
        'လက်ခံသည့် ငွေပေးချေမှု နည်းလမ်းများ (KPay, Wave, Cash, QR)',
    'earnings_insights': 'ဝင်ငွေနှင့် ဘိုကင် အချက်အလက်များ',
    'earnings_desc': 'နေ့စဉ် ဝင်ငွေနှင့် ဘိုကင် စာရင်းများ ကြည့်ရန်',
    'edit_description': 'ဆိုင်အကြောင်း ပြင်ဆင်ရန်',
    'account': 'အကောင့်',
    'logout_provider': 'ဆိုင် အကောင့်မှ ထွက်မည်',
    'dashboard_overview': 'ဒက်ရှ်ဘုတ် အနှစ်ချုပ်',
    'todays_bookings': 'ယနေ့ ရက်ချိန်းများ',
    'total_revenue': 'စုစုပေါင်း ဝင်ငွေ',
    'pending_approvals': 'စောင့်ဆိုင်းဆဲ တောင်းဆိုမှုများ',
    'manage_services': 'ဝန်ဆောင်မှုများ စီမံရန်',
    'manage_staff': 'ဝန်ထမ်းများ စီမံရန်',

    // Additional Provider Keys (Myanmar)
    'provider_dashboard_title': 'ဝန်ဆောင်မှုပေးသူ ဒက်ရှ်ဘုတ်',
    'provider_bookings_title': 'ရက်ချိန်းများ စီမံရန်',
    'provider_services_title': 'ဝန်ဆောင်မှုများ စီမံရန်',
    'provider_staff_title': 'ဝန်ထမ်းများ စီမံရန်',
    'weekly_schedule_title': 'ဆိုင်ဖွင့်ချိန်များ',
    'payment_methods_title': 'ငွေလက်ခံသည့် နည်းလမ်းများ',
    'earnings_title': 'ဝင်ငွေနှင့် ငွေလက်ခံမှုများ',
    'payment_history': 'ငွေလက်ခံမှု မှတ်တမ်း',
    'accept': 'လက်ခံမည်',
    'reject': 'ငြင်းပယ်မည်',
    'tab_accepted': 'လက်ခံပြီး',
    'tab_in_progress': 'ဆောင်ရွက်ဆဲ',
    'tab_no_show': 'မလာရောက်ခဲ့ပါ',
    'add_service': 'ဝန်ဆောင်မှု သစ်ထည့်ရန်',
    'add_staff': 'ဝန်ထမ်း သစ်ထည့်ရန်',
    'service_groups': 'ဝန်ဆောင်မှု အုပ်စုများ စီမံရန်',
    'service_mode_options':
        'ဝန်ဆောင်မှု အမျိုးအစားများ (အက်ဒမင် စစ်ဆေးရန် လိုအပ်)',
    'storefront_shop_mode': 'ဆိုင်သို့ လာရောက်သည့် ဝန်ဆောင်မှု',
    'storefront_shop_desc': 'ဆိုင်တွင်း ဘိုကင်နှင့် ဝန်ထမ်း ရွေးချယ်နိုင်မှု',
    'home_service_mode': 'အိမ်တိုင်ရာရောက် ဝန်ဆောင်မှု',
    'home_service_desc': 'ဝယ်ယူသူထံ သွားရောက် ဝန်ဆောင်မှုပေးခြင်း',
    'change_pending_admin': 'အက်ဒမင် ခွင့်ပြုချက် စောင့်ဆိုင်းနေဆဲ',
    'change_pending_desc': 'သင်၏ ပြင်ဆင်ချက်များကို အက်ဒမင်မှ စစ်ဆေးနေပါသည်။',
    'pick_location_map': 'မြေပုံပေါ်တွင် လိပ်စာ ရွေးမည်',
    'submit_to_admin': 'အက်ဒမင်ထံ တင်ပြမည်',
    'confirm_status_change': 'အခြေအနေ ပြောင်းလဲရန် အတည်ပြုပါ',
    'save_schedule': 'ဆိုင်ဖွင့်ချိန် ပြင်ဆင်ချက် သိမ်းမည်',
    'schedule_hint':
        'တစ်ပတ်တာ ဆိုင်ဖွင့်ရက်များနှင့် ဖွင့်ချိန်၊ ပိတ်ချိန်များ သတ်မှတ်ပါ။',
    'off_day': 'ပိတ်ရက်',
    'active_status': 'အလုပ်လုပ်နေသည်',
    'day_off_break': 'နားရက် / အနားယူချိန်',
    'no_pending_requests': 'စောင့်ဆိုင်းဆဲ တောင်းဆိုမှု မရှိပါ',
    'all_pending_processed':
        'ဘိုကင် တောင်းဆိုမှု အားလုံးကို ဆောင်ရွက်ပြီးပါပြီ။',
    'tap_to_manage': 'စီမံရန် နှိပ်ပါ',

    // Auth
    'welcome_back': 'ပြန်လည်ကြိုဆိုပါတယ်!',
    'sign_in_subtitle': 'အနီးအနားရှိ ဝန်ဆောင်မှုများ ဘိုကင်လုပ်ရန် ဝင်ရောက်ပါ',
    'phone_number': 'ဖုန်းနံပါတ်',
    'phone_hint': 'ဥပမာ - 09123456789',
    'password': 'စကားဝှက်',
    'enter_password': 'စကားဝှက် ထည့်ပါ',
    'login': 'ဝင်ရောက်မည်',
    'login_via_otp': 'SMS OTP ဖြင့် ဝင်ရောက်မည်',
    'dont_have_account': 'အကောင့်မရှိသေးဘူးလား? ',
    'register': 'အကောင့်ဖွင့်မည်',
    'phone_required': 'ဖုန်းနံပါတ် လိုအပ်ပါသည်',
    'phone_invalid': 'မှန်ကန်သော ဖုန်းနံပါတ် ထည့်ပါ',
    'password_required': 'စကားဝှက် လိုအပ်ပါသည်',
    'password_min': 'စကားဝှက်သည် အနည်းဆုံး ၆ လုံး ရှိရမည်',
    'create_account': 'အကောင့် ဖန်တီးမည်',
    'join_subtitle': "Zeru' Booking သို့ ဝင်ရောက်ပြီး အနီးအနား ဝန်ဆောင်မှုများ ရှာဖွေပါ",
    'full_name': 'အမည်အပြည့်အစုံ',
    'full_name_hint': 'သင့်အမည် ထည့်ပါ',
    'confirm_password': 'စကားဝှက် အတည်ပြုရန်',
    'confirm_password_hint': 'စကားဝှက်ကို ထပ်မံထည့်ပါ',
    'already_have_account': 'အကောင့်ရှိပြီးသားလား? ',
    'name_required': 'အမည် လိုအပ်ပါသည်',
    'name_min': 'အမည်သည် အနည်းဆုံး ၂ လုံး ရှိရမည်',
    'passwords_not_match': 'စကားဝှက်များ မတူညီပါ',

    // Common
    'retry': 'ထပ်မံကြိုးစားမည်',
    'go_back': 'နောက်သို့',
    'close': 'ပိတ်မည်',
    'save': 'သိမ်းမည်',
    'delete': 'ဖျက်မည်',
    'edit': 'ပြင်မည်',
    'confirm': 'အတည်ပြုမည်',
    'continue': 'ဆက်လက်လုပ်ဆောင်မည်',
    'yes': 'ဟုတ်ကဲ့',
    'no': 'မဟုတ်ပါ',
    'loading': 'ခဏစောင့်ပါ...',

    // Booking detail/flow
    'booking_details': 'ဘိုကင် အသေးစိတ်',
    'booking_id': 'ဘိုကင် နံပါတ်',
    'provider': 'ဝန်ဆောင်မှုပေးသူ',
    'date': 'ရက်စွဲ',
    'time': 'အချိန်',
    'notes': 'မှတ်ချက်',
    'payment_method': 'ငွေပေးချေမှု နည်းလမ်း',
    'cancel_booking': 'ဘိုကင် ပယ်ဖျက်မည်',
    'reschedule': 'အချိန် ပြန်ချိန်းမည်',
    'write_review': 'သုံးသပ်ချက် ရေးမည်',
    'booking_confirmed': 'ဘိုကင် အတည်ပြုပြီးပါပြီ',
    'booking_confirmed_msg': 'သင့်ဘိုကင်ကို အောင်မြင်စွာ တင်ပြီးပါပြီ။',
    'back_to_home': 'ပင်မသို့ ပြန်မည်',
    'view_my_bookings': 'ကျွန်ုပ်၏ ဘိုကင်များ ကြည့်မည်',
    'select_service': 'ဝန်ဆောင်မှု ရွေးချယ်ပါ',
    'select_staff': 'ဝန်ထမ်း ရွေးချယ်ပါ',
    'select_date_time': 'ရက်စွဲနှင့် အချိန် ရွေးချယ်ပါ',
    'confirm_booking': 'ဘိုကင် အတည်ပြုမည်',
    'any_staff': 'မည်သူမဆို',
    'no_staff_available': 'ဝန်ထမ်း မရှိပါ',
    'available_slots': 'ရရှိနိုင်သော အချိန်များ',
    'no_slots': 'ဤနေ့အတွက် အချိန် မရှိပါ',
    'morning': 'မနက်',
    'afternoon': 'နေ့လည်',
    'evening': 'ညနေ',

    // Provider
    'provider_not_found': 'ဝန်ဆောင်မှုပေးသူ မတွေ့ပါ',
    'provider_removed': 'ဤဝန်ဆောင်မှုပေးသူကို ဖယ်ရှားထားနိုင်ပါသည်။',
    'service_categories': 'ဝန်ဆောင်မှု အမျိုးအစားများ',
    'no_services': 'ဝန်ဆောင်မှု မရှိသေးပါ',
    'book_service': 'ဝန်ဆောင်မှု ဘိုကင်လုပ်မည်',
    'location': 'တည်နေရာ',
    'contact': 'ဆက်သွယ်ရန်',

    // Notifications
    'notifications': 'အကြောင်းကြားချက်များ',
    'no_notifications': 'အကြောင်းကြားချက် မရှိသေးပါ',
    'mark_all_read': 'အားလုံး ဖတ်ပြီးအဖြစ် မှတ်မည်',

    // Legal / misc
    'privacy_policy_title': 'ကိုယ်ရေးအချက်အလက် မူဝါဒ',
    'terms_title': 'ဝန်ဆောင်မှု စည်းကမ်းချက်များ',
    'maintenance_title': 'ပြုပြင်ထိန်းသိမ်းနေပါသည်',
    'maintenance_msg': 'လောလောဆယ် ပြုပြင်ထိန်းသိမ်းနေပါသည်။ နောက်မှ ထပ်ကြိုးစားပါ။',

    // Phone auth
    'verify_otp_code': 'OTP ကုဒ် အတည်ပြုရန်',
    'phone_verification': 'ဖုန်းနံပါတ် အတည်ပြုခြင်း',
    'otp_sent_to': 'ပို့ထားသော ဂဏန်း ၆ လုံး OTP ကုဒ်ကို ထည့်ပါ -',
    'we_will_send_otp': 'လုံခြုံစွာ ဝင်ရောက်နိုင်ရန် ဂဏန်း ၆ လုံး SMS OTP ကုဒ် ပို့ပေးပါမည်။',
    'send_otp': 'OTP ပို့မည်',
    'verify_and_login': 'အတည်ပြုပြီး ဝင်မည်',
    'resend_code': 'ကုဒ် ပြန်ပို့မည်',
    'resend_in': 'ပြန်ပို့နိုင်ရန်',
    'seconds': 'စက္ကန့်',
    'change_phone_number': 'ဖုန်းနံပါတ် ပြောင်းမည်',
    'enter_valid_otp': 'မှန်ကန်သော ဂဏန်း ၆ လုံး OTP ကုဒ် ထည့်ပါ',
    'otp_sent_success': 'OTP ကုဒ် ပို့ပြီးပါပြီ -',
    'invalid_otp': 'OTP ကုဒ် မမှန်ပါ။ ထပ်မံကြိုးစားပါ။',

    // Profile / edit
    'profile_not_found': 'ပရိုဖိုင် မတွေ့ပါ',
    'profile_not_found_sub': 'သင့်အကောင့် ပရိုဖိုင်ကို မရယူနိုင်ပါ။',
    'switch_admin_portal': 'Admin Portal သို့ ပြောင်းမည်',
    'switch_admin_portal_desc': 'ပလက်ဖောင်း အချက်အလက်များ၊ ဝန်ဆောင်မှုပေးသူများနှင့် ဘိုကင်များ စီမံရန်',
    'switch_provider_portal': 'Provider Portal သို့ ပြောင်းမည်',
    'switch_provider_portal_desc': 'ဆိုင်အချိန်ဇယား၊ ဝန်ဆောင်မှုများနှင့် ဝင်ငွေများ စီမံရန်',
    'name': 'အမည်',
    'email': 'အီးမေးလ်',
    'save_profile': 'ပရိုဖိုင် သိမ်းမည်',
    'profile_updated': 'ပရိုဖိုင်ကို အောင်မြင်စွာ ပြင်ဆင်ပြီးပါပြီ',

    // Reviews / misc
    'no_reviews': 'သုံးသပ်ချက် မရှိသေးပါ',
    'write_a_review': 'သုံးသပ်ချက် ရေးမည်',
    'submit_review': 'သုံးသပ်ချက် တင်မည်',
    'comment': 'မှတ်ချက်',

    // Locations & common labels
    'save_location': 'တည်နေရာ သိမ်းမည်',
    
    'pin_your_location': 'သင့်တည်နေရာကို ပင်နှိပ်ပါ',
    'confirm_location': 'တည်နေရာ အတည်ပြုမည်',
    'adjust_pin': 'ပင် ပြင်ဆင်မည်',
    'add_new_location': 'တည်နေရာ အသစ် ထည့်မည်',
    'keep_it': 'ဆက်ထားမည်',
    'status': 'အခြေအနေ',
    'confirmation': 'အတည်ပြုချက်',
    'select_date': 'ရက်စွဲ ရွေးပါ',
    'select_time': 'အချိန် ရွေးပါ',
    'total': 'စုစုပေါင်း',
    
    'select_staff_pro': 'ဝန်ထမ်း / Pro ရွေးပါ',
    'service_location_mode': 'ဝန်ဆောင်မှု တည်နေရာ မုဒ်',
  };
}
