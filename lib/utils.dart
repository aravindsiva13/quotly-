// Fixed utils.dart - Add missing imports and fix icon names

import 'dart:io';
import 'dart:math';
import 'package:flutter/foundation.dart'; // Added for kDebugMode
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import 'constants.dart';
import 'models.dart';

// App Date Utilities (renamed to avoid conflict)
class AppDateUtils {
  static String formatDate(DateTime date, [String pattern = 'MMM dd, yyyy']) {
    return DateFormat(pattern).format(date);
  }

  static String formatDateTime(DateTime dateTime, [String pattern = 'MMM dd, yyyy HH:mm']) {
    return DateFormat(pattern).format(dateTime);
  }

  static String formatRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 7) {
      return formatDate(dateTime);
    } else if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours == 1 ? '' : 's'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes == 1 ? '' : 's'} ago';
    } else {
      return 'Just now';
    }
  }

  static bool isOverdue(DateTime? dueDate) {
    if (dueDate == null) return false;
    return DateTime.now().isAfter(dueDate);
  }

  static int daysBetween(DateTime start, DateTime end) {
    return end.difference(start).inDays;
  }

  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
  }

  static DateTime startOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1);
  }

  static DateTime endOfMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0, 23, 59, 59, 999);
  }
}

// Currency Utilities
class CurrencyUtils {
  static String formatAmount(double amount, [String symbol = '\$', int decimals = 2]) {
    final formatter = NumberFormat.currency(
      symbol: symbol,
      decimalDigits: decimals,
    );
    return formatter.format(amount);
  }

  static String formatAmountWithoutSymbol(double amount, [int decimals = 2]) {
    final formatter = NumberFormat('#,##0.${'0' * decimals}');
    return formatter.format(amount);
  }

  static double parseAmount(String amountString) {
    // Remove currency symbols and thousands separators
    String cleanAmount = amountString
        .replaceAll(RegExp(r'[^\d.-]'), '')
        .trim();
    
    return double.tryParse(cleanAmount) ?? 0.0;
  }

  static String getSymbolForCurrency(String currencyCode) {
    const Map<String, String> currencySymbols = {
      'USD': '\$',
      'EUR': '€',
      'GBP': '£',
      'INR': '₹',
      'JPY': '¥',
      'CAD': 'C\$',
      'AUD': 'A\$',
      'CHF': 'CHF',
      'CNY': '¥',
      'SEK': 'kr',
      'NZD': 'NZ\$',
    };
    
    return currencySymbols[currencyCode] ?? currencyCode;
  }
}

// Document Calculations
class DocumentCalculations {
  static DocumentCalculationResult calculateTotals(List<DocumentItem> items) {
    double subtotal = 0;
    double totalTax = 0;
    double totalDiscount = 0;

    for (DocumentItem item in items) {
      double lineTotal = item.quantity * item.unitPrice;
      double discountAmount = item.discount;
      double afterDiscount = lineTotal - discountAmount;
      double taxAmount = afterDiscount * (item.taxRate / 100);

      subtotal += lineTotal;
      totalDiscount += discountAmount;
      totalTax += taxAmount;
    }

    double total = subtotal - totalDiscount + totalTax;

    return DocumentCalculationResult(
      subtotal: subtotal,
      discountAmount: totalDiscount,
      taxAmount: totalTax,
      total: total,
    );
  }

  static double calculateItemTotal(DocumentItem item) {
    double lineTotal = item.quantity * item.unitPrice;
    double discountAmount = item.discount;
    double afterDiscount = lineTotal - discountAmount;
    double taxAmount = afterDiscount * (item.taxRate / 100);
    return afterDiscount + taxAmount;
  }

  static DocumentItem updateItemTotal(DocumentItem item) {
    double total = calculateItemTotal(item);
    return item.copyWith(total: total);
  }
}

class DocumentCalculationResult {
  final double subtotal;
  final double discountAmount;
  final double taxAmount;
  final double total;

  DocumentCalculationResult({
    required this.subtotal,
    required this.discountAmount,
    required this.taxAmount,
    required this.total,
  });
}

// Status Utilities
class StatusUtils {
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'draft':
        return AppColors.draftColor;
      case 'sent':
      case 'viewed':
        return AppColors.sentColor;
      case 'accepted':
      case 'paid':
        return AppColors.paidColor;
      case 'overdue':
      case 'rejected':
        return AppColors.overdueColor;
      case 'cancelled':
        return AppColors.cancelledColor;
      default:
        return AppColors.textSecondaryColor;
    }
  }

  static IconData getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'draft':
        return Icons.edit_outlined;
      case 'sent':
        return Icons.send_outlined;
      case 'viewed':
        return Icons.visibility_outlined;
      case 'accepted':
        return Icons.check_circle_outline;
      case 'paid':
        return Icons.payment_outlined;
      case 'overdue':
        return Icons.warning_outlined;
      case 'rejected':
        return Icons.cancel_outlined;
      case 'cancelled':
        return Icons.close_outlined;
      default:
        return Icons.help_outline;
    }
  }

  static String getStatusDisplayName(String status) {
    return status.split(' ').map((word) => 
      word.isEmpty ? word : word[0].toUpperCase() + word.substring(1).toLowerCase()
    ).join(' ');
  }
}

