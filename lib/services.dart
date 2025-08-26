// // PART 1 of 4 - Replace your MockApiService class with this complete version
// // Copy this part first, then add the remaining parts below it

// import 'dart:math';
// import 'constants.dart';
// import 'models.dart';
// import 'utils.dart';

// class MockApiService {
//   static final Random _random = Random();
//   static String? _currentUserToken;
//   static User? _currentUser;
  
//   // In-memory storage (no SQLite)
//   static List<Customer> _customers = [];
//   static List<Item> _items = [];
//   static List<Document> _documents = [];
//   static List<User> _users = [];
//   static bool _isInitialized = false;

//   // Initialize mock data
//   static void _initializeMockData() {
//     if (_isInitialized) return;
    
//     // Create demo user
//     final demoUser = User(
//       id: _generateId(),
//       email: 'demo@test.com',
//       businessName: 'Demo Business Inc',
//       settings: UserSettings(
//         currency: AppConstants.defaultCurrency,
//         currencySymbol: AppConstants.defaultCurrencySymbol,
//         defaultTaxRate: AppConstants.defaultTaxRate,
//         templateTheme: 'professional',
//         businessInfo: BusinessInfo(
//           name: 'Demo Business Inc',
//           address: '123 Business Street',
//           city: 'New York',
//           state: 'NY',
//           country: 'USA',
//           zipCode: '10001',
//           phone: '+1 (555) 123-4567',
//           email: 'demo@test.com',
//           website: 'www.demobusiness.com',
//           taxId: 'TX123456789',
//           registrationNumber: 'REG987654321',
//         ),
//       ),
//       createdAt: DateTime.now().subtract(const Duration(days: 30)),
//     );
//     _users.add(demoUser);

//     // Create sample customers
//     _customers = [
//       Customer(
//         id: _generateId(),
//         name: 'Apple Inc.',
//         email: 'contact@apple.com',
//         phone: '+1 (408) 996-1010',
//         address: '1 Apple Park Way',
//         city: 'Cupertino',
//         state: 'CA',
//         country: 'USA',
//         zipCode: '95014',
//         notes: 'Premium technology client. Always pays on time.',
//         createdAt: DateTime.now().subtract(const Duration(days: 45)),
//       ),
//       Customer(
//         id: _generateId(),
//         name: 'Microsoft Corporation',
//         email: 'vendors@microsoft.com',
//         phone: '+1 (425) 882-8080',
//         address: '1 Microsoft Way',
//         city: 'Redmond',
//         state: 'WA',
//         country: 'USA',
//         zipCode: '98052',
//         notes: 'Large enterprise client. Requires detailed invoicing.',
//         createdAt: DateTime.now().subtract(const Duration(days: 40)),
//       ),
//       Customer(
//         id: _generateId(),
//         name: 'Tesla Motors',
//         email: 'accounting@tesla.com',
//         phone: '+1 (512) 516-8177',
//         address: '1 Tesla Road',
//         city: 'Austin',
//         state: 'TX',
//         country: 'USA',
//         zipCode: '78725',
//         notes: 'Innovative automotive company. Fast decision making.',
//         createdAt: DateTime.now().subtract(const Duration(days: 35)),
//       ),
//       Customer(
//         id: _generateId(),
//         name: 'Amazon Web Services',
//         email: 'billing@aws.com',
//         phone: '+1 (206) 266-1000',
//         address: '410 Terry Avenue North',
//         city: 'Seattle',
//         state: 'WA',
//         country: 'USA',
//         zipCode: '98109',
//         notes: 'Cloud services leader. Prefers electronic payments.',
//         createdAt: DateTime.now().subtract(const Duration(days: 30)),
//       ),
//       Customer(
//         id: _generateId(),
//         name: 'Startup Innovators LLC',
//         email: 'finance@startupinnovators.com',
//         phone: '+1 (555) 987-6543',
//         address: '456 Innovation Drive',
//         city: 'San Francisco',
//         state: 'CA',
//         country: 'USA',
//         zipCode: '94105',
//         notes: 'Growing startup. Budget conscious but reliable.',
//         createdAt: DateTime.now().subtract(const Duration(days: 25)),
//       ),
//     ];
// // PART 2 of 4 - Add this code after Part 1
    
//     // Create sample items
//     _items = [
//       Item(
//         id: _generateId(),
//         name: 'Web Application Development',
//         description: 'Full-stack web application development using modern frameworks',
//         price: 125.00,
//         taxRate: 8.25,
//         unit: 'hour',
//         category: 'Software Development',
//         createdAt: DateTime.now().subtract(const Duration(days: 30)),
//       ),
//       Item(
//         id: _generateId(),
//         name: 'Mobile App Development',
//         description: 'Native iOS and Android mobile application development',
//         price: 150.00,
//         taxRate: 8.25,
//         unit: 'hour',
//         category: 'Software Development',
//         createdAt: DateTime.now().subtract(const Duration(days: 29)),
//       ),
//       Item(
//         id: _generateId(),
//         name: 'UI/UX Design Services',
//         description: 'User interface and experience design for digital products',
//         price: 95.00,
//         taxRate: 8.25,
//         unit: 'hour',
//         category: 'Design',
//         createdAt: DateTime.now().subtract(const Duration(days: 28)),
//       ),
//       Item(
//         id: _generateId(),
//         name: 'Database Design & Optimization',
//         description: 'Database architecture design and performance optimization',
//         price: 140.00,
//         taxRate: 8.25,
//         unit: 'hour',
//         category: 'Database Services',
//         createdAt: DateTime.now().subtract(const Duration(days: 27)),
//       ),
//       Item(
//         id: _generateId(),
//         name: 'Cloud Infrastructure Setup',
//         description: 'AWS/Azure cloud infrastructure deployment and configuration',
//         price: 160.00,
//         taxRate: 8.25,
//         unit: 'hour',
//         category: 'Cloud Services',
//         createdAt: DateTime.now().subtract(const Duration(days: 26)),
//       ),
//       Item(
//         id: _generateId(),
//         name: 'Technical Consultation',
//         description: 'Expert technical advice and architectural recommendations',
//         price: 175.00,
//         taxRate: 8.25,
//         unit: 'hour',
//         category: 'Consulting',
//         createdAt: DateTime.now().subtract(const Duration(days: 25)),
//       ),
//       Item(
//         id: _generateId(),
//         name: 'Project Management',
//         description: 'End-to-end project management and coordination services',
//         price: 110.00,
//         taxRate: 8.25,
//         unit: 'hour',
//         category: 'Management',
//         createdAt: DateTime.now().subtract(const Duration(days: 24)),
//       ),
//       Item(
//         id: _generateId(),
//         name: 'Software License (Annual)',
//         description: 'Annual license for proprietary software solution',
//         price: 2500.00,
//         taxRate: 8.25,
//         unit: 'license',
//         category: 'Software',
//         createdAt: DateTime.now().subtract(const Duration(days: 22)),
//       ),
//       Item(
//         id: _generateId(),
//         name: 'Premium Support Package',
//         description: '24/7 premium technical support with guaranteed response times',
//         price: 500.00,
//         taxRate: 8.25,
//         unit: 'month',
//         category: 'Support',
//         createdAt: DateTime.now().subtract(const Duration(days: 21)),
//       ),
//       Item(
//         id: _generateId(),
//         name: 'Training Workshop',
//         description: 'On-site or remote training workshop for team development',
//         price: 1200.00,
//         taxRate: 8.25,
//         unit: 'day',
//         category: 'Training',
//         createdAt: DateTime.now().subtract(const Duration(days: 20)),
//       ),
//     ];
// class ValidationService {
//   static String? validateEmail(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Email is required';
//     }
//     if (!RegExp(ValidationPatterns.emailPattern).hasMatch(value)) {
//       return 'Please enter a valid email';
//     }
//     return null;
//   }

