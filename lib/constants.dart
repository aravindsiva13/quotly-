// import 'package:flutter/material.dart';

// // App Constants
// class AppConstants {
//   static const String appName = 'QuotationMaker';
//   static const String appVersion = '1.0.0';
//   static const String dbName = 'quotation_maker.db';
//   static const int dbVersion = 1;
  
//   // API Delays (Mock)
//   static const Duration apiDelay = Duration(milliseconds: 800);
//   static const Duration shortApiDelay = Duration(milliseconds: 300);
  
//   // Document Types
//   static const List<String> documentTypes = [
//     'Quotation',
//     'Estimate',
//     'Invoice',
//     'Receipt',
//     'Bill',
//     'Delivery Note',
//     'Purchase Order'
//   ];
  
//   // Document Status
//   static const List<String> documentStatus = [
//     'Draft',
//     'Sent',
//     'Viewed',
//     'Accepted',
//     'Rejected',
//     'Paid',
//     'Overdue',
//     'Cancelled'
//   ];
  
//   // Currency Options
//   static const List<Map<String, String>> currencies = [
//     {'code': 'USD', 'symbol': '\$', 'name': 'US Dollar'},
//     {'code': 'EUR', 'symbol': '€', 'name': 'Euro'},
//     {'code': 'GBP', 'symbol': '£', 'name': 'British Pound'},
//     {'code': 'INR', 'symbol': '₹', 'name': 'Indian Rupee'},
//     {'code': 'JPY', 'symbol': '¥', 'name': 'Japanese Yen'},
//   ];
  
//   // Default Values
//   static const String defaultCurrency = 'USD';
//   static const String defaultCurrencySymbol = '\$';
//   static const double defaultTaxRate = 18.0;
//   static const int documentsPerPage = 20;
// }

// // Color Scheme
// class AppColors {
//   static const Color primaryColor = Color(0xFF2563EB);
//   static const Color secondaryColor = Color(0xFF10B981);
//   static const Color accentColor = Color(0xFFF59E0B);
//   static const Color errorColor = Color(0xFFEF4444);
//   static const Color warningColor = Color(0xFFF97316);
//   static const Color successColor = Color(0xFF059669);
  
//   static const Color backgroundColor = Color(0xFFF8FAFC);
//   static const Color surfaceColor = Color(0xFFFFFFFF);
//   static const Color cardColor = Color(0xFFFFFFFF);
  
//   static const Color textPrimaryColor = Color(0xFF1F2937);
//   static const Color textSecondaryColor = Color(0xFF6B7280);
//   static const Color textTertiaryColor = Color(0xFF9CA3AF);
  
//   static const Color borderColor = Color(0xFFE5E7EB);
//   static const Color dividerColor = Color(0xFFE5E7EB);
  
//   // Status Colors
//   static const Color draftColor = Color(0xFF6B7280);
//   static const Color sentColor = Color(0xFF2563EB);
//   static const Color paidColor = Color(0xFF059669);
//   static const Color overdueColor = Color(0xFFEF4444);
//   static const Color cancelledColor = Color(0xFF9CA3AF);
// }

// // Typography
// class AppTextStyles {
//   static const TextStyle h1 = TextStyle(
//     fontSize: 32,
//     fontWeight: FontWeight.w600,
//     color: AppColors.textPrimaryColor,
//     fontFamily: 'Inter',
//   );
  
//   static const TextStyle h2 = TextStyle(
//     fontSize: 28,
//     fontWeight: FontWeight.w600,
//     color: AppColors.textPrimaryColor,
//     fontFamily: 'Inter',
//   );
  
//   static const TextStyle h3 = TextStyle(
//     fontSize: 24,
//     fontWeight: FontWeight.w600,
//     color: AppColors.textPrimaryColor,
//     fontFamily: 'Inter',
//   );
  
//   static const TextStyle h4 = TextStyle(
//     fontSize: 20,
//     fontWeight: FontWeight.w500,
//     color: AppColors.textPrimaryColor,
//     fontFamily: 'Inter',
//   );
  
//   static const TextStyle bodyLarge = TextStyle(
//     fontSize: 16,
//     fontWeight: FontWeight.w400,
//     color: AppColors.textPrimaryColor,
//     fontFamily: 'Inter',
//   );
  
//   static const TextStyle bodyMedium = TextStyle(
//     fontSize: 14,
//     fontWeight: FontWeight.w400,
//     color: AppColors.textPrimaryColor,
//     fontFamily: 'Inter',
//   );
  
//   static const TextStyle bodySmall = TextStyle(
//     fontSize: 12,
//     fontWeight: FontWeight.w400,
//     color: AppColors.textSecondaryColor,
//     fontFamily: 'Inter',
//   );
  
