import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'constants.dart';
import 'services.dart';
import 'screens.dart';
import 'models.dart';
import 'utils.dart';

// State Providers
class AuthProvider extends ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;
  String? _error;

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isLoggedIn => _currentUser != null;

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _error = null;

    try {
      final response = await MockApiService.login(email, password);
      if (response.success && response.user != null) {
        _currentUser = response.user;
        notifyListeners();
        return true;
      } else {
        _error = response.error ?? 'Login failed';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> register(UserRegistration registration) async {
    _setLoading(true);
    _error = null;

    try {
      final response = await MockApiService.register(registration);
      if (response.success && response.user != null) {
        _currentUser = response.user;
        notifyListeners();
        return true;
      } else {
        _error = response.error ?? 'Registration failed';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    await MockApiService.logout();
    _currentUser = null;
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

class DocumentsProvider extends ChangeNotifier {
  List<Document> _documents = [];
  List<Customer> _customers = [];
  bool _isLoading = false;
  String? _error;
  DocumentFilter _filter = DocumentFilter();

  List<Document> get documents => _documents;
  List<Customer> get customers => _customers;
  bool get isLoading => _isLoading;
  String? get error => _error;
  DocumentFilter get filter => _filter;

  List<Document> get filteredDocuments {
    List<Document> filtered = List.from(_documents);

    if (_filter.type != null) {
      filtered = filtered.where((doc) => doc.type == _filter.type).toList();
    }

    if (_filter.status != null) {
      filtered = filtered.where((doc) => doc.status == _filter.status).toList();
    }

    if (_filter.customerId != null) {
      filtered = filtered.where((doc) => doc.customerId == _filter.customerId).toList();
    }

    if (_filter.searchQuery != null && _filter.searchQuery!.isNotEmpty) {
      filtered = SearchUtils.searchDocuments(filtered, _filter.searchQuery!);
    }

    if (_filter.startDate != null) {
      filtered = filtered.where((doc) => doc.date.isAfter(_filter.startDate!)).toList();
    }

    if (_filter.endDate != null) {
      filtered = filtered.where((doc) => doc.date.isBefore(_filter.endDate!)).toList();
    }

    return SortingUtils.sortDocuments(filtered, _filter.sortBy, _filter.sortAscending);
  }

  Future<void> loadDocuments() async {
    _setLoading(true);
    try {
      final response = await MockApiService.getDocuments();
      if (response.success && response.data != null) {
        _documents = response.data!;
        _error = null;
      } else {
        _error = response.error ?? 'Failed to load documents';
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadCustomers() async {
    try {
      final response = await MockApiService.getCustomers();
      if (response.success && response.data != null) {
        _customers = response.data!;
        notifyListeners();
      }
    } catch (e) {
      // Handle error silently for customers as it's secondary data
    }
  }

  Future<bool> createDocument(Document document) async {
    _setLoading(true);
    try {
      final response = await MockApiService.createDocument(document);
      if (response.success && response.data != null) {
        _documents.insert(0, response.data!);
        _error = null;
        notifyListeners();
        return true;
      } else {
        _error = response.error ?? 'Failed to create document';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> updateDocument(Document document) async {
    _setLoading(true);
    try {
      final response = await MockApiService.updateDocument(document.id, document);
      if (response.success && response.data != null) {
        final index = _documents.indexWhere((doc) => doc.id == document.id);
        if (index != -1) {
          _documents[index] = response.data!;
        }
        _error = null;
        notifyListeners();
        return true;
      } else {
        _error = response.error ?? 'Failed to update document';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> deleteDocument(String documentId) async {
    try {
      final response = await MockApiService.deleteDocument(documentId);
      if (response.success) {
        _documents.removeWhere((doc) => doc.id == documentId);
        notifyListeners();
        return true;
      } else {
        _error = response.error ?? 'Failed to delete document';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<Document?> convertQuoteToInvoice(String quoteId) async {
    try {
      final response = await MockApiService.convertQuoteToInvoice(quoteId);
      if (response.success && response.data != null) {
        _documents.insert(0, response.data!);
        notifyListeners();
        return response.data;
      } else {
        _error = response.error ?? 'Failed to convert quote';
        notifyListeners();
        return null;
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  void updateFilter(DocumentFilter newFilter) {
    _filter = newFilter;
    notifyListeners();
  }

  void clearFilter() {
    _filter = DocumentFilter();
    notifyListeners();
  }

  Customer? getCustomerById(String customerId) {
    try {
      return _customers.firstWhere((customer) => customer.id == customerId);
    } catch (e) {
      return null;
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

class CustomersProvider extends ChangeNotifier {
  List<Customer> _customers = [];
  bool _isLoading = false;
  String? _error;
  String _searchQuery = '';

  List<Customer> get customers => _customers;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get searchQuery => _searchQuery;

  List<Customer> get filteredCustomers {
    if (_searchQuery.isEmpty) return _customers;
    return SearchUtils.searchCustomers(_customers, _searchQuery);
  }

  Future<void> loadCustomers() async {
    _setLoading(true);
    try {
      final response = await MockApiService.getCustomers();
      if (response.success && response.data != null) {
        _customers = response.data!;
        _error = null;
      } else {
        _error = response.error ?? 'Failed to load customers';
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> createCustomer(Customer customer) async {
    _setLoading(true);
    try {
      final response = await MockApiService.createCustomer(customer);
      if (response.success && response.data != null) {
        _customers.insert(0, response.data!);
        _error = null;
        notifyListeners();
        return true;
      } else {
        _error = response.error ?? 'Failed to create customer';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> updateCustomer(Customer customer) async {
    _setLoading(true);
    try {
      final response = await MockApiService.updateCustomer(customer.id, customer);
      if (response.success && response.data != null) {
        final index = _customers.indexWhere((c) => c.id == customer.id);
        if (index != -1) {
          _customers[index] = response.data!;
        }
        _error = null;
        notifyListeners();
        return true;
      } else {
        _error = response.error ?? 'Failed to update customer';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> deleteCustomer(String customerId) async {
    try {
      final response = await MockApiService.deleteCustomer(customerId);
      if (response.success) {
        _customers.removeWhere((c) => c.id == customerId);
        notifyListeners();
        return true;
      } else {
        _error = response.error ?? 'Failed to delete customer';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

class ItemsProvider extends ChangeNotifier {
  List<Item> _items = [];
  bool _isLoading = false;
  String? _error;
  String _searchQuery = '';

  List<Item> get items => _items;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get searchQuery => _searchQuery;

  List<Item> get filteredItems {
    if (_searchQuery.isEmpty) return _items;
    return SearchUtils.searchItems(_items, _searchQuery);
  }

  Future<void> loadItems() async {
    _setLoading(true);
    try {
      final response = await MockApiService.getItems();
      if (response.success && response.data != null) {
        _items = response.data!;
        _error = null;
      } else {
        _error = response.error ?? 'Failed to load items';
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> createItem(Item item) async {
    _setLoading(true);
    try {
      final response = await MockApiService.createItem(item);
      if (response.success && response.data != null) {
        _items.insert(0, response.data!);
        _error = null;
        notifyListeners();
        return true;
      } else {
        _error = response.error ?? 'Failed to create item';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> updateItem(Item item) async {
    _setLoading(true);
    try {
      final response = await MockApiService.updateItem(item.id, item);
      if (response.success && response.data != null) {
        final index = _items.indexWhere((i) => i.id == item.id);
        if (index != -1) {
          _items[index] = response.data!;
        }
        _error = null;
        notifyListeners();
        return true;
      } else {
        _error = response.error ?? 'Failed to update item';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> deleteItem(String itemId) async {
    try {
      final response = await MockApiService.deleteItem(itemId);
      if (response.success) {
        _items.removeWhere((i) => i.id == itemId);
        notifyListeners();
        return true;
      } else {
        _error = response.error ?? 'Failed to delete item';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Item? getItemById(String itemId) {
    try {
      return _items.firstWhere((item) => item.id == itemId);
    } catch (e) {
      return null;
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

class DashboardProvider extends ChangeNotifier {
  DashboardStats? _stats;
  bool _isLoading = false;
  String? _error;

  DashboardStats? get stats => _stats;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadDashboardStats() async {
    _setLoading(true);
    try {
      final response = await MockApiService.getDashboardStats();
      if (response.success && response.data != null) {
        _stats = response.data;
        _error = null;
      } else {
        _error = response.error ?? 'Failed to load dashboard stats';
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

// Main App
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const QuotationMakerApp());
}

class QuotationMakerApp extends StatelessWidget {
  const QuotationMakerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => DocumentsProvider()),
        ChangeNotifierProvider(create: (_) => CustomersProvider()),
        ChangeNotifierProvider(create: (_) => ItemsProvider()),
        ChangeNotifierProvider(create: (_) => DashboardProvider()),
      ],
      child: MaterialApp(
        title: AppConstants.appName,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        debugShowCheckedModeBanner: false,
        home: const SplashScreen(),
        routes: {
          '/splash': (context) => const SplashScreen(),
          '/onboarding': (context) => const OnboardingScreen(),
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),
          '/main': (context) => const MainNavigationScreen(),
          '/document/create': (context) => const DocumentCreateScreen(),
          '/customer/create': (context) => const CustomerFormScreen(),
          '/item/create': (context) => const ItemFormScreen(),
          '/settings': (context) => const SettingsScreen(),
        },
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/document/edit':
              final document = settings.arguments as Document;
              return MaterialPageRoute(
                builder: (context) => DocumentCreateScreen(document: document),
              );
            case '/document/view':
              final document = settings.arguments as Document;
              return MaterialPageRoute(
                builder: (context) => DocumentViewScreen(document: document),
              );
            case '/customer/edit':
              final customer = settings.arguments as Customer;
              return MaterialPageRoute(
                builder: (context) => CustomerFormScreen(customer: customer),
              );
            case '/customer/view':
              final customer = settings.arguments as Customer;
              return MaterialPageRoute(
                builder: (context) => CustomerDetailScreen(customer: customer),
              );
            case '/item/edit':
              final item = settings.arguments as Item;
              return MaterialPageRoute(
                builder: (context) => ItemFormScreen(item: item),
              );
            default:
              return null;
          }
        },
      ),
    );
  }
}

// Splash Screen
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _navigateToNextScreen();
  }

  void _initializeAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.3, 0.8, curve: Curves.elasticOut),
      ),
    );

    _animationController.forward();
  }

  Future<void> _navigateToNextScreen() async {
    await Future.delayed(const Duration(milliseconds: 3000));
    
    if (mounted) {
      // Check if user is logged in
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      if (authProvider.isLoggedIn) {
        Navigator.of(context).pushReplacementNamed('/main');
      } else {
        // Check if onboarding should be shown (simplified - in real app, use SharedPreferences)
        Navigator.of(context).pushReplacementNamed('/onboarding');
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Center(
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.description,
                        size: 60,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    const Text(
                      AppConstants.appName,
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Professional invoicing made simple',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.8),
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                    SizedBox(
                      width: 40,
                      height: 40,
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Colors.white.withOpacity(0.7),
                        ),
                        strokeWidth: 3,
                      ),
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

// Main Navigation Screen
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  final List<Widget> _screens = [
    const DashboardScreen(),
    const DocumentsScreen(),
    const CustomersScreen(),
    const ItemsScreen(),
    const SettingsScreen(),
  ];

  final List<NavigationItem> _navigationItems = [
    NavigationItem(
      icon: Icons.dashboard_outlined,
      activeIcon: Icons.dashboard,
      label: 'Dashboard',
    ),
    NavigationItem(
      icon: Icons.description_outlined,
      activeIcon: Icons.description,
      label: 'Documents',
    ),
    NavigationItem(
      icon: Icons.people_outline,
      activeIcon: Icons.people,
      label: 'Customers',
    ),
    NavigationItem(
      icon: Icons.inventory_outlined,
      activeIcon: Icons.inventory,
      label: 'Items',
    ),
    NavigationItem(
      icon: Icons.settings_outlined,
      activeIcon: Icons.settings,
      label: 'Settings',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    final documentsProvider = Provider.of<DocumentsProvider>(context, listen: false);
    final customersProvider = Provider.of<CustomersProvider>(context, listen: false);
    final itemsProvider = Provider.of<ItemsProvider>(context, listen: false);
    final dashboardProvider = Provider.of<DashboardProvider>(context, listen: false);

    // Load data in parallel
    await Future.wait([
      documentsProvider.loadDocuments(),
      customersProvider.loadCustomers(),
      itemsProvider.loadItems(),
      dashboardProvider.loadDashboardStats(),
    ]);
  }

  void _onTabChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: _onPageChanged,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onTabChanged,
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.surfaceColor,
          selectedItemColor: AppColors.primaryColor,
          unselectedItemColor: AppColors.textSecondaryColor,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 12,
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 12,
          ),
          items: _navigationItems.map((item) {
            final isSelected = _navigationItems.indexOf(item) == _currentIndex;
            return BottomNavigationBarItem(
              icon: Icon(isSelected ? item.activeIcon : item.icon),
              label: item.label,
            );
          }).toList(),
        ),
      ),
      floatingActionButton: _currentIndex == 1 // Documents tab
          ? FloatingActionButton.extended(
              onPressed: () {
                Navigator.of(context).pushNamed('/document/create');
              },
              backgroundColor: AppColors.primaryColor,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add),
              label: const Text('New Document'),
            )
          : _currentIndex == 2 // Customers tab
              ? FloatingActionButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed('/customer/create');
                  },
                  backgroundColor: AppColors.primaryColor,
                  foregroundColor: Colors.white,
                  child: const Icon(Icons.person_add),
                )
              : _currentIndex == 3 // Items tab
                  ? FloatingActionButton(
                      onPressed: () {
                        Navigator.of(context).pushNamed('/item/create');
                      },
                      backgroundColor: AppColors.primaryColor,
                      foregroundColor: Colors.white,
                      child: const Icon(Icons.add),
                    )
                  : null,
    );
  }
}

class NavigationItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  NavigationItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}

// App Router (for more complex navigation if needed)
class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case '/onboarding':
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case '/register':
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case '/main':
        return MaterialPageRoute(builder: (_) => const MainNavigationScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}

// App State Management Helper
class AppStateManager {
  static void handleError(BuildContext context, String error) {
    NavigationUtils.showSnackBar(
      context,
      error,
      type: SnackBarType.error,
    );
  }

  static void handleSuccess(BuildContext context, String message) {
    NavigationUtils.showSnackBar(
      context,
      message,
      type: SnackBarType.success,
    );
  }

  static void showLoading(BuildContext context, {String message = 'Loading...'}) {
    NavigationUtils.showLoadingDialog(context, message: message);
  }

  static void hideLoading(BuildContext context) {
    NavigationUtils.hideLoadingDialog(context);
  }
}