// Document Type Utilities
class DocumentTypeUtils {
  static Color getTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'quotation':
      case 'estimate':
        return AppColors.accentColor;
      case 'invoice':
        return AppColors.primaryColor;
      case 'receipt':
        return AppColors.successColor;
      case 'bill':
        return AppColors.warningColor;
      case 'delivery note':
        return AppColors.secondaryColor;
      case 'purchase order':
        return AppColors.primaryColor;
      default:
        return AppColors.textSecondaryColor;
    }
  }

  static IconData getTypeIcon(String type) {
    switch (type.toLowerCase()) {
      case 'quotation':
      case 'estimate':
        return Icons.request_quote_outlined;
      case 'invoice':
        return Icons.description_outlined;
      case 'receipt':
        return Icons.receipt_outlined;
      case 'bill':
        return Icons.receipt_long_outlined;
      case 'delivery note':
        return Icons.local_shipping_outlined;
      case 'purchase order':
        return Icons.shopping_cart_outlined;
      default:
        return Icons.document_scanner_outlined;
    }
  }

  static List<String> getConvertibleTypes(String currentType) {
    switch (currentType.toLowerCase()) {
      case 'quotation':
      case 'estimate':
        return ['Invoice'];
      case 'invoice':
        return ['Receipt'];
      default:
        return [];
    }
  }
}

// Navigation Utilities
class NavigationUtils {
  static void showSnackBar(BuildContext context, String message, {
    SnackBarType type = SnackBarType.info,
    Duration duration = const Duration(seconds: 3),
  }) {
    Color backgroundColor;
    IconData icon;

    switch (type) {
      case SnackBarType.success:
        backgroundColor = AppColors.successColor;
        icon = Icons.check_circle_outline;
        break;
      case SnackBarType.error:
        backgroundColor = AppColors.errorColor;
        icon = Icons.error_outline;
        break;
      case SnackBarType.warning:
        backgroundColor = AppColors.warningColor;
        icon = Icons.warning_outlined; // Fixed: Changed from warning_outline to warning_outlined
        break;
      case SnackBarType.info:
      default:
        backgroundColor = AppColors.primaryColor;
        icon = Icons.info_outline;
        break;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: AppSpacing.sm),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: backgroundColor,
        duration: duration,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadius),
        ),
      ),
    );
  }

  static Future<bool?> showConfirmDialog(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
    bool isDestructive = false,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(cancelText),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: ElevatedButton.styleFrom(
                backgroundColor: isDestructive ? AppColors.errorColor : null,
              ),
              child: Text(confirmText),
            ),
          ],
        );
      },
    );
  }

  static void showLoadingDialog(BuildContext context, {String message = 'Loading...'}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Row(
            children: [
              const CircularProgressIndicator(),
              const SizedBox(width: AppSpacing.md),
              Text(message),
            ],
          ),
        );
      },
    );
  }

  static void hideLoadingDialog(BuildContext context) {
    Navigator.of(context).pop();
  }
}

enum SnackBarType { success, error, warning, info }

// File Utilities
class FileUtils {
  static String getFileExtension(String fileName) {
    return fileName.split('.').last.toLowerCase();
  }

  static bool isImageFile(String fileName) {
    final extension = getFileExtension(fileName);
    return ['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp'].contains(extension);
  }

  static String formatFileSize(int bytes) {
    if (bytes <= 0) return '0 B';
    
    const suffixes = ['B', 'KB', 'MB', 'GB', 'TB'];
    var i = (log(bytes) / log(1024)).floor();
    return '${(bytes / pow(1024, i)).toStringAsFixed(1)} ${suffixes[i]}';
  }

  static String generateFileName(String prefix, String extension) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    return '${prefix}_$timestamp.$extension';
  }
}

// Platform Utilities
class PlatformUtils {
  static bool get isAndroid => Platform.isAndroid;
  static bool get isIOS => Platform.isIOS;
  static bool get isMobile => Platform.isAndroid || Platform.isIOS;
  static bool get isDesktop => Platform.isWindows || Platform.isMacOS || Platform.isLinux;