//   static const TextStyle buttonText = TextStyle(
//     fontSize: 14,
//     fontWeight: FontWeight.w500,
//     fontFamily: 'Inter',
//   );
  
//   static const TextStyle caption = TextStyle(
//     fontSize: 12,
//     fontWeight: FontWeight.w300,
//     color: AppColors.textSecondaryColor,
//     fontFamily: 'Inter',
//   );
// }

// // Spacing and Sizing
// class AppSpacing {
//   static const double xs = 4.0;
//   static const double sm = 8.0;
//   static const double md = 16.0;
//   static const double lg = 24.0;
//   static const double xl = 32.0;
//   static const double xxl = 48.0;
// }

// class AppSizes {
//   static const double buttonHeight = 48.0;
//   static const double inputHeight = 56.0;
//   static const double cardElevation = 2.0;
//   static const double borderRadius = 12.0;
//   static const double iconSize = 24.0;
//   static const double avatarSize = 40.0;
// }

// // App Theme
// class AppTheme {
//   static ThemeData get lightTheme {
//     return ThemeData(
//       useMaterial3: true,
//       fontFamily: 'Inter',
//       colorScheme: ColorScheme.fromSeed(
//         seedColor: AppColors.primaryColor,
//         brightness: Brightness.light,
//       ),
//       scaffoldBackgroundColor: AppColors.backgroundColor,
//       cardTheme: CardTheme(
//         color: AppColors.cardColor,
//         elevation: AppSizes.cardElevation,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(AppSizes.borderRadius),
//         ),
//       ),
//       appBarTheme: const AppBarTheme(
//         backgroundColor: AppColors.surfaceColor,
//         foregroundColor: AppColors.textPrimaryColor,
//         elevation: 0,
//         centerTitle: false,
//         titleTextStyle: AppTextStyles.h4,
//       ),
//       elevatedButtonTheme: ElevatedButtonThemeData(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: AppColors.primaryColor,
//           foregroundColor: Colors.white,
//           minimumSize: const Size(double.infinity, AppSizes.buttonHeight),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(AppSizes.borderRadius),
//           ),
//           textStyle: AppTextStyles.buttonText,
//         ),
//       ),
//       outlinedButtonTheme: OutlinedButtonThemeData(
//         style: OutlinedButton.styleFrom(
//           foregroundColor: AppColors.primaryColor,
//           minimumSize: const Size(double.infinity, AppSizes.buttonHeight),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(AppSizes.borderRadius),
//           ),
//           textStyle: AppTextStyles.buttonText,
//         ),
//       ),
//       inputDecorationTheme: InputDecorationTheme(
//         filled: true,
//         fillColor: AppColors.surfaceColor,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(AppSizes.borderRadius),
//           borderSide: const BorderSide(color: AppColors.borderColor),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(AppSizes.borderRadius),
//           borderSide: const BorderSide(color: AppColors.borderColor),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(AppSizes.borderRadius),
//           borderSide: const BorderSide(color: AppColors.primaryColor, width: 2),
//         ),
//         errorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(AppSizes.borderRadius),
//           borderSide: const BorderSide(color: AppColors.errorColor),
//         ),
//         contentPadding: const EdgeInsets.all(AppSpacing.md),
//         hintStyle: AppTextStyles.bodyMedium.copyWith(
//           color: AppColors.textTertiaryColor,
//         ),
//       ),
//       bottomNavigationBarTheme: const BottomNavigationBarThemeData(
//         backgroundColor: AppColors.surfaceColor,
//         selectedItemColor: AppColors.primaryColor,
//         unselectedItemColor: AppColors.textSecondaryColor,
//         type: BottomNavigationBarType.fixed,
//         elevation: 8,
//       ),
//       dividerTheme: const DividerThemeData(
//         color: AppColors.dividerColor,
//         thickness: 1,
//       ),
//     );
//   }
  
//   static ThemeData get darkTheme {
//     return ThemeData(
//       useMaterial3: true,
//       fontFamily: 'Inter',
//       colorScheme: ColorScheme.fromSeed(
//         seedColor: AppColors.primaryColor,
//         brightness: Brightness.dark,
//       ),
//       scaffoldBackgroundColor: const Color(0xFF0F172A),
//       cardTheme: CardTheme(
//         color: const Color(0xFF1E293B),
//         elevation: AppSizes.cardElevation,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(AppSizes.borderRadius),
//         ),
//       ),
//     );
//   }
// }