//   static String? validatePassword(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Password is required';
//     }
//     if (value.length < 6) {
//       return 'Password must be at least 6 characters';
//     }
//     return null;
//   }

//   static String? validatePhone(String? value) {
//     if (value != null && value.isNotEmpty) {
//       if (!RegExp(ValidationPatterns.phonePattern).hasMatch(value)) {
//         return 'Please enter a valid phone number';
//       }
//     }
//     return null;
//   }

//   static String? validateRequired(String? value, String fieldName) {
//     if (value == null || value.isEmpty) {
//       return '$fieldName is required';
//     }
//     return null;
//   }

//   static String? validateNumber(String? value, String fieldName) {
//     if (value == null || value.isEmpty) {
//       return '$fieldName is required';
//     }
//     if (double.tryParse(value) == null) {
//       return 'Please enter a valid number';
//     }
//     return null;
//   }

//   static String? validateAmount(String? value, String fieldName) {
//     if (value == null || value.isEmpty) {
//       return '$fieldName is required';
//     }
//     final amount = double.tryParse(value);
//     if (amount == null || amount < 0) {
//       return 'Please enter a valid amount';
//     }
//     return null;
//   }

//   static String? validatePercentage(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Percentage is required';
//     }
//     final percentage = double.tryParse(value);
//     if (percentage == null || percentage < 0 || percentage > 100) {
//       return 'Please enter a percentage between 0-100';
//     }
//     return null;
//   }
// }

// // Database Service
// class DatabaseService {
//   static String generateId() {
//     return DateTime.now().millisecondsSinceEpoch.toString() + 
//            Random().nextInt(1000).toString();
//   }
// }

// // Storage Service
// class StorageService {
//   static Future<Map<String, dynamic>> backupData() async {
//     // Mock implementation
//     await Future.delayed(const Duration(seconds: 2));
//     return {
//       'customers': [],
//       'items': [],
//       'documents': [],
//       'backup_date': DateTime.now().toIso8601String(),
//     };
//   }

//   static Future<void> restoreData(Map<String, dynamic> backupData) async {
//     // Mock implementation
//     await Future.delayed(const Duration(seconds: 2));
//   }
// }
//     // Create sample documents
//     final statuses = ['Draft', 'Sent', 'Viewed', 'Paid', 'Accepted', 'Overdue'];
//     final notes = [
//       'Thank you for your business! We look forward to working with you.',
//       'Please review the attached proposal and let us know if you have any questions.',
//       'This quote is valid for 30 days from the date issued.',
//       'All work will be completed according to the agreed timeline.',
//       'Payment terms: Net 30 days. Late payments may incur additional charges.',
//     ];
//     final terms = [
//       'Payment due within 30 days of invoice date. Late payments subject to 1.5% monthly service charge.',
//       'Net 15 payment terms. Work begins upon signed agreement and 50% deposit.',
//       'Payment due upon completion. All materials and labor included unless otherwise specified.',
//       'Standard payment terms: 2% discount if paid within 10 days, otherwise net 30.',
//       'Monthly billing cycle. Services provided on retainer basis with monthly reconciliation.',
//     ];

//     for (int i = 0; i < 15; i++) {
//       final customer = _customers[_random.nextInt(_customers.length)];
//       final documentType = AppConstants.documentTypes[_random.nextInt(AppConstants.documentTypes.length)];
//       final status = statuses[_random.nextInt(statuses.length)];
      
//       List<DocumentItem> documentItems = [];
//       int itemCount = _random.nextInt(4) + 1; // 1-4 items per document
      
//       for (int j = 0; j < itemCount; j++) {
//         final item = _items[_random.nextInt(_items.length)];
//         double quantity;
        
//         // More realistic quantities based on item type
//         if (item.unit == 'hour') {
//           quantity = (_random.nextInt(40) + 5).toDouble(); // 5-45 hours
//         } else if (item.unit == 'day') {
//           quantity = (_random.nextInt(10) + 1).toDouble(); // 1-10 days
//         } else if (item.unit == 'month') {
//           quantity = (_random.nextInt(12) + 1).toDouble(); // 1-12 months
//         } else {
//           quantity = (_random.nextInt(5) + 1).toDouble(); // 1-5 for others
//         }

//         final documentItem = DocumentItem(
//           id: _generateId(),
//           documentId: '',
//           itemId: item.id,
//           name: item.name,
//           description: item.description,
//           quantity: quantity,
//           unitPrice: item.price,
//           discount: 0,
//           taxRate: item.taxRate,
//           total: quantity * item.price * (1 + item.taxRate / 100),
//           unit: item.unit,
//         );
//         documentItems.add(documentItem);
//       }

//       double subtotal = documentItems.fold(0, (sum, item) => sum + (item.quantity * item.unitPrice));
//       double taxAmount = documentItems.fold(0, (sum, item) => sum + (item.quantity * item.unitPrice * item.taxRate / 100));
//       double total = subtotal + taxAmount;

//       DateTime docDate = DateTime.now().subtract(Duration(days: _random.nextInt(90) + 1));
//       DateTime? dueDate;
//       if (documentType == 'Invoice' || documentType == 'Bill') {
//         dueDate = docDate.add(const Duration(days: 30));
//       }

//       final documentId = _generateId();
//       final document = Document(
//         id: documentId,
//         type: documentType,
//         number: '${documentType.substring(0, 3).toUpperCase()}-${(i + 1).toString().padLeft(4, '0')}',
//         customerId: customer.id,
//         date: docDate,
//         dueDate: dueDate,
//         status: status,
//         currency: AppConstants.defaultCurrency,
//         currencySymbol: AppConstants.defaultCurrencySymbol,
//         items: documentItems.map((item) => item.copyWith(documentId: documentId)).toList(),
//         subtotal: subtotal,
//         taxAmount: taxAmount,
//         discountAmount: 0,
//         total: total,
//         notes: notes[_random.nextInt(notes.length)],
//         terms: terms[_random.nextInt(terms.length)],
//         createdAt: docDate,
//         updatedAt: docDate.add(Duration(hours: _random.nextInt(24))),
//       );

//       _documents.add(document);
//     }