  static Future<void> launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  static Future<void> launchEmail(String email, {String? subject, String? body}) async {
    final uri = Uri(
      scheme: 'mailto',
      path: email,
      query: _encodeQueryParameters(<String, String>{
        if (subject != null) 'subject': subject,
        if (body != null) 'body': body,
      }),
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri.toString());
    }
  }

  static Future<void> launchPhone(String phoneNumber) async {
    final uri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri.toString());
    }
  }

  static Future<void> launchSMS(String phoneNumber, {String? message}) async {
    final uri = Uri(
      scheme: 'sms',
      path: phoneNumber,
      query: message != null ? 'body=$message' : null,
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri.toString());
    }
  }

  static Future<void> launchWhatsApp(String phoneNumber, {String? message}) async {
    final url = 'https://wa.me/$phoneNumber${message != null ? '?text=${Uri.encodeComponent(message)}' : ''}';
    await launchUrl(url);
  }

  static String? _encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map((e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
        .join('&');
  }

  static void copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
  }

  static void vibrate() {
    if (isMobile) {
      HapticFeedback.lightImpact();
    }
  }
}

// Sharing Utilities
class SharingUtils {
  static Future<void> shareText(String text, {String? subject}) async {
    await Share.share(text, subject: subject);
  }

  static Future<void> shareFile(String filePath, {String? text, String? subject}) async {
    await Share.shareXFiles([XFile(filePath)], text: text, subject: subject);
  }

  static Future<void> shareDocument(Document document, String pdfPath) async {
    final subject = '${document.type} ${document.number}';
    final text = 'Please find attached ${document.type.toLowerCase()} ${document.number}';
    
    await shareFile(pdfPath, text: text, subject: subject);
  }
}

// Search Utilities
class SearchUtils {
  static List<T> filterList<T>(
    List<T> items,
    String query,
    List<String> Function(T) getSearchableFields,
  ) {
    if (query.isEmpty) return items;
    
    final lowercaseQuery = query.toLowerCase();
    
    return items.where((item) {
      final fields = getSearchableFields(item);
      return fields.any((field) => field.toLowerCase().contains(lowercaseQuery));
    }).toList();
  }

  static List<Customer> searchCustomers(List<Customer> customers, String query) {
    return filterList<Customer>(
      customers,
      query,
      (customer) => [
        customer.name,
        customer.email,
        customer.phone,
        customer.address,
        customer.city,
      ],
    );
  }

  static List<Item> searchItems(List<Item> items, String query) {
    return filterList<Item>(
      items,
      query,
      (item) => [
        item.name,
        item.description,
        item.category ?? '',
      ],
    );
  }

  static List<Document> searchDocuments(List<Document> documents, String query) {
    return filterList<Document>(
      documents,
      query,
      (document) => [
        document.type,
        document.number,
        document.status,
        document.notes ?? '',
      ],
    );
  }
}

// Sorting Utilities
class SortingUtils {
  static List<T> sortList<T>(
    List<T> items,
    String sortBy,
    bool ascending,
    dynamic Function(T) getSortValue,
  ) {
    final sorted = List<T>.from(items);
    
    sorted.sort((a, b) {
      final valueA = getSortValue(a);
      final valueB = getSortValue(b);
      
      int comparison;
      if (valueA is String && valueB is String) {
        comparison = valueA.compareTo(valueB);
      } else if (valueA is DateTime && valueB is DateTime) {
        comparison = valueA.compareTo(valueB);
      } else if (valueA is num && valueB is num) {
        comparison = valueA.compareTo(valueB);
      } else {
        comparison = valueA.toString().compareTo(valueB.toString());
      }
      
      return ascending ? comparison : -comparison;
    });
    
    return sorted;
  }

  static List<Customer> sortCustomers(List<Customer> customers, String sortBy, bool ascending) {
    return sortList<Customer>(customers, sortBy, ascending, (customer) {
      switch (sortBy) {
        case 'name':
          return customer.name;
        case 'email':
          return customer.email;
        case 'created_at':
          return customer.createdAt;
        default:
          return customer.name;
      }
    });
  }

  static List<Document> sortDocuments(List<Document> documents, String sortBy, bool ascending) {
    return sortList<Document>(documents, sortBy, ascending, (document) {
      switch (sortBy) {
        case 'number':
          return document.number;
        case 'type':
          return document.type;
        case 'status':
          return document.status;
        case 'date':
          return document.date;
        case 'total':
          return document.total;
        case 'created_at':
        default:
          return document.createdAt;
      }
    });
  }

  static List<Item> sortItems(List<Item> items, String sortBy, bool ascending) {
    return sortList<Item>(items, sortBy, ascending, (item) {
      switch (sortBy) {
        case 'name':
          return item.name;
        case 'price':
          return item.price;
        case 'category':
          return item.category ?? '';
        case 'created_at':
        default:
          return item.createdAt;
      }
    });
  }
}