// // Template Configurations
// class TemplateConfig {
//   static const Map<String, Map<String, dynamic>> templates = {
//     'professional': {
//       'name': 'Professional',
//       'description': 'Clean, minimal design with company branding',
//       'primaryColor': AppColors.primaryColor,
//       'headerStyle': 'minimal',
//       'fontFamily': 'Inter',
//       'logoPosition': 'left',
//     },
//     'creative': {
//       'name': 'Creative',
//       'description': 'Colorful design with modern styling',
//       'primaryColor': AppColors.accentColor,
//       'headerStyle': 'colorful',
//       'fontFamily': 'Inter',
//       'logoPosition': 'center',
//     },
//     'classic': {
//       'name': 'Classic',
//       'description': 'Traditional business document layout',
//       'primaryColor': Color(0xFF374151),
//       'headerStyle': 'traditional',
//       'fontFamily': 'Inter',
//       'logoPosition': 'right',
//     },
//     'minimal': {
//       'name': 'Minimal',
//       'description': 'Ultra-clean design with focus on content',
//       'primaryColor': Color(0xFF000000),
//       'headerStyle': 'simple',
//       'fontFamily': 'Inter',
//       'logoPosition': 'left',
//     },
//   };
// }

// // Validation Patterns
// class ValidationPatterns {
//   static const String emailPattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
//   static const String phonePattern = r'^\+?[\d\s\-\(\)]+$';
//   static const String numberPattern = r'^\d*\.?\d+$';
//   static const String percentagePattern = r'^\d{1,2}(\.\d{1,2})?$|^100(\.0{1,2})?$';
// }

// // Error Messages
// class ErrorMessages {
//   static const String networkError = 'Network error. Please check your connection.';
//   static const String unknownError = 'An unexpected error occurred.';
//   static const String validationError = 'Please check your input and try again.';
//   static const String emailInvalid = 'Please enter a valid email address.';
//   static const String passwordTooShort = 'Password must be at least 6 characters.';
//   static const String phoneInvalid = 'Please enter a valid phone number.';
//   static const String amountInvalid = 'Please enter a valid amount.';
//   static const String percentageInvalid = 'Please enter a percentage between 0-100.';
//   static const String fieldRequired = 'This field is required.';
// }


//2

// Fixed constants.dart - Replace CardTheme with CardThemeData

import 'package:flutter/material.dart';

// App Constants
class AppConstants {
  static const String appName = 'QuotationMaker';
  static const String appVersion = '1.0.0';
  static const String dbName = 'quotation_maker.db';
  static const int dbVersion = 1;
  
  // API Delays (Mock)
  static const Duration apiDelay = Duration(milliseconds: 800);
  static const Duration shortApiDelay = Duration(milliseconds: 300);
  
  // Document Types
  static const List<String> documentTypes = [
    'Quotation',
    'Estimate',
    'Invoice',
    'Receipt',
    'Bill',
    'Delivery Note',
    'Purchase Order'
  ];
  
  // Document Status
  static const List<String> documentStatus = [
    'Draft',
    'Sent',
    'Viewed',
    'Accepted',
    'Rejected',
    'Paid',
    'Overdue',
    'Cancelled'
  ];
  
  // Currency Options
  static const List<Map<String, String>> currencies = [
    {'code': 'USD', 'symbol': '\$', 'name': 'US Dollar'},
    {'code': 'EUR', 'symbol': '€', 'name': 'Euro'},
    {'code': 'GBP', 'symbol': '£', 'name': 'British Pound'},
    {'code': 'INR', 'symbol': '₹', 'name': 'Indian Rupee'},
    {'code': 'JPY', 'symbol': '¥', 'name': 'Japanese Yen'},
  ];
  
  // Default Values
  static const String defaultCurrency = 'USD';
  static const String defaultCurrencySymbol = '\$';
  static const double defaultTaxRate = 18.0;
  static const int documentsPerPage = 20;
}

// Color Scheme
class AppColors {
  static const Color primaryColor = Color(0xFF2563EB);
  static const Color secondaryColor = Color(0xFF10B981);
  static const Color accentColor = Color(0xFFF59E0B);
  static const Color errorColor = Color(0xFFEF4444);
  static const Color warningColor = Color(0xFFF97316);
  static const Color successColor = Color(0xFF059669);
  
  static const Color backgroundColor = Color(0xFFF8FAFC);
  static const Color surfaceColor = Color(0xFFFFFFFF);
  static const Color cardColor = Color(0xFFFFFFFF);
  
  static const Color textPrimaryColor = Color(0xFF1F2937);
  static const Color textSecondaryColor = Color(0xFF6B7280);
  static const Color textTertiaryColor = Color(0xFF9CA3AF);
  
  static const Color borderColor = Color(0xFFE5E7EB);
  static const Color dividerColor = Color(0xFFE5E7EB);
  
  // Status Colors
  static const Color draftColor = Color(0xFF6B7280);
  static const Color sentColor = Color(0xFF2563EB);
  static const Color paidColor = Color(0xFF059669);
  static const Color overdueColor = Color(0xFFEF4444);
  static const Color cancelledColor = Color(0xFF9CA3AF);
}