//     _isInitialized = true;
//     print('Mock data initialized: ${_customers.length} customers, ${_items.length} items, ${_documents.length} documents');
//   }


// // PART 3 of 4 - Add this code after Part 2

//   // Authentication
//   static Future<AuthResponse> login(String email, String password) async {
//     await Future.delayed(AppConstants.apiDelay);
    
//     try {
//       _initializeMockData();
      
//       // Demo credentials
//       if (email.toLowerCase() == 'demo@test.com' && password == 'password') {
//         final user = _users.firstWhere((u) => u.email.toLowerCase() == email.toLowerCase());
//         _currentUserToken = _generateId();
//         _currentUser = user;
        
//         return AuthResponse(
//           success: true,
//           token: _currentUserToken,
//           user: user,
//           message: 'Demo login successful',
//         );
//       }
      
//       // Check if user exists in memory
//       try {
//         final user = _users.firstWhere((u) => u.email.toLowerCase() == email.toLowerCase());
//         if (password.length >= 6) {
//           _currentUserToken = _generateId();
//           _currentUser = user;
          
//           return AuthResponse(
//             success: true,
//             token: _currentUserToken,
//             user: user,
//             message: 'Login successful',
//           );
//         }
//       } catch (e) {
//         // User not found, continue to error message
//       }
      
//       return AuthResponse(
//         success: false,
//         error: 'Invalid credentials. Try: demo@test.com / password',
//       );
//     } catch (e) {
//       return AuthResponse(
//         success: false,
//         error: 'Login failed: ${e.toString()}',
//       );
//     }
//   }

//   static Future<AuthResponse> register(UserRegistration registration) async {
//     await Future.delayed(AppConstants.apiDelay);
    
//     try {
//       _initializeMockData();
      
//       // Check if user already exists
//       try {
//         _users.firstWhere((u) => u.email.toLowerCase() == registration.email.toLowerCase());
//         return AuthResponse(
//           success: false,
//           error: 'User with this email already exists',
//         );
//       } catch (e) {
//         // User doesn't exist, continue with registration
//       }
      
//       final user = User(
//         id: _generateId(),
//         email: registration.email,
//         businessName: registration.businessName,
//         settings: UserSettings(
//           currency: AppConstants.defaultCurrency,
//           currencySymbol: AppConstants.defaultCurrencySymbol,
//           defaultTaxRate: AppConstants.defaultTaxRate,
//           templateTheme: 'professional',
//           businessInfo: BusinessInfo(
//             name: registration.businessName,
//             phone: registration.phone,
//             email: registration.email,
//           ),
//         ),
//         createdAt: DateTime.now(),
//       );

//       _users.add(user);
//       _currentUserToken = _generateId();
//       _currentUser = user;

//       return AuthResponse(
//         success: true,
//         token: _currentUserToken,
//         user: user,
//         message: 'Registration successful',
//       );
//     } catch (e) {
//       return AuthResponse(
//         success: false,
//         error: 'Registration failed: ${e.toString()}',
//       );
//     }
//   }

//   static Future<void> logout() async {
//     await Future.delayed(AppConstants.shortApiDelay);
//     _currentUserToken = null;
//     _currentUser = null;
//   }

//   static bool get isLoggedIn => _currentUserToken != null && _currentUser != null;
//   static User? get currentUser => _currentUser;

//   // Documents
//   static Future<ApiResponse<List<Document>>> getDocuments({String? type, String? status}) async {
//     await Future.delayed(AppConstants.shortApiDelay);
    
//     try {
//       _initializeMockData();
//       List<Document> filtered = List.from(_documents);
      
//       if (type != null) {
//         filtered = filtered.where((doc) => doc.type == type).toList();
//       }
      
//       if (status != null) {
//         filtered = filtered.where((doc) => doc.status == status).toList();
//       }
      
//       // Sort by creation date (newest first)
//       filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      
//       return ApiResponse.success(filtered);
//     } catch (e) {
//       return ApiResponse.error('Failed to fetch documents: ${e.toString()}');
//     }
//   }

//   static Future<ApiResponse<Document>> createDocument(Document document) async {
//     await Future.delayed(AppConstants.apiDelay);
    
//     try {
//       final newDocument = document.copyWith(
//         id: _generateId(),
//         number: '${document.type.substring(0, 3).toUpperCase()}-${(_documents.length + 1).toString().padLeft(4, '0')}',
//         createdAt: DateTime.now(),
//         updatedAt: DateTime.now(),
//       );

//       // Update document items with the document ID
//       final updatedItems = newDocument.items.map((item) => 
//         item.copyWith(documentId: newDocument.id)
//       ).toList();
      
//       final finalDocument = newDocument.copyWith(items: updatedItems);
//       _documents.insert(0, finalDocument);
      
//       return ApiResponse.success(finalDocument, message: 'Document created successfully');
//     } catch (e) {
//       return ApiResponse.error('Failed to create document: ${e.toString()}');
//     }
//   }

//   static Future<ApiResponse<Document>> updateDocument(String id, Document document) async {
//     await Future.delayed(AppConstants.apiDelay);
    
//     try {
//       final index = _documents.indexWhere((doc) => doc.id == id);
//       if (index != -1) {
//         final updatedDocument = document.copyWith(
//           id: id,
//           updatedAt: DateTime.now(),
//         );
//         _documents[index] = updatedDocument;
//         return ApiResponse.success(_documents[index], message: 'Document updated successfully');
//       }
//       return ApiResponse.error('Document not found');
//     } catch (e) {
//       return ApiResponse.error('Failed to update document: ${e.toString()}');
//     }
//   }

//   static Future<ApiResponse<void>> deleteDocument(String id) async {
//     await Future.delayed(AppConstants.shortApiDelay);
    
//     try {
//       final removed = _documents.removeWhere((doc) => doc.id == id);
//       if (removed > 0) {
//         return ApiResponse.success(null, message: 'Document deleted successfully');
//       }
//       return ApiResponse.error('Document not found');
//     } catch (e) {
//       return ApiResponse.error('Failed to delete document: ${e.toString()}');
//     }
//   }

//   static Future<ApiResponse<Document>> convertQuoteToInvoice(String quoteId) async {
//     await Future.delayed(AppConstants.apiDelay);
    
//     try {
//       final quote = _documents.firstWhere((doc) => doc.id == quoteId);
//       final invoice = quote.copyWith(
//         id: _generateId(),
//         type: 'Invoice',
//         number: 'INV-${(_documents.length + 1).toString().padLeft(4, '0')}',
//         status: 'Draft',
//         createdAt: DateTime.now(),
//         updatedAt: DateTime.now(),
//       );

//       // Update document items with new document ID
//       final updatedItems = invoice.items.map((item) => 
//         item.copyWith(documentId: invoice.id)
//       ).toList();
      
//       final finalInvoice = invoice.copyWith(items: updatedItems);
//       _documents.insert(0, finalInvoice);
      
//       return ApiResponse.success(finalInvoice, message: 'Quote converted to invoice successfully');
//     } catch (e) {
//       return ApiResponse.error('Failed to convert quote: ${e.toString()}');
//     }
//   }