// Color Utilities
class ColorUtils {
  static Color hexToColor(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  static String colorToHex(Color color) {
    return '#${color.value.toRadixString(16).padLeft(8, '0').substring(2)}';
  }

  static Color getContrastColor(Color backgroundColor) {
    final luminance = backgroundColor.computeLuminance();
    return luminance > 0.5 ? Colors.black : Colors.white;
  }

  static Color lighten(Color color, [double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final lightness = (hsl.lightness + amount).clamp(0.0, 1.0);
    return hsl.withLightness(lightness).toColor();
  }

  static Color darken(Color color, [double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final lightness = (hsl.lightness - amount).clamp(0.0, 1.0);
    return hsl.withLightness(lightness).toColor();
  }
}

// Animation Utilities
class AnimationUtils {
  static Animation<double> createFadeAnimation(
    AnimationController controller, {
    double begin = 0.0,
    double end = 1.0,
  }) {
    return Tween<double>(begin: begin, end: end).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeInOut),
    );
  }

  static Animation<Offset> createSlideAnimation(
    AnimationController controller, {
    Offset begin = const Offset(1.0, 0.0),
    Offset end = Offset.zero,
  }) {
    return Tween<Offset>(begin: begin, end: end).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeInOut),
    );
  }

  static Animation<double> createScaleAnimation(
    AnimationController controller, {
    double begin = 0.0,
    double end = 1.0,
  }) {
    return Tween<double>(begin: begin, end: end).animate(
      CurvedAnimation(parent: controller, curve: Curves.elasticOut),
    );
  }
}

class InputFormatters {
  static TextInputFormatter get currencyFormatter {
    return FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}$'));
  }

  static TextInputFormatter get phoneFormatter {
    return FilteringTextInputFormatter.allow(RegExp(r'^[\d\s\-\(\)\+]*$'));
  }

  static TextInputFormatter get percentageFormatter {
    return FilteringTextInputFormatter.allow(RegExp(r'^(\d{1,2}(\.\d{0,2})?|100(\.0{0,2})?)$'));
  }

  static TextInputFormatter get quantityFormatter {
    return FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,3}$'));
  }
}
// Debug Utilities
class DebugUtils {
  static void logInfo(String message) {
    if (kDebugMode) { // Fixed: Added kDebugMode import
      print('[INFO] ${DateTime.now()}: $message');
    }
  }

  static void logError(String message, [Object? error, StackTrace? stackTrace]) {
    if (kDebugMode) { // Fixed: Added kDebugMode import
      print('[ERROR] ${DateTime.now()}: $message');
      if (error != null) print('Error: $error');
      if (stackTrace != null) print('StackTrace: $stackTrace');
    }
  }

  static void logWarning(String message) {
    if (kDebugMode) { // Fixed: Added kDebugMode import
      print('[WARNING] ${DateTime.now()}: $message');
    }
  }
}

// Performance Utilities
class PerformanceUtils {
  static T measurePerformance<T>(String operation, T Function() function) {
    final stopwatch = Stopwatch()..start();
    final result = function();
    stopwatch.stop();
    
    DebugUtils.logInfo('$operation took ${stopwatch.elapsedMilliseconds}ms');
    return result;
  }

  static Future<T> measureAsyncPerformance<T>(
    String operation,
    Future<T> Function() function,
  ) async {
    final stopwatch = Stopwatch()..start();
    final result = await function();
    stopwatch.stop();
    
    DebugUtils.logInfo('$operation took ${stopwatch.elapsedMilliseconds}ms');
    return result;
  }
}

// Extensions
extension StringExtensions on String {
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  String get capitalizeWords {
    return split(' ').map((word) => word.capitalize).join(' ');
  }

  bool get isValidEmail {
    return RegExp(ValidationPatterns.emailPattern).hasMatch(this);
  }

  bool get isValidPhone {
    return RegExp(ValidationPatterns.phonePattern).hasMatch(this);
  }

  double get toDouble {
    return double.tryParse(this) ?? 0.0;
  }

  int get toInt {
    return int.tryParse(this) ?? 0;
  }
}

extension DateTimeExtensions on DateTime {
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year && month == yesterday.month && day == yesterday.day;
  }

  bool get isTomorrow {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return year == tomorrow.year && month == tomorrow.month && day == tomorrow.day;
  }

  String get relativeDateString {
    if (isToday) return 'Today';
    if (isYesterday) return 'Yesterday';
    if (isTomorrow) return 'Tomorrow';
    return AppDateUtils.formatDate(this);
  }
}

extension ListExtensions<T> on List<T> {
  List<T> get unique {
    return toSet().toList();
  }

  T? get firstOrNull {
    return isEmpty ? null : first;
  }

  T? get lastOrNull {
    return isEmpty ? null : last;
  }

  List<List<T>> chunked(int chunkSize) {
    List<List<T>> chunks = [];
    for (var i = 0; i < length; i += chunkSize) {
      chunks.add(sublist(i, i + chunkSize > length ? length : i + chunkSize));
    }
    return chunks;
  }
}