// Typography
class AppTextStyles {
  static const TextStyle h1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimaryColor,
    fontFamily: 'Inter',
  );
  
  static const TextStyle h2 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimaryColor,
    fontFamily: 'Inter',
  );
  
  static const TextStyle h3 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimaryColor,
    fontFamily: 'Inter',
  );
  
  static const TextStyle h4 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimaryColor,
    fontFamily: 'Inter',
  );
  
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimaryColor,
    fontFamily: 'Inter',
  );
  
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimaryColor,
    fontFamily: 'Inter',
  );
  
  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondaryColor,
    fontFamily: 'Inter',
  );
  
  static const TextStyle buttonText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    fontFamily: 'Inter',
  );
  
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w300,
    color: AppColors.textSecondaryColor,
    fontFamily: 'Inter',
  );
}

// Spacing and Sizing
class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}

class AppSizes {
  static const double buttonHeight = 48.0;
  static const double inputHeight = 56.0;
  static const double cardElevation = 2.0;
  static const double borderRadius = 12.0;
  static const double iconSize = 24.0;
  static const double avatarSize = 40.0;
}

// App Theme
class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Inter',
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryColor,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: AppColors.backgroundColor,
      cardTheme: CardThemeData( // Fixed: Changed from CardTheme to CardThemeData
        color: AppColors.cardColor,
        elevation: AppSizes.cardElevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadius),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.surfaceColor,
        foregroundColor: AppColors.textPrimaryColor,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTextStyles.h4,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, AppSizes.buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.borderRadius),
          ),
          textStyle: AppTextStyles.buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primaryColor,
          minimumSize: const Size(double.infinity, AppSizes.buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.borderRadius),
          ),
          textStyle: AppTextStyles.buttonText,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadius),
          borderSide: const BorderSide(color: AppColors.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadius),
          borderSide: const BorderSide(color: AppColors.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadius),
          borderSide: const BorderSide(color: AppColors.primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadius),
          borderSide: const BorderSide(color: AppColors.errorColor),
        ),
        contentPadding: const EdgeInsets.all(AppSpacing.md),
        hintStyle: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.textTertiaryColor,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.surfaceColor,
        selectedItemColor: AppColors.primaryColor,
        unselectedItemColor: AppColors.textSecondaryColor,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.dividerColor,
        thickness: 1,
      ),
    );
  }
  
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Inter',
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryColor,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: const Color(0xFF0F172A),
      cardTheme: CardThemeData( // Fixed: Changed from CardTheme to CardThemeData
        color: const Color(0xFF1E293B),
        elevation: AppSizes.cardElevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadius),
        ),
      ),
    );
  }
}

// Template Configurations
class TemplateConfig {
  static const Map<String, Map<String, dynamic>> templates = {
    'professional': {
      'name': 'Professional',
      'description': 'Clean, minimal design with company branding',
      'primaryColor': AppColors.primaryColor,
      'headerStyle': 'minimal',
      'fontFamily': 'Inter',
      'logoPosition': 'left',
    },
    'creative': {
      'name': 'Creative',
      'description': 'Colorful design with modern styling',
      'primaryColor': AppColors.accentColor,
      'headerStyle': 'colorful',
      'fontFamily': 'Inter',
      'logoPosition': 'center',
    },
    'classic': {
      'name': 'Classic',
      'description': 'Traditional business document layout',
      'primaryColor': Color(0xFF374151),
      'headerStyle': 'traditional',
      'fontFamily': 'Inter',
      'logoPosition': 'right',
    },
    'minimal': {
      'name': 'Minimal',
      'description': 'Ultra-clean design with focus on content',
      'primaryColor': Color(0xFF000000),
      'headerStyle': 'simple',
      'fontFamily': 'Inter',
      'logoPosition': 'left',
    },
  };
}

// Validation Patterns
class ValidationPatterns {
  static const String emailPattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
  static const String phonePattern = r'^\+?[\d\s\-\(\)]+$';
  static const String numberPattern = r'^\d*\.?\d+$';
  static const String percentagePattern = r'^\d{1,2}(\.\d{1,2})?$|^100(\.0{1,2})?$';
}

// Error Messages
class ErrorMessages {
  static const String networkError = 'Network error. Please check your connection.';
  static const String unknownError = 'An unexpected error occurred.';
  static const String validationError = 'Please check your input and try again.';
  static const String emailInvalid = 'Please enter a valid email address.';
  static const String passwordTooShort = 'Password must be at least 6 characters.';
  static const String phoneInvalid = 'Please enter a valid phone number.';
  static const String amountInvalid = 'Please enter a valid amount.';
  static const String percentageInvalid = 'Please enter a percentage between 0-100.';
  static const String fieldRequired = 'This field is required.';
}