//   // Customers
//   static Future<ApiResponse<List<Customer>>> getCustomers() async {
//     await Future.delayed(AppConstants.shortApiDelay);
    
//     try {
//       _initializeMockData();
//       // Sort by creation date (newest first)
//       final sortedCustomers = List<Customer>.from(_customers);
//       sortedCustomers.sort((a, b) => b.createdAt.compareTo(a.createdAt));
//       return ApiResponse.success(sortedCustomers);
//     } catch (e) {
//       return ApiResponse.error('Failed to fetch customers: ${e.toString()}');
//     }
//   }

//   static Future<ApiResponse<Customer>> createCustomer(Customer customer) async {
//     await Future.delayed(AppConstants.apiDelay);
    
//     try {
//       final newCustomer = customer.copyWith(
//         id: _generateId(),
//         createdAt: DateTime.now(),
//       );

//       _customers.insert(0, newCustomer);
//       return ApiResponse.success(newCustomer, message: 'Customer created successfully');
//     } catch (e) {
//       return ApiResponse.error('Failed to create customer: ${e.toString()}');
//     }
//   }

//   static Future<ApiResponse<Customer>> updateCustomer(String id, Customer customer) async {
//     await Future.delayed(AppConstants.apiDelay);
    
//     try {
//       final index = _customers.indexWhere((c) => c.id == id);
//       if (index != -1) {
//         _customers[index] = customer.copyWith(id: id);
//         return ApiResponse.success(_customers[index], message: 'Customer updated successfully');
//       }
//       return ApiResponse.error('Customer not found');
//     } catch (e) {
//       return ApiResponse.error('Failed to update customer: ${e.toString()}');
//     }
//   }

//   static Future<ApiResponse<void>> deleteCustomer(String id) async {
//     await Future.delayed(AppConstants.shortApiDelay);
    
//     try {
//       final removed = _customers.removeWhere((c) => c.id == id);
//       if (removed > 0) {
//         return ApiResponse.success(null, message: 'Customer deleted successfully');
//       }
//       return ApiResponse.error('Customer not found');
//     } catch (e) {
//       return ApiResponse.error('Failed to delete customer: ${e.toString()}');
//     }
//   }

//   // Items
//   static Future<ApiResponse<List<Item>>> getItems() async {
//     await Future.delayed(AppConstants.shortApiDelay);
    
//     try {
//       _initializeMockData();
//       // Sort by creation date (newest first)
//       final sortedItems = List<Item>.from(_items);
//       sortedItems.sort((a, b) => b.createdAt.compareTo(a.createdAt));
//       return ApiResponse.success(sortedItems);
//     } catch (e) {
//       return ApiResponse.error('Failed to fetch items: ${e.toString()}');
//     }
//   }

//   static Future<ApiResponse<Item>> createItem(Item item) async {
//     await Future.delayed(AppConstants.apiDelay);
    
//     try {
//       final newItem = item.copyWith(
//         id: _generateId(),
//         createdAt: DateTime.now(),
//       );

//       _items.insert(0, newItem);
//       return ApiResponse.success(newItem, message: 'Item created successfully');
//     } catch (e) {
//       return ApiResponse.error('Failed to create item: ${e.toString()}');
//     }
//   }

//   static Future<ApiResponse<Item>> updateItem(String id, Item item) async {
//     await Future.delayed(AppConstants.apiDelay);
    
//     try {
//       final index = _items.indexWhere((i) => i.id == id);
//       if (index != -1) {
//         _items[index] = item.copyWith(id: id);
//         return ApiResponse.success(_items[index], message: 'Item updated successfully');
//       }
//       return ApiResponse.error('Item not found');
//     } catch (e) {
//       return ApiResponse.error('Failed to update item: ${e.toString()}');
//     }
//   }

//   static Future<ApiResponse<void>> deleteItem(String id) async {
//     await Future.delayed(AppConstants.shortApiDelay);
    
//     try {
//       final removed = _items.removeWhere((i) => i.id == id);
//       if (removed > 0) {
//         return ApiResponse.success(null, message: 'Item deleted successfully');
//       }
//       return ApiResponse.error('Item not found');
//     } catch (e) {
//       return ApiResponse.error('Failed to delete item: ${e.toString()}');
//     }
//   }

//   // Analytics
//   static Future<ApiResponse<DashboardStats>> getDashboardStats() async {
//     await Future.delayed(AppConstants.apiDelay);
    
//     try {
//       _initializeMockData();
      
//       double totalRevenue = 0;
//       double pendingAmount = 0;
//       int overdueInvoices = 0;
      
//       for (Document doc in _documents) {
//         if (doc.status == 'Paid') {
//           totalRevenue += doc.total;
//         } else if (doc.status == 'Sent' && doc.type == 'Invoice') {
//           pendingAmount += doc.total;
//         } else if (doc.status == 'Overdue') {
//           overdueInvoices++;
//         }
//       }

//       List<RevenueData> revenueChart = _generateRevenueChartData();
      
//       double monthlyRevenue = revenueChart.isNotEmpty ? revenueChart.last.revenue : 0;
//       double yearlyRevenue = revenueChart.fold(0, (sum, data) => sum + data.revenue);

//       final stats = DashboardStats(
//         totalRevenue: totalRevenue,
//         pendingAmount: pendingAmount,
//         totalCustomers: _customers.length,
//         totalDocuments: _documents.length,
//         overdueInvoices: overdueInvoices,
//         monthlyRevenue: monthlyRevenue,
//         yearlyRevenue: yearlyRevenue,
//         revenueChart: revenueChart,
//       );

//       return ApiResponse.success(stats);
//     } catch (e) {
//       return ApiResponse.error('Failed to fetch dashboard stats: ${e.toString()}');
//     }
//   }

//   static Future<ApiResponse<List<RevenueData>>> getRevenueChart(String period) async {
//     await Future.delayed(AppConstants.shortApiDelay);
    
//     try {
//       List<RevenueData> data = _generateRevenueChartData(period: period);
//       return ApiResponse.success(data);
//     } catch (e) {
//       return ApiResponse.error('Failed to fetch revenue chart: ${e.toString()}');
//     }
//   }

//   // Helper methods
//   static String _generateId() {
//     return DateTime.now().millisecondsSinceEpoch.toString() + _random.nextInt(1000).toString();
//   }

//   static List<RevenueData> _generateRevenueChartData({String period = 'monthly'}) {
//     List<RevenueData> data = [];
//     DateTime now = DateTime.now();
    
