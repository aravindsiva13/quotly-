import 'dart:convert';

// User Model
class User {
  final String id;
  final String email;
  final String businessName;
  final String? logoPath;
  final UserSettings settings;
  final DateTime createdAt;

  User({
    required this.id,
    required this.email,
    required this.businessName,
    this.logoPath,
    required this.settings,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      businessName: json['business_name'],
      logoPath: json['logo_path'],
      settings: UserSettings.fromJson(
        json['settings'] is String 
          ? jsonDecode(json['settings']) 
          : json['settings']
      ),
      createdAt: DateTime.fromMillisecondsSinceEpoch(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'business_name': businessName,
      'logo_path': logoPath,
      'settings': jsonEncode(settings.toJson()),
      'created_at': createdAt.millisecondsSinceEpoch,
    };
  }

  User copyWith({
    String? id,
    String? email,
    String? businessName,
    String? logoPath,
    UserSettings? settings,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      businessName: businessName ?? this.businessName,
      logoPath: logoPath ?? this.logoPath,
      settings: settings ?? this.settings,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

// User Settings Model
class UserSettings {
  final String currency;
  final String currencySymbol;
  final double defaultTaxRate;
  final String templateTheme;
  final BusinessInfo businessInfo;
  final bool darkMode;
  final String language;

  UserSettings({
    required this.currency,
    required this.currencySymbol,
    required this.defaultTaxRate,
    required this.templateTheme,
    required this.businessInfo,
    this.darkMode = false,
    this.language = 'en',
  });

  factory UserSettings.fromJson(Map<String, dynamic> json) {
    return UserSettings(
      currency: json['currency'] ?? 'USD',
      currencySymbol: json['currency_symbol'] ?? '\$',
      defaultTaxRate: (json['default_tax_rate'] ?? 18.0).toDouble(),
      templateTheme: json['template_theme'] ?? 'professional',
      businessInfo: BusinessInfo.fromJson(json['business_info'] ?? {}),
      darkMode: json['dark_mode'] ?? false,
      language: json['language'] ?? 'en',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currency': currency,
      'currency_symbol': currencySymbol,
      'default_tax_rate': defaultTaxRate,
      'template_theme': templateTheme,
      'business_info': businessInfo.toJson(),
      'dark_mode': darkMode,
      'language': language,
    };
  }

  UserSettings copyWith({
    String? currency,
    String? currencySymbol,
    double? defaultTaxRate,
    String? templateTheme,
    BusinessInfo? businessInfo,
    bool? darkMode,
    String? language,
  }) {
    return UserSettings(
      currency: currency ?? this.currency,
      currencySymbol: currencySymbol ?? this.currencySymbol,
      defaultTaxRate: defaultTaxRate ?? this.defaultTaxRate,
      templateTheme: templateTheme ?? this.templateTheme,
      businessInfo: businessInfo ?? this.businessInfo,
      darkMode: darkMode ?? this.darkMode,
      language: language ?? this.language,
    );
  }
}

// Business Info Model
class BusinessInfo {
  final String name;
  final String address;
  final String city;
  final String state;
  final String country;
  final String zipCode;
  final String phone;
  final String email;
  final String website;
  final String taxId;
  final String registrationNumber;

  BusinessInfo({
    this.name = '',
    this.address = '',
    this.city = '',
    this.state = '',
    this.country = '',
    this.zipCode = '',
    this.phone = '',
    this.email = '',
    this.website = '',
    this.taxId = '',
    this.registrationNumber = '',
  });

  factory BusinessInfo.fromJson(Map<String, dynamic> json) {
    return BusinessInfo(
      name: json['name'] ?? '',
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      country: json['country'] ?? '',
      zipCode: json['zip_code'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      website: json['website'] ?? '',
      taxId: json['tax_id'] ?? '',
      registrationNumber: json['registration_number'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'address': address,
      'city': city,
      'state': state,
      'country': country,
      'zip_code': zipCode,
      'phone': phone,
      'email': email,
      'website': website,
      'tax_id': taxId,
      'registration_number': registrationNumber,
    };
  }

  BusinessInfo copyWith({
    String? name,
    String? address,
    String? city,
    String? state,
    String? country,
    String? zipCode,
    String? phone,
    String? email,
    String? website,
    String? taxId,
    String? registrationNumber,
  }) {
    return BusinessInfo(
      name: name ?? this.name,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      country: country ?? this.country,
      zipCode: zipCode ?? this.zipCode,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      website: website ?? this.website,
      taxId: taxId ?? this.taxId,
      registrationNumber: registrationNumber ?? this.registrationNumber,
    );
  }
}

// Customer Model
class Customer {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String address;
  final String city;
  final String state;
  final String country;
  final String zipCode;
  final String? notes;
  final DateTime createdAt;

  Customer({
    required this.id,
    required this.name,
    this.email = '',
    this.phone = '',
    this.address = '',
    this.city = '',
    this.state = '',
    this.country = '',
    this.zipCode = '',
    this.notes,
    required this.createdAt,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['id'],
      name: json['name'],
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      country: json['country'] ?? '',
      zipCode: json['zip_code'] ?? '',
      notes: json['notes'],
      createdAt: DateTime.fromMillisecondsSinceEpoch(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'city': city,
      'state': state,
      'country': country,
      'zip_code': zipCode,
      'notes': notes,
      'created_at': createdAt.millisecondsSinceEpoch,
    };
  }

  Customer copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? address,
    String? city,
    String? state,
    String? country,
    String? zipCode,
    String? notes,
    DateTime? createdAt,
  }) {
    return Customer(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      country: country ?? this.country,
      zipCode: zipCode ?? this.zipCode,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  String get fullAddress {
    List<String> addressParts = [];
    if (address.isNotEmpty) addressParts.add(address);
    if (city.isNotEmpty) addressParts.add(city);
    if (state.isNotEmpty) addressParts.add(state);
    if (zipCode.isNotEmpty) addressParts.add(zipCode);
    if (country.isNotEmpty) addressParts.add(country);
    return addressParts.join(', ');
  }
}

// Item Model
class Item {
  final String id;
  final String name;
  final String description;
  final double price;
  final double taxRate;
  final String unit;
  final String? category;
  final String? imagePath;
  final DateTime createdAt;

  Item({
    required this.id,
    required this.name,
    this.description = '',
    required this.price,
    this.taxRate = 0.0,
    this.unit = 'pcs',
    this.category,
    this.imagePath,
    required this.createdAt,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
      price: (json['price'] ?? 0.0).toDouble(),
      taxRate: (json['tax_rate'] ?? 0.0).toDouble(),
      unit: json['unit'] ?? 'pcs',
      category: json['category'],
      imagePath: json['image_path'],
      createdAt: DateTime.fromMillisecondsSinceEpoch(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'tax_rate': taxRate,
      'unit': unit,
      'category': category,
      'image_path': imagePath,
      'created_at': createdAt.millisecondsSinceEpoch,
    };
  }

  Item copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    double? taxRate,
    String? unit,
    String? category,
    String? imagePath,
    DateTime? createdAt,
  }) {
    return Item(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      taxRate: taxRate ?? this.taxRate,
      unit: unit ?? this.unit,
      category: category ?? this.category,
      imagePath: imagePath ?? this.imagePath,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

// Document Model
class Document {
  final String id;
  final String type;
  final String number;
  final String customerId;
  final DateTime date;
  final DateTime? dueDate;
  final String status;
  final String currency;
  final String currencySymbol;
  final List<DocumentItem> items;
  final double subtotal;
  final double taxAmount;
  final double discountAmount;
  final double total;
  final String? notes;
  final String? terms;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Document({
    required this.id,
    required this.type,
    required this.number,
    required this.customerId,
    required this.date,
    this.dueDate,
    required this.status,
    required this.currency,
    required this.currencySymbol,
    this.items = const [],
    required this.subtotal,
    required this.taxAmount,
    this.discountAmount = 0.0,
    required this.total,
    this.notes,
    this.terms,
    required this.createdAt,
    this.updatedAt,
  });

  factory Document.fromJson(Map<String, dynamic> json) {
    return Document(
      id: json['id'],
      type: json['type'],
      number: json['number'],
      customerId: json['customer_id'],
      date: DateTime.fromMillisecondsSinceEpoch(json['date']),
      dueDate: json['due_date'] != null 
        ? DateTime.fromMillisecondsSinceEpoch(json['due_date'])
        : null,
      status: json['status'],
      currency: json['currency'],
      currencySymbol: json['currency_symbol'],
      items: json['items'] != null 
        ? (json['items'] as List).map((item) => DocumentItem.fromJson(item)).toList()
        : [],
      subtotal: (json['subtotal'] ?? 0.0).toDouble(),
      taxAmount: (json['tax_amount'] ?? 0.0).toDouble(),
      discountAmount: (json['discount_amount'] ?? 0.0).toDouble(),
      total: (json['total'] ?? 0.0).toDouble(),
      notes: json['notes'],
      terms: json['terms'],
      createdAt: DateTime.fromMillisecondsSinceEpoch(json['created_at']),
      updatedAt: json['updated_at'] != null 
        ? DateTime.fromMillisecondsSinceEpoch(json['updated_at'])
        : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'number': number,
      'customer_id': customerId,
      'date': date.millisecondsSinceEpoch,
      'due_date': dueDate?.millisecondsSinceEpoch,
      'status': status,
      'currency': currency,
      'currency_symbol': currencySymbol,
      'items': items.map((item) => item.toJson()).toList(),
      'subtotal': subtotal,
      'tax_amount': taxAmount,
      'discount_amount': discountAmount,
      'total': total,
      'notes': notes,
      'terms': terms,
      'created_at': createdAt.millisecondsSinceEpoch,
      'updated_at': updatedAt?.millisecondsSinceEpoch,
    };
  }

  Document copyWith({
    String? id,
    String? type,
    String? number,
    String? customerId,
    DateTime? date,
    DateTime? dueDate,
    String? status,
    String? currency,
    String? currencySymbol,
    List<DocumentItem>? items,
    double? subtotal,
    double? taxAmount,
    double? discountAmount,
    double? total,
    String? notes,
    String? terms,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Document(
      id: id ?? this.id,
      type: type ?? this.type,
      number: number ?? this.number,
      customerId: customerId ?? this.customerId,
      date: date ?? this.date,
      dueDate: dueDate ?? this.dueDate,
      status: status ?? this.status,
      currency: currency ?? this.currency,
      currencySymbol: currencySymbol ?? this.currencySymbol,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      taxAmount: taxAmount ?? this.taxAmount,
      discountAmount: discountAmount ?? this.discountAmount,
      total: total ?? this.total,
      notes: notes ?? this.notes,
      terms: terms ?? this.terms,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

// Document Item Model
class DocumentItem {
  final String id;
  final String documentId;
  final String itemId;
  final String name;
  final String description;
  final double quantity;
  final double unitPrice;
  final double discount;
  final double taxRate;
  final double total;
  final String unit;

  DocumentItem({
    required this.id,
    required this.documentId,
    required this.itemId,
    required this.name,
    this.description = '',
    required this.quantity,
    required this.unitPrice,
    this.discount = 0.0,
    this.taxRate = 0.0,
    required this.total,
    this.unit = 'pcs',
  });

  factory DocumentItem.fromJson(Map<String, dynamic> json) {
    return DocumentItem(
      id: json['id'],
      documentId: json['document_id'],
      itemId: json['item_id'],
      name: json['name'],
      description: json['description'] ?? '',
      quantity: (json['quantity'] ?? 1.0).toDouble(),
      unitPrice: (json['unit_price'] ?? 0.0).toDouble(),
      discount: (json['discount'] ?? 0.0).toDouble(),
      taxRate: (json['tax_rate'] ?? 0.0).toDouble(),
      total: (json['total'] ?? 0.0).toDouble(),
      unit: json['unit'] ?? 'pcs',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'document_id': documentId,
      'item_id': itemId,
      'name': name,
      'description': description,
      'quantity': quantity,
      'unit_price': unitPrice,
      'discount': discount,
      'tax_rate': taxRate,
      'total': total,
      'unit': unit,
    };
  }

  DocumentItem copyWith({
    String? id,
    String? documentId,
    String? itemId,
    String? name,
    String? description,
    double? quantity,
    double? unitPrice,
    double? discount,
    double? taxRate,
    double? total,
    String? unit,
  }) {
    return DocumentItem(
      id: id ?? this.id,
      documentId: documentId ?? this.documentId,
      itemId: itemId ?? this.itemId,
      name: name ?? this.name,
      description: description ?? this.description,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      discount: discount ?? this.discount,
      taxRate: taxRate ?? this.taxRate,
      total: total ?? this.total,
      unit: unit ?? this.unit,
    );
  }

  // Calculate total including tax and discount
  double calculateTotal() {
    double lineTotal = quantity * unitPrice;
    double discountAmount = discount;
    double afterDiscount = lineTotal - discountAmount;
    double taxAmount = afterDiscount * (taxRate / 100);
    return afterDiscount + taxAmount;
  }
}

// Auth Response Model
class AuthResponse {
  final bool success;
  final String? token;
  final User? user;
  final String? message;
  final String? error;

  AuthResponse({
    required this.success,
    this.token,
    this.user,
    this.message,
    this.error,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      success: json['success'] ?? false,
      token: json['token'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      message: json['message'],
      error: json['error'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'token': token,
      'user': user?.toJson(),
      'message': message,
      'error': error,
    };
  }
}

// User Registration Model
class UserRegistration {
  final String email;
  final String password;
  final String businessName;
  final String firstName;
  final String lastName;
  final String phone;
  final String country;

  UserRegistration({
    required this.email,
    required this.password,
    required this.businessName,
    required this.firstName,
    required this.lastName,
    this.phone = '',
    this.country = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'business_name': businessName,
      'first_name': firstName,
      'last_name': lastName,
      'phone': phone,
      'country': country,
    };
  }
}

// Dashboard Stats Model
class DashboardStats {
  final double totalRevenue;
  final double pendingAmount;
  final int totalCustomers;
  final int totalDocuments;
  final int overdueInvoices;
  final double monthlyRevenue;
  final double yearlyRevenue;
  final List<RevenueData> revenueChart;

  DashboardStats({
    required this.totalRevenue,
    required this.pendingAmount,
    required this.totalCustomers,
    required this.totalDocuments,
    required this.overdueInvoices,
    required this.monthlyRevenue,
    required this.yearlyRevenue,
    required this.revenueChart,
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    return DashboardStats(
      totalRevenue: (json['total_revenue'] ?? 0.0).toDouble(),
      pendingAmount: (json['pending_amount'] ?? 0.0).toDouble(),
      totalCustomers: json['total_customers'] ?? 0,
      totalDocuments: json['total_documents'] ?? 0,
      overdueInvoices: json['overdue_invoices'] ?? 0,
      monthlyRevenue: (json['monthly_revenue'] ?? 0.0).toDouble(),
      yearlyRevenue: (json['yearly_revenue'] ?? 0.0).toDouble(),
      revenueChart: json['revenue_chart'] != null
        ? (json['revenue_chart'] as List).map((data) => RevenueData.fromJson(data)).toList()
        : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_revenue': totalRevenue,
      'pending_amount': pendingAmount,
      'total_customers': totalCustomers,
      'total_documents': totalDocuments,
      'overdue_invoices': overdueInvoices,
      'monthly_revenue': monthlyRevenue,
      'yearly_revenue': yearlyRevenue,
      'revenue_chart': revenueChart.map((data) => data.toJson()).toList(),
    };
  }
}

// Revenue Data Model for Charts
class RevenueData {
  final String period;
  final double revenue;
  final double expenses;
  final int documents;
  final DateTime date;

  RevenueData({
    required this.period,
    required this.revenue,
    this.expenses = 0.0,
    this.documents = 0,
    required this.date,
  });

  factory RevenueData.fromJson(Map<String, dynamic> json) {
    return RevenueData(
      period: json['period'],
      revenue: (json['revenue'] ?? 0.0).toDouble(),
      expenses: (json['expenses'] ?? 0.0).toDouble(),
      documents: json['documents'] ?? 0,
      date: DateTime.parse(json['date']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'period': period,
      'revenue': revenue,
      'expenses': expenses,
      'documents': documents,
      'date': date.toIso8601String(),
    };
  }
}

// Document Filter Model
class DocumentFilter {
  final String? type;
  final String? status;
  final String? customerId;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? searchQuery;
  final String sortBy;
  final bool sortAscending;

  DocumentFilter({
    this.type,
    this.status,
    this.customerId,
    this.startDate,
    this.endDate,
    this.searchQuery,
    this.sortBy = 'created_at',
    this.sortAscending = false,
  });

  DocumentFilter copyWith({
    String? type,
    String? status,
    String? customerId,
    DateTime? startDate,
    DateTime? endDate,
    String? searchQuery,
    String? sortBy,
    bool? sortAscending,
  }) {
    return DocumentFilter(
      type: type ?? this.type,
      status: status ?? this.status,
      customerId: customerId ?? this.customerId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      searchQuery: searchQuery ?? this.searchQuery,
      sortBy: sortBy ?? this.sortBy,
      sortAscending: sortAscending ?? this.sortAscending,
    );
  }

  Map<String, dynamic> toQueryParams() {
    Map<String, dynamic> params = {};
    if (type != null) params['type'] = type;
    if (status != null) params['status'] = status;
    if (customerId != null) params['customer_id'] = customerId;
    if (startDate != null) params['start_date'] = startDate!.millisecondsSinceEpoch;
    if (endDate != null) params['end_date'] = endDate!.millisecondsSinceEpoch;
    if (searchQuery != null && searchQuery!.isNotEmpty) params['search'] = searchQuery;
    params['sort_by'] = sortBy;
    params['sort_ascending'] = sortAscending;
    return params;
  }
}

// API Response Model
class ApiResponse<T> {
  final bool success;
  final T? data;
  final String? message;
  final String? error;
  final int? statusCode;

  ApiResponse({
    required this.success,
    this.data,
    this.message,
    this.error,
    this.statusCode,
  });

  factory ApiResponse.success(T data, {String? message}) {
    return ApiResponse<T>(
      success: true,
      data: data,
      message: message,
    );
  }

  factory ApiResponse.error(String error, {int? statusCode}) {
    return ApiResponse<T>(
      success: false,
      error: error,
      statusCode: statusCode,
    );
  }

  factory ApiResponse.fromJson(Map<String, dynamic> json, T Function(dynamic) fromJsonT) {
    return ApiResponse<T>(
      success: json['success'] ?? false,
      data: json['data'] != null ? fromJsonT(json['data']) : null,
      message: json['message'],
      error: json['error'],
      statusCode: json['status_code'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data,
      'message': message,
      'error': error,
      'status_code': statusCode,
    };
  }
}

// Template Model
class DocumentTemplate {
  final String id;
  final String name;
  final String description;
  final String category;
  final Map<String, dynamic> settings;
  final bool isPremium;
  final String previewImageUrl;

  DocumentTemplate({
    required this.id,
    required this.name,
    required this.description,
    this.category = 'business',
    required this.settings,
    this.isPremium = false,
    required this.previewImageUrl,
  });

  factory DocumentTemplate.fromJson(Map<String, dynamic> json) {
    return DocumentTemplate(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      category: json['category'] ?? 'business',
      settings: json['settings'] ?? {},
      isPremium: json['is_premium'] ?? false,
      previewImageUrl: json['preview_image_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'category': category,
      'settings': settings,
      'is_premium': isPremium,
      'preview_image_url': previewImageUrl,
    };
  }
}