//     if (period == 'monthly') {
//       for (int i = 11; i >= 0; i--) {
//         DateTime date = DateTime(now.year, now.month - i, 1);
//         data.add(RevenueData(
//           period: '${date.month}/${date.year}',
//           revenue: _random.nextDouble() * 10000 + 5000,
//           expenses: _random.nextDouble() * 3000 + 1000,
//           documents: _random.nextInt(20) + 5,
//           date: date,
//         ));
//       }
//     } else if (period == 'yearly') {
//       for (int i = 4; i >= 0; i--) {
//         DateTime date = DateTime(now.year - i, 1, 1);
//         data.add(RevenueData(
//           period: date.year.toString(),
//           revenue: _random.nextDouble() * 100000 + 50000,
//           expenses: _random.nextDouble() * 30000 + 10000,
//           documents: _random.nextInt(200) + 50,
//           date: date,
//         ));
//       }
//     }
    
//     return data;
//   }
// }



//2


import 'dart:math';
import 'constants.dart';
import 'models.dart';
import 'utils.dart';

// Mock API Service with complete implementation
class MockApiService {
  static final Random _random = Random();
  static String? _currentUserToken;
  static User? _currentUser;
  
  // In-memory storage
  static List<Customer> _customers = [];
  static List<Item> _items = [];
  static List<Document> _documents = [];
  static List<User> _users = [];
  static bool _isInitialized = false;

  // Initialize mock data
  static void _initializeMockData() {
    if (_isInitialized) return;
    
    // Create demo user
    final demoUser = User(
      id: _generateId(),
      email: 'demo@test.com',
      businessName: 'Demo Business Inc',
      settings: UserSettings(
        currency: AppConstants.defaultCurrency,
        currencySymbol: AppConstants.defaultCurrencySymbol,
        defaultTaxRate: AppConstants.defaultTaxRate,
        templateTheme: 'professional',
        businessInfo: BusinessInfo(
          name: 'Demo Business Inc',
          address: '123 Business Street',
          city: 'New York',
          state: 'NY',
          country: 'USA',
          zipCode: '10001',
          phone: '+1 (555) 123-4567',
          email: 'demo@test.com',
          website: 'www.demobusiness.com',
          taxId: 'TX123456789',
          registrationNumber: 'REG987654321',
        ),
      ),
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
    );
    _users.add(demoUser);

    // Create sample customers
    _customers = [
      Customer(
        id: _generateId(),
        name: 'Apple Inc.',
        email: 'contact@apple.com',
        phone: '+1 (408) 996-1010',
        address: '1 Apple Park Way',
        city: 'Cupertino',
        state: 'CA',
        country: 'USA',
        zipCode: '95014',
        notes: 'Premium technology client. Always pays on time.',
        createdAt: DateTime.now().subtract(const Duration(days: 45)),
      ),
      Customer(
        id: _generateId(),
        name: 'Microsoft Corporation',
        email: 'vendors@microsoft.com',
        phone: '+1 (425) 882-8080',
        address: '1 Microsoft Way',
        city: 'Redmond',
        state: 'WA',
        country: 'USA',
        zipCode: '98052',
        notes: 'Large enterprise client. Requires detailed invoicing.',
        createdAt: DateTime.now().subtract(const Duration(days: 40)),
      ),
      Customer(
        id: _generateId(),
        name: 'Tesla Motors',
        email: 'accounting@tesla.com',
        phone: '+1 (512) 516-8177',
        address: '1 Tesla Road',
        city: 'Austin',
        state: 'TX',
        country: 'USA',
        zipCode: '78725',
        notes: 'Innovative automotive company. Fast decision making.',
        createdAt: DateTime.now().subtract(const Duration(days: 35)),
      ),
      Customer(
        id: _generateId(),
        name: 'Amazon Web Services',
        email: 'billing@aws.com',
        phone: '+1 (206) 266-1000',
        address: '410 Terry Avenue North',
        city: 'Seattle',
        state: 'WA',
        country: 'USA',
        zipCode: '98109',
        notes: 'Cloud services leader. Prefers electronic payments.',
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
      ),
      Customer(
        id: _generateId(),
        name: 'Startup Innovators LLC',
        email: 'finance@startupinnovators.com',
        phone: '+1 (555) 987-6543',
        address: '456 Innovation Drive',
        city: 'San Francisco',
        state: 'CA',
        country: 'USA',
        zipCode: '94105',
        notes: 'Growing startup. Budget conscious but reliable.',
        createdAt: DateTime.now().subtract(const Duration(days: 25)),
      ),
    ];

    // Create sample items
    _items = [
      Item(
        id: _generateId(),
        name: 'Web Application Development',
        description: 'Full-stack web application development using modern frameworks',
        price: 125.00,
        taxRate: 8.25,
        unit: 'hour',
        category: 'Software Development',
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
      ),
      Item(
        id: _generateId(),
        name: 'Mobile App Development',
        description: 'Native iOS and Android mobile application development',
        price: 150.00,
        taxRate: 8.25,
        unit: 'hour',
        category: 'Software Development',
        createdAt: DateTime.now().subtract(const Duration(days: 29)),
      ),
      Item(
        id: _generateId(),
        name: 'UI/UX Design Services',
        description: 'User interface and experience design for digital products',
        price: 95.00,
        taxRate: 8.25,
        unit: 'hour',
        category: 'Design',
        createdAt: DateTime.now().subtract(const Duration(days: 28)),
      ),
      Item(
        id: _generateId(),
        name: 'Database Design & Optimization',
        description: 'Database architecture design and performance optimization',
        price: 140.00,
        taxRate: 8.25,
        unit: 'hour',
        category: 'Database Services',
        createdAt: DateTime.now().subtract(const Duration(days: 27)),
      ),
      Item(
        id: _generateId(),
        name: 'Cloud Infrastructure Setup',
        description: 'AWS/Azure cloud infrastructure deployment and configuration',
        price: 160.00,
        taxRate: 8.25,
        unit: 'hour',
        category: 'Cloud Services',
        createdAt: DateTime.now().subtract(const Duration(days: 26)),
      ),
      Item(
        id: _generateId(),
        name: 'Technical Consultation',
        description: 'Expert technical advice and architectural recommendations',
        price: 175.00,
        taxRate: 8.25,
        unit: 'hour',
        category: 'Consulting',
        createdAt: DateTime.now().subtract(const Duration(days: 25)),
      ),
      Item(
        id: _generateId(),
        name: 'Project Management',
        description: 'End-to-end project management and coordination services',
        price: 110.00,
        taxRate: 8.25,
        unit: 'hour',
        category: 'Management',
        createdAt: DateTime.now().subtract(const Duration(days: 24)),
      ),
      Item(
        id: _generateId(),
        name: 'Software License (Annual)',
        description: 'Annual license for proprietary software solution',
        price: 2500.00,
        taxRate: 8.25,
        unit: 'license',
        category: 'Software',
        createdAt: DateTime.now().subtract(const Duration(days: 22)),
      ),
      Item(
        id: _generateId(),
        name: 'Premium Support Package',
        description: '24/7 premium technical support with guaranteed response times',
        price: 500.00,
        taxRate: 8.25,
        unit: 'month',
        category: 'Support',
        createdAt: DateTime.now().subtract(const Duration(days: 21)),
      ),
      Item(
        id: _generateId(),
        name: 'Training Workshop',
        description: 'On-site or remote training workshop for team development',
        price: 1200.00,
        taxRate: 8.25,
        unit: 'day',
        category: 'Training',
        createdAt: DateTime.now().subtract(const Duration(days: 20)),
      ),
    ];

    // Create sample documents
    final statuses = ['Draft', 'Sent', 'Viewed', 'Paid', 'Accepted', 'Overdue'];
    final notes = [
      'Thank you for your business! We look forward to working with you.',
      'Please review the attached proposal and let us know if you have any questions.',
      'This quote is valid for 30 days from the date issued.',
      'All work will be completed according to the agreed timeline.',
      'Payment terms: Net 30 days. Late payments may incur additional charges.',
    ];
    final terms = [
      'Payment due within 30 days of invoice date. Late payments subject to 1.5% monthly service charge.',
      'Net 15 payment terms. Work begins upon signed agreement and 50% deposit.',
      'Payment due upon completion. All materials and labor included unless otherwise specified.',
      'Standard payment terms: 2% discount if paid within 10 days, otherwise net 30.',
      'Monthly billing cycle. Services provided on retainer basis with monthly reconciliation.',
    ];

    for (int i = 0; i < 15; i++) {
      final customer = _customers[_random.nextInt(_customers.length)];
      final documentType = AppConstants.documentTypes[_random.nextInt(AppConstants.documentTypes.length)];
      final status = statuses[_random.nextInt(statuses.length)];
      
      List<DocumentItem> documentItems = [];
      int itemCount = _random.nextInt(4) + 1; // 1-4 items per document
      
      for (int j = 0; j < itemCount; j++) {
        final item = _items[_random.nextInt(_items.length)];
        double quantity;
        
        // More realistic quantities based on item type
        if (item.unit == 'hour') {
          quantity = (_random.nextInt(40) + 5).toDouble(); // 5-45 hours
        } else if (item.unit == 'day') {
          quantity = (_random.nextInt(10) + 1).toDouble(); // 1-10 days
        } else if (item.unit == 'month') {
          quantity = (_random.nextInt(12) + 1).toDouble(); // 1-12 months
        } else {
          quantity = (_random.nextInt(5) + 1).toDouble(); // 1-5 for others
        }

        final documentItem = DocumentItem(
          id: _generateId(),
          documentId: '',
          itemId: item.id,
          name: item.name,
          description: item.description,
          quantity: quantity,
          unitPrice: item.price,
          discount: 0,
          taxRate: item.taxRate,
          total: quantity * item.price * (1 + item.taxRate / 100),
          unit: item.unit,
        );
        documentItems.add(documentItem);
      }

      double subtotal = documentItems.fold(0, (sum, item) => sum + (item.quantity * item.unitPrice));
      double taxAmount = documentItems.fold(0, (sum, item) => sum + (item.quantity * item.unitPrice * item.taxRate / 100));
      double total = subtotal + taxAmount;

      DateTime docDate = DateTime.now().subtract(Duration(days: _random.nextInt(90) + 1));
      DateTime? dueDate;
      if (documentType == 'Invoice' || documentType == 'Bill') {
        dueDate = docDate.add(const Duration(days: 30));
      }

      final documentId = _generateId();
      final document = Document(
        id: documentId,
        type: documentType,
        number: '${documentType.substring(0, 3).toUpperCase()}-${(i + 1).toString().padLeft(4, '0')}',
        customerId: customer.id,
        date: docDate,
        dueDate: dueDate,
        status: status,
        currency: AppConstants.defaultCurrency,
        currencySymbol: AppConstants.defaultCurrencySymbol,
        items: documentItems.map((item) => item.copyWith(documentId: documentId)).toList(),
        subtotal: subtotal,
        taxAmount: taxAmount,
        discountAmount: 0,
        total: total,
        notes: notes[_random.nextInt(notes.length)],
        terms: terms[_random.nextInt(terms.length)],
        createdAt: docDate,
        updatedAt: docDate.add(Duration(hours: _random.nextInt(24))),
      );

      _documents.add(document);
    }

    _isInitialized = true;
  }

  // Authentication
  static Future<AuthResponse> login(String email, String password) async {
    await Future.delayed(AppConstants.apiDelay);
    
    try {
      _initializeMockData();
      
      // Demo credentials
      if (email.toLowerCase() == 'demo@test.com' && password == 'password') {
        final user = _users.firstWhere((u) => u.email.toLowerCase() == email.toLowerCase());
        _currentUserToken = _generateId();
        _currentUser = user;
        
        return AuthResponse(
          success: true,
          token: _currentUserToken,
          user: user,
          message: 'Demo login successful',
        );
      }
      
      // Check if user exists in memory
      try {
        final user = _users.firstWhere((u) => u.email.toLowerCase() == email.toLowerCase());
        if (password.length >= 6) {
          _currentUserToken = _generateId();
          _currentUser = user;
          
          return AuthResponse(
            success: true,
            token: _currentUserToken,
            user: user,
            message: 'Login successful',
          );
        }
      } catch (e) {
        // User not found, continue to error message
      }
      
      return AuthResponse(
        success: false,
        error: 'Invalid credentials. Try: demo@test.com / password',
      );
    } catch (e) {
      return AuthResponse(
        success: false,
        error: 'Login failed: ${e.toString()}',
      );
    }
  }

  static Future<AuthResponse> register(UserRegistration registration) async {
    await Future.delayed(AppConstants.apiDelay);
    
    try {
      _initializeMockData();
      
      // Check if user already exists
      try {
        _users.firstWhere((u) => u.email.toLowerCase() == registration.email.toLowerCase());
        return AuthResponse(
          success: false,
          error: 'User with this email already exists',
        );
      } catch (e) {
        // User doesn't exist, continue with registration
      }
      
      final user = User(
        id: _generateId(),
        email: registration.email,
        businessName: registration.businessName,
        settings: UserSettings(
          currency: AppConstants.defaultCurrency,
          currencySymbol: AppConstants.defaultCurrencySymbol,
          defaultTaxRate: AppConstants.defaultTaxRate,
          templateTheme: 'professional',
          businessInfo: BusinessInfo(
            name: registration.businessName,
            phone: registration.phone,
            email: registration.email,
          ),
        ),
        createdAt: DateTime.now(),
      );

      _users.add(user);
      _currentUserToken = _generateId();
      _currentUser = user;

      return AuthResponse(
        success: true,
        token: _currentUserToken,
        user: user,
        message: 'Registration successful',
      );
    } catch (e) {
      return AuthResponse(
        success: false,
        error: 'Registration failed: ${e.toString()}',
      );
    }
  }

  static Future<void> logout() async {
    await Future.delayed(AppConstants.shortApiDelay);
    _currentUserToken = null;
    _currentUser = null;
  }

  static bool get isLoggedIn => _currentUserToken != null && _currentUser != null;
  static User? get currentUser => _currentUser;

  // Documents
  static Future<ApiResponse<List<Document>>> getDocuments({String? type, String? status}) async {
    await Future.delayed(AppConstants.shortApiDelay);
    
    try {
      _initializeMockData();
      List<Document> filtered = List.from(_documents);
      
      if (type != null) {
        filtered = filtered.where((doc) => doc.type == type).toList();
      }
      
      if (status != null) {
        filtered = filtered.where((doc) => doc.status == status).toList();
      }
      
      // Sort by creation date (newest first)
      filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      
      return ApiResponse.success(filtered);
    } catch (e) {
      return ApiResponse.error('Failed to fetch documents: ${e.toString()}');
    }
  }

  static Future<ApiResponse<Document>> createDocument(Document document) async {
    await Future.delayed(AppConstants.apiDelay);
    
    try {
      final newDocument = document.copyWith(
        id: _generateId(),
        number: '${document.type.substring(0, 3).toUpperCase()}-${(_documents.length + 1).toString().padLeft(4, '0')}',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Update document items with the document ID
      final updatedItems = newDocument.items.map((item) => 
        item.copyWith(documentId: newDocument.id)
      ).toList();
      
      final finalDocument = newDocument.copyWith(items: updatedItems);
      _documents.insert(0, finalDocument);
      
      return ApiResponse.success(finalDocument, message: 'Document created successfully');
    } catch (e) {
      return ApiResponse.error('Failed to create document: ${e.toString()}');
    }
  }

  static Future<ApiResponse<Document>> updateDocument(String id, Document document) async {
    await Future.delayed(AppConstants.apiDelay);
    
    try {
      final index = _documents.indexWhere((doc) => doc.id == id);
      if (index != -1) {
        final updatedDocument = document.copyWith(
          id: id,
          updatedAt: DateTime.now(),
        );
        _documents[index] = updatedDocument;
        return ApiResponse.success(_documents[index], message: 'Document updated successfully');
      }
      return ApiResponse.error('Document not found');
    } catch (e) {
      return ApiResponse.error('Failed to update document: ${e.toString()}');
    }
  }

  static Future<ApiResponse<void>> deleteDocument(String id) async {
    await Future.delayed(AppConstants.shortApiDelay);
    
    try {
      final initialLength = _documents.length;
      _documents.removeWhere((doc) => doc.id == id);
      if (_documents.length < initialLength) {
        return ApiResponse.success(null, message: 'Document deleted successfully');
      }
      return ApiResponse.error('Document not found');
    } catch (e) {
      return ApiResponse.error('Failed to delete document: ${e.toString()}');
    }
  }

  static Future<ApiResponse<Document>> convertQuoteToInvoice(String quoteId) async {
    await Future.delayed(AppConstants.apiDelay);
    
    try {
      final quote = _documents.firstWhere((doc) => doc.id == quoteId);
      final invoice = quote.copyWith(
        id: _generateId(),
        type: 'Invoice',
        number: 'INV-${(_documents.length + 1).toString().padLeft(4, '0')}',
        status: 'Draft',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Update document items with new document ID
      final updatedItems = invoice.items.map((item) => 
        item.copyWith(documentId: invoice.id)
      ).toList();
      
      final finalInvoice = invoice.copyWith(items: updatedItems);
      _documents.insert(0, finalInvoice);
      
      return ApiResponse.success(finalInvoice, message: 'Quote converted to invoice successfully');
    } catch (e) {
      return ApiResponse.error('Failed to convert quote: ${e.toString()}');
    }
  }

  // Customers
  static Future<ApiResponse<List<Customer>>> getCustomers() async {
    await Future.delayed(AppConstants.shortApiDelay);
    
    try {
      _initializeMockData();
      // Sort by creation date (newest first)
      final sortedCustomers = List<Customer>.from(_customers);
      sortedCustomers.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return ApiResponse.success(sortedCustomers);
    } catch (e) {
      return ApiResponse.error('Failed to fetch customers: ${e.toString()}');
    }
  }

  static Future<ApiResponse<Customer>> createCustomer(Customer customer) async {
    await Future.delayed(AppConstants.apiDelay);
    
    try {
      final newCustomer = customer.copyWith(
        id: _generateId(),
        createdAt: DateTime.now(),
      );

      _customers.insert(0, newCustomer);
      return ApiResponse.success(newCustomer, message: 'Customer created successfully');
    } catch (e) {
      return ApiResponse.error('Failed to create customer: ${e.toString()}');
    }
  }

  static Future<ApiResponse<Customer>> updateCustomer(String id, Customer customer) async {
    await Future.delayed(AppConstants.apiDelay);
    
    try {
      final index = _customers.indexWhere((c) => c.id == id);
      if (index != -1) {
        _customers[index] = customer.copyWith(id: id);
        return ApiResponse.success(_customers[index], message: 'Customer updated successfully');
      }
      return ApiResponse.error('Customer not found');
    } catch (e) {
      return ApiResponse.error('Failed to update customer: ${e.toString()}');
    }
  }

  static Future<ApiResponse<void>> deleteCustomer(String id) async {
    await Future.delayed(AppConstants.shortApiDelay);
    
    try {
      final initialLength = _customers.length;
      _customers.removeWhere((c) => c.id == id);
      if (_customers.length < initialLength) {
        return ApiResponse.success(null, message: 'Customer deleted successfully');
      }
      return ApiResponse.error('Customer not found');
    } catch (e) {
      return ApiResponse.error('Failed to delete customer: ${e.toString()}');
    }
  }

  // Items
  static Future<ApiResponse<List<Item>>> getItems() async {
    await Future.delayed(AppConstants.shortApiDelay);
    
    try {
      _initializeMockData();
      // Sort by creation date (newest first)
      final sortedItems = List<Item>.from(_items);
      sortedItems.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return ApiResponse.success(sortedItems);
    } catch (e) {
      return ApiResponse.error('Failed to fetch items: ${e.toString()}');
    }
  }

  static Future<ApiResponse<Item>> createItem(Item item) async {
    await Future.delayed(AppConstants.apiDelay);
    
    try {
      final newItem = item.copyWith(
        id: _generateId(),
        createdAt: DateTime.now(),
      );

      _items.insert(0, newItem);
      return ApiResponse.success(newItem, message: 'Item created successfully');
    } catch (e) {
      return ApiResponse.error('Failed to create item: ${e.toString()}');
    }
  }

  static Future<ApiResponse<Item>> updateItem(String id, Item item) async {
    await Future.delayed(AppConstants.apiDelay);
    
    try {
      final index = _items.indexWhere((i) => i.id == id);
      if (index != -1) {
        _items[index] = item.copyWith(id: id);
        return ApiResponse.success(_items[index], message: 'Item updated successfully');
      }
      return ApiResponse.error('Item not found');
    } catch (e) {
      return ApiResponse.error('Failed to update item: ${e.toString()}');
    }
  }

  static Future<ApiResponse<void>> deleteItem(String id) async {
    await Future.delayed(AppConstants.shortApiDelay);
    
    try {
      final initialLength = _items.length;
      _items.removeWhere((i) => i.id == id);
      if (_items.length < initialLength) {
        return ApiResponse.success(null, message: 'Item deleted successfully');
      }
      return ApiResponse.error('Item not found');
    } catch (e) {
      return ApiResponse.error('Failed to delete item: ${e.toString()}');
    }
  }

  // Analytics
  static Future<ApiResponse<DashboardStats>> getDashboardStats() async {
    await Future.delayed(AppConstants.apiDelay);
    
    try {
      _initializeMockData();
      
      double totalRevenue = 0;
      double pendingAmount = 0;
      int overdueInvoices = 0;
      
      for (Document doc in _documents) {
        if (doc.status == 'Paid') {
          totalRevenue += doc.total;
        } else if (doc.status == 'Sent' && doc.type == 'Invoice') {
          pendingAmount += doc.total;
        } else if (doc.status == 'Overdue') {
          overdueInvoices++;
        }
      }

      List<RevenueData> revenueChart = _generateRevenueChartData();
      
      double monthlyRevenue = revenueChart.isNotEmpty ? revenueChart.last.revenue : 0;
      double yearlyRevenue = revenueChart.fold(0, (sum, data) => sum + data.revenue);

      final stats = DashboardStats(
        totalRevenue: totalRevenue,
        pendingAmount: pendingAmount,
        totalCustomers: _customers.length,
        totalDocuments: _documents.length,
        overdueInvoices: overdueInvoices,
        monthlyRevenue: monthlyRevenue,
        yearlyRevenue: yearlyRevenue,
        revenueChart: revenueChart,
      );

      return ApiResponse.success(stats);
    } catch (e) {
      return ApiResponse.error('Failed to fetch dashboard stats: ${e.toString()}');
    }
  }

  static Future<ApiResponse<List<RevenueData>>> getRevenueChart(String period) async {
    await Future.delayed(AppConstants.shortApiDelay);
    
    try {
      List<RevenueData> data = _generateRevenueChartData(period: period);
      return ApiResponse.success(data);
    } catch (e) {
      return ApiResponse.error('Failed to fetch revenue chart: ${e.toString()}');
    }
  }

  // Helper methods
  static String _generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString() + _random.nextInt(1000).toString();
  }

  static List<RevenueData> _generateRevenueChartData({String period = 'monthly'}) {
    List<RevenueData> data = [];
    DateTime now = DateTime.now();
    
    if (period == 'monthly') {
      for (int i = 11; i >= 0; i--) {
        DateTime date = DateTime(now.year, now.month - i, 1);
        data.add(RevenueData(
          period: '${date.month}/${date.year}',
          revenue: _random.nextDouble() * 10000 + 5000,
          expenses: _random.nextDouble() * 3000 + 1000,
          documents: _random.nextInt(20) + 5,
          date: date,
        ));
      }
    } else if (period == 'yearly') {
      for (int i = 4; i >= 0; i--) {
        DateTime date = DateTime(now.year - i, 1, 1);
        data.add(RevenueData(
          period: date.year.toString(),
          revenue: _random.nextDouble() * 100000 + 50000,
          expenses: _random.nextDouble() * 30000 + 10000,
          documents: _random.nextInt(200) + 50,
          date: date,
        ));
      }
    }
    
    return data;
  }
}

// Validation Service
class ValidationService {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!RegExp(ValidationPatterns.emailPattern).hasMatch(value)) {
      return 'Please enter a valid email';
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
    return null;
  }

  static String? validatePhone(String? value) {
    if (value != null && value.isNotEmpty) {
      if (!RegExp(ValidationPatterns.phonePattern).hasMatch(value)) {
        return 'Please enter a valid phone number';
      }
    }
    return null;
  }

  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? validateNumber(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    if (double.tryParse(value) == null) {
      return 'Please enter a valid number';
    }
    return null;
  }

  static String? validateAmount(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    final amount = double.tryParse(value);
    if (amount == null || amount < 0) {
      return 'Please enter a valid amount';
    }
    return null;
  }

  static String? validatePercentage(String? value) {
    if (value == null || value.isEmpty) {
      return 'Percentage is required';
    }
    final percentage = double.tryParse(value);
    if (percentage == null || percentage < 0 || percentage > 100) {
      return 'Please enter a percentage between 0-100';
    }
    return null;
  }
}

// Database Service
class DatabaseService {
  static String generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString() + 
           Random().nextInt(1000).toString();
  }
}

// Storage Service
class StorageService {
  static Future<Map<String, dynamic>> backupData() async {
    // Mock implementation
    await Future.delayed(const Duration(seconds: 2));
    return {
      'customers': MockApiService._customers.map((c) => c.toJson()).toList(),
      'items': MockApiService._items.map((i) => i.toJson()).toList(),
      'documents': MockApiService._documents.map((d) => d.toJson()).toList(),
      'users': MockApiService._users.map((u) => u.toJson()).toList(),
      'backup_date': DateTime.now().toIso8601String(),
      'app_version': AppConstants.appVersion,
    };
  }

  static Future<void> restoreData(Map<String, dynamic> backupData) async {
    // Mock implementation
    await Future.delayed(const Duration(seconds: 2));
    
    try {
      // In a real implementation, you would restore the data from backup
      // For now, this is just a mock that simulates the process
      if (backupData.containsKey('customers')) {
        // MockApiService._customers = (backupData['customers'] as List)
        //     .map((json) => Customer.fromJson(json))
        //     .toList();
      }
      
      if (backupData.containsKey('items')) {
        // MockApiService._items = (backupData['items'] as List)
        //     .map((json) => Item.fromJson(json))
        //     .toList();
      }
      
      if (backupData.containsKey('documents')) {
        // MockApiService._documents = (backupData['documents'] as List)
        //     .map((json) => Document.fromJson(json))
        //     .toList();
      }
      
      print('Data restore completed successfully');
    } catch (e) {
      print('Error restoring data: $e');
      throw Exception('Failed to restore data: $e');
    }
  }

  static Future<void> exportToFile(String filePath, Map<String, dynamic> data) async {
    // Mock implementation for file export
    await Future.delayed(const Duration(seconds: 1));
    print('Data exported to: $filePath');
  }

  static Future<Map<String, dynamic>> importFromFile(String filePath) async {
    // Mock implementation for file import
    await Future.delayed(const Duration(seconds: 1));
    print('Data imported from: $filePath');
    
    // Return mock data structure
    return {
      'customers': [],
      'items': [],
      'documents': [],
      'users': [],
      'backup_date': DateTime.now().toIso8601String(),
      'app_version': AppConstants.appVersion,
    };
  }

  static Future<bool> clearAllData() async {
    // Mock implementation to clear all data
    await Future.delayed(const Duration(milliseconds: 500));
    
    try {
      MockApiService._customers.clear();
      MockApiService._items.clear();
      MockApiService._documents.clear();
      MockApiService._users.clear();
      MockApiService._currentUser = null;
      MockApiService._currentUserToken = null;
      MockApiService._isInitialized = false;
      
      print('All data cleared successfully');
      return true;
    } catch (e) {
      print('Error clearing data: $e');
      return false;
    }
  }
}