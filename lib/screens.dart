import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'constants.dart';
import 'models.dart';
import 'components.dart';
import 'utils.dart';
import 'services.dart';
import 'main.dart';
import 'utils.dart' as AppUtils;

// Onboarding Screen
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: 'Create Professional Documents',
      description: 'Generate quotes, invoices, and receipts with beautiful templates',
      icon: Icons.description,
      color: AppColors.primaryColor,
    ),
    OnboardingPage(
      title: 'Manage Your Business',
      description: 'Keep track of customers, items, and business analytics',
      icon: Icons.business,
      color: AppColors.secondaryColor,
    ),
    OnboardingPage(
      title: 'Share & Get Paid',
      description: 'Share documents instantly and track payments easily',
      icon: Icons.share,
      color: AppColors.accentColor,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (page) => setState(() => _currentPage = page),
                itemCount: _pages.length,
                itemBuilder: (context, index) => _buildPage(_pages[index]),
              ),
            ),
            _buildBottomSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingPage page) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: page.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(60),
            ),
            child: Icon(
              page.icon,
              size: 60,
              color: page.color,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            page.title,
            style: AppTextStyles.h2,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            page.description,
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.textSecondaryColor,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSection() {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _pages.length,
              (index) => Container(
                width: _currentPage == index ? 24 : 8,
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? AppColors.primaryColor
                      : AppColors.borderColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Row(
            children: [
              if (_currentPage > 0)
                Expanded(
                  child: CustomButton(
                    text: 'Previous',
                    type: ButtonType.secondary,
                    onPressed: () => _pageController.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    ),
                  ),
                ),
              if (_currentPage > 0) const SizedBox(width: AppSpacing.md),
              Expanded(
                child: CustomButton(
                  text: _currentPage == _pages.length - 1 ? 'Get Started' : 'Next',
                  onPressed: () {
                    if (_currentPage == _pages.length - 1) {
                      Navigator.of(context).pushReplacementNamed('/login');
                    } else {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          TextButton(
            onPressed: () => Navigator.of(context).pushReplacementNamed('/login'),
            child: const Text('Skip'),
          ),
        ],
      ),
    );
  }
}

class OnboardingPage {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  OnboardingPage({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}



// Login Screen
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    
    final success = await authProvider.login(
      _emailController.text.trim(),
      _passwordController.text,
    );

    if (mounted) {
      if (success) {
        Navigator.of(context).pushReplacementNamed('/main');
      } else {
        NavigationUtils.showSnackBar(
          context,
          authProvider.error ?? 'Login failed',
          type: SnackBarType.error,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.xxl),
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.description,
                        size: 40,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    const Text(
                      'Welcome Back',
                      style: AppTextStyles.h2,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Sign in to your account',
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: AppColors.textSecondaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    CustomTextField(
                      label: 'Email',
                      hint: 'Enter your email',
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      prefixIcon: const Icon(Icons.email_outlined),
                      validator: ValidationService.validateEmail,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    CustomTextField(
                      label: 'Password',
                      hint: 'Enter your password',
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      prefixIcon: const Icon(Icons.lock_outlined),
                      suffixIcon: IconButton(
                        icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
                        onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                      ),
                      validator: ValidationService.validatePassword,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          // TODO: Implement forgot password
                        },
                        child: const Text('Forgot Password?'),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Consumer<AuthProvider>(
                      builder: (context, authProvider, _) {
                        return CustomButton(
                          text: 'Sign In',
                          onPressed: authProvider.isLoading ? null : _login,
                          isLoading: authProvider.isLoading,
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Don\'t have an account? '),
                  TextButton(
                    onPressed: () => Navigator.of(context).pushNamed('/register'),
                    child: const Text('Sign Up'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Register Screen
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _businessNameController = TextEditingController();
  final _phoneController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _businessNameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    
    final registration = UserRegistration(
      email: _emailController.text.trim(),
      password: _passwordController.text,
      businessName: _businessNameController.text.trim(),
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      phone: _phoneController.text.trim(),
    );

    final success = await authProvider.register(registration);

    if (mounted) {
      if (success) {
        Navigator.of(context).pushReplacementNamed('/main');
      } else {
        NavigationUtils.showSnackBar(
          context,
          authProvider.error ?? 'Registration failed',
          type: SnackBarType.error,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Create Account'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        label: 'First Name',
                        hint: 'Enter first name',
                        controller: _firstNameController,
                        validator: (value) => ValidationService.validateRequired(value, 'First name'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: CustomTextField(
                        label: 'Last Name',
                        hint: 'Enter last name',
                        controller: _lastNameController,
                        validator: (value) => ValidationService.validateRequired(value, 'Last name'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                CustomTextField(
                  label: 'Business Name',
                  hint: 'Enter your business name',
                  controller: _businessNameController,
                  prefixIcon: const Icon(Icons.business_outlined),
                  validator: (value) => ValidationService.validateRequired(value, 'Business name'),
                ),
                const SizedBox(height: AppSpacing.lg),
                CustomTextField(
                  label: 'Email',
                  hint: 'Enter your email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: const Icon(Icons.email_outlined),
                  validator: ValidationService.validateEmail,
                ),
                const SizedBox(height: AppSpacing.lg),
                CustomTextField(
                  label: 'Phone (Optional)',
                  hint: 'Enter your phone number',
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  prefixIcon: const Icon(Icons.phone_outlined),
                  validator: ValidationService.validatePhone,
                ),
                const SizedBox(height: AppSpacing.lg),
                CustomTextField(
                  label: 'Password',
                  hint: 'Create a password',
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  prefixIcon: const Icon(Icons.lock_outlined),
                  suffixIcon: IconButton(
                    icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
                    onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                  ),
                  validator: ValidationService.validatePassword,
                ),
                const SizedBox(height: AppSpacing.xl),
                Consumer<AuthProvider>(
                  builder: (context, authProvider, _) {
                    return CustomButton(
                      text: 'Create Account',
                      onPressed: authProvider.isLoading ? null : _register,
                      isLoading: authProvider.isLoading,
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Already have an account? '),
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Sign In'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


// Dashboard Screen
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final dashboardProvider = Provider.of<DashboardProvider>(context, listen: false);
    await dashboardProvider.loadDashboardStats();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Dashboard',
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // TODO: Show notifications
            },
          ),
        ],
      ),
      body: Consumer<DashboardProvider>(
        builder: (context, dashboardProvider, _) {
          if (dashboardProvider.isLoading) {
            return const LoadingWidget(message: 'Loading dashboard...');
          }

          if (dashboardProvider.error != null) {
           return AppErrorWidget(
  message: dashboardProvider.error!,
  onActionPressed: _loadData,
);
          }

          final stats = dashboardProvider.stats;
          if (stats == null) {
            return const EmptyStateWidget(
              icon: Icons.dashboard,
              title: 'No Data Available',
              message: 'Dashboard data will appear here once you start using the app.',
            );
          }

          return RefreshIndicator(
            onRefresh: _loadData,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildWelcomeSection(),
                  const SizedBox(height: AppSpacing.lg),
                  _buildStatsGrid(stats),
                  const SizedBox(height: AppSpacing.lg),
                  _buildRevenueChart(stats),
                  const SizedBox(height: AppSpacing.lg),
                  _buildRecentDocuments(),
                  const SizedBox(height: AppSpacing.lg),
                  _buildQuickActions(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, _) {
        final user = authProvider.currentUser;
        return CustomCard(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back,',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondaryColor,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      user?.businessName ?? 'User',
                      style: AppTextStyles.h4,
                    ),
                  ],
                ),
              ),
              AvatarWidget(
                name: user?.businessName ?? 'User',
                imageUrl: user?.logoPath,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatsGrid(DashboardStats stats) {
    return GridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: AppSpacing.md,
      crossAxisSpacing: AppSpacing.md,
      childAspectRatio: 1.5,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        StatsCard(
          title: 'Total Revenue',
          value: CurrencyUtils.formatAmount(stats.totalRevenue),
          icon: Icons.trending_up,
          color: AppColors.successColor,
        ),
        StatsCard(
          title: 'Pending Amount',
          value: CurrencyUtils.formatAmount(stats.pendingAmount),
          icon: Icons.schedule,
          color: AppColors.warningColor,
        ),
        StatsCard(
          title: 'Total Customers',
          value: stats.totalCustomers.toString(),
          icon: Icons.people,
          color: AppColors.primaryColor,
        ),
        StatsCard(
          title: 'Total Documents',
          value: stats.totalDocuments.toString(),
          icon: Icons.description,
          color: AppColors.secondaryColor,
        ),
      ],
    );
  }

  Widget _buildRevenueChart(DashboardStats stats) {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Revenue Trend',
                style: AppTextStyles.h4,
              ),
              PopupMenuButton<String>(
                onSelected: (value) {
                  // TODO: Change chart period
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(value: 'monthly', child: Text('Monthly')),
                  const PopupMenuItem(value: 'yearly', child: Text('Yearly')),
                ],
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Monthly',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondaryColor,
                      ),
                    ),
                    const Icon(Icons.arrow_drop_down, size: 16),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: stats.revenueChart.asMap().entries.map((entry) {
                      return FlSpot(entry.key.toDouble(), entry.value.revenue);
                    }).toList(),
                    isCurved: true,
                    color: AppColors.primaryColor,
                    barWidth: 3,
                    dotData: FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      color: AppColors.primaryColor.withOpacity(0.1),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentDocuments() {
    return Consumer<DocumentsProvider>(
      builder: (context, documentsProvider, _) {
        final recentDocuments = documentsProvider.documents.take(5).toList();
        
        return Column(
          children: [
            SectionHeader(
              title: 'Recent Documents',
              action: 'View All',
              onActionPressed: () {
                // Navigate to documents tab
              },
            ),
            if (recentDocuments.isEmpty)
              const EmptyStateWidget(
                icon: Icons.description,
                title: 'No Documents',
                message: 'Create your first document to get started.',
                actionText: 'Create Document',
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: recentDocuments.length,
                itemBuilder: (context, index) {
                  final document = recentDocuments[index];
                  final customer = documentsProvider.getCustomerById(document.customerId);
                  
                  return CustomListTile(
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: DocumentTypeUtils.getTypeColor(document.type).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        DocumentTypeUtils.getTypeIcon(document.type),
                        color: DocumentTypeUtils.getTypeColor(document.type),
                        size: 20,
                      ),
                    ),
                    title: '${document.type} ${document.number}',
                    subtitle: customer?.name ?? 'Unknown Customer',
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          CurrencyUtils.formatAmount(document.total, document.currencySymbol),
                          style: AppTextStyles.bodySmall.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        StatusChip(status: document.status, showIcon: false),
                      ],
                    ),
                    onTap: () {
                      Navigator.of(context).pushNamed('/document/view', arguments: document);
                    },
                  );
                },
              ),
          ],
        );
      },
    );
  }

  Widget _buildQuickActions() {
    return Column(
      children: [
        const SectionHeader(title: 'Quick Actions'),
        Row(
          children: [
            Expanded(
              child: CustomCard(
                onTap: () => Navigator.of(context).pushNamed('/document/create'),
                child: Column(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Icon(
                        Icons.add,
                        color: AppColors.primaryColor,
                        size: 24,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    const Text(
                      'New Document',
                      style: AppTextStyles.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: CustomCard(
                onTap: () => Navigator.of(context).pushNamed('/customer/create'),
                child: Column(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.secondaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Icon(
                        Icons.person_add,
                        color: AppColors.secondaryColor,
                        size: 24,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    const Text(
                      'New Customer',
                      style: AppTextStyles.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// Documents Screen
class DocumentsScreen extends StatefulWidget {
  const DocumentsScreen({super.key});

  @override
  State<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends State<DocumentsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _searchQuery = '';

  final List<String> _documentTypes = ['All', ...AppConstants.documentTypes];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _documentTypes.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
    });
    
    final documentsProvider = Provider.of<DocumentsProvider>(context, listen: false);
    final currentFilter = documentsProvider.filter;
    documentsProvider.updateFilter(currentFilter.copyWith(searchQuery: query));
  }

  void _onTabChanged() {
    final selectedType = _documentTypes[_tabController.index];
    final documentsProvider = Provider.of<DocumentsProvider>(context, listen: false);
    final currentFilter = documentsProvider.filter;
    
    documentsProvider.updateFilter(
      currentFilter.copyWith(type: selectedType == 'All' ? null : selectedType),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Documents',
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterSheet(),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: AppSearchBar(

  hint: 'Search documents...',
  onChanged: _onSearchChanged,
  showFilter: true,
  onFilterPressed: _showFilterSheet,
),
          ),
          TabBar(
            controller: _tabController,
            isScrollable: true,
            onTap: (_) => _onTabChanged(),
            tabs: _documentTypes.map((type) => Tab(text: type)).toList(),
          ),
          Expanded(
            child: Consumer<DocumentsProvider>(
              builder: (context, documentsProvider, _) {
                if (documentsProvider.isLoading) {
                  return const LoadingWidget(message: 'Loading documents...');
                }

                if (documentsProvider.error != null) {
                  return AppErrorWidget(
                    message: documentsProvider.error!,
                    onActionPressed: () => documentsProvider.loadDocuments(),
                  );
                }

                final documents = documentsProvider.filteredDocuments;

                if (documents.isEmpty) {
                  return EmptyStateWidget(
                    icon: Icons.description,
                    title: 'No Documents Found',
                    message: _searchQuery.isNotEmpty
                        ? 'No documents match your search criteria.'
                        : 'Create your first document to get started.',
                    actionText: 'Create Document',
                    onActionPressed: () => Navigator.of(context).pushNamed('/document/create'),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () => documentsProvider.loadDocuments(),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    itemCount: documents.length,
                    itemBuilder: (context, index) {
                      final document = documents[index];
                      return _buildDocumentCard(document, documentsProvider);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentCard(Document document, DocumentsProvider provider) {
    final customer = provider.getCustomerById(document.customerId);
    
    return SwipeActionWidget(
      actions: [
        SwipeAction(
          label: 'Delete',
          icon: Icons.delete,
          backgroundColor: AppColors.errorColor,
          iconColor: Colors.white,
          onPressed: () => _deleteDocument(document, provider),
        ),
        SwipeAction(
          label: 'Edit',
          icon: Icons.edit,
          backgroundColor: AppColors.primaryColor,
          iconColor: Colors.white,
          onPressed: () => Navigator.of(context).pushNamed('/document/edit', arguments: document),
        ),
      ],
      child: CustomCard(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        onTap: () => Navigator.of(context).pushNamed('/document/view', arguments: document),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${document.type} ${document.number}',
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        customer?.name ?? 'Unknown Customer',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      CurrencyUtils.formatAmount(document.total, document.currencySymbol),
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    StatusChip(status: document.status),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Date: ${AppDateUtils.formatDate(document.date)}',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondaryColor,
                  ),
                ),
                if (document.dueDate != null)
                  Text(
                    'Due: ${AppDateUtils.formatDate(document.dueDate!)}',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppDateUtils.isOverdue(document.dueDate) 
                          ? AppColors.errorColor 
                          : AppColors.textSecondaryColor,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _deleteDocument(Document document, DocumentsProvider provider) async {
    final confirmed = await NavigationUtils.showConfirmDialog(
      context,
      title: 'Delete Document',
      message: 'Are you sure you want to delete ${document.type} ${document.number}?',
      confirmText: 'Delete',
      isDestructive: true,
    );

    if (confirmed == true) {
      final success = await provider.deleteDocument(document.id);
      if (mounted) {
        NavigationUtils.showSnackBar(
          context,
          success ? 'Document deleted successfully' : provider.error ?? 'Failed to delete document',
          type: success ? SnackBarType.success : SnackBarType.error,
        );
      }
    }
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => const DocumentFilterSheet(),
    );
  }
}

// Document Filter Sheet
class DocumentFilterSheet extends StatefulWidget {
  const DocumentFilterSheet({super.key});

  @override
  State<DocumentFilterSheet> createState() => _DocumentFilterSheetState();
}

class _DocumentFilterSheetState extends State<DocumentFilterSheet> {
  late DocumentFilter _filter;

  @override
  void initState() {
    super.initState();
    _filter = Provider.of<DocumentsProvider>(context, listen: false).filter;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Filter Documents', style: AppTextStyles.h4),
              TextButton(
                onPressed: () {
                  setState(() {
                    _filter = DocumentFilter();
                  });
                },
                child: const Text('Clear All'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          const Text('Status', style: AppTextStyles.bodyMedium),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            children: AppConstants.documentStatus.map((status) {
              return AppFilterChip(
  label: status,
  isSelected: _filter.status == status,
  onPressed: () {
    setState(() {
      _filter = _filter.copyWith(
        status: _filter.status == status ? null : status,
      );
    });
  },
);
            }).toList(),
          ),
          const SizedBox(height: AppSpacing.lg),
          const Text('Document Type', style: AppTextStyles.bodyMedium),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            children: AppConstants.documentTypes.map((type) {
              return AppFilterChip(
  label: type,
  isSelected: _filter.type == type,
  onPressed: () {
    setState(() {
      _filter = _filter.copyWith(
        type: _filter.type == type ? null : type,
      );
    });
  },
);
            }).toList(),
          ),
          const SizedBox(height: AppSpacing.xl),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  text: 'Cancel',
                  type: ButtonType.secondary,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: CustomButton(
                  text: 'Apply',
                  onPressed: () {
                    Provider.of<DocumentsProvider>(context, listen: false)
                        .updateFilter(_filter);
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


// Document View Screen
class DocumentViewScreen extends StatelessWidget {
  final Document document;

  const DocumentViewScreen({super.key, required this.document});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: '${document.type} ${document.number}',
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => Navigator.of(context).pushNamed('/document/edit', arguments: document),
          ),
          PopupMenuButton<String>(
            onSelected: (value) => _handleMenuAction(context, value),
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'share', child: Text('Share')),
              const PopupMenuItem(value: 'download', child: Text('Download PDF')),
              const PopupMenuItem(value: 'print', child: Text('Print')),
              const PopupMenuItem(value: 'duplicate', child: Text('Duplicate')),
              if (document.type == 'Quotation' || document.type == 'Estimate')
                const PopupMenuItem(value: 'convert', child: Text('Convert to Invoice')),
              const PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDocumentHeader(),
            const SizedBox(height: AppSpacing.lg),
            _buildCustomerInfo(),
            const SizedBox(height: AppSpacing.lg),
            _buildItemsList(),
            const SizedBox(height: AppSpacing.lg),
            _buildTotals(),
            if (document.notes != null && document.notes!.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.lg),
              _buildNotes(),
            ],
            if (document.terms != null && document.terms!.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.lg),
              _buildTerms(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentHeader() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${document.type} ${document.number}',
                    style: AppTextStyles.h3,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  StatusChip(status: document.status),
                ],
              ),
              DocumentTypeChip(type: document.type),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Date',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondaryColor,
                      ),
                    ),
                    Text(
                      AppDateUtils.formatDate(document.date),
                      style: AppTextStyles.bodyMedium,
                    ),
                  ],
                ),
              ),
              if (document.dueDate != null)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Due Date',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textSecondaryColor,
                        ),
                      ),
                      Text(
                        AppDateUtils.formatDate(document.dueDate!),
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppDateUtils.isOverdue(document.dueDate) 
                              ? AppColors.errorColor 
                              : AppColors.textPrimaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerInfo() {
    return Consumer<DocumentsProvider>(
      builder: (context, provider, _) {
        final customer = provider.getCustomerById(document.customerId);
        
        return CustomCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Customer Information', style: AppTextStyles.h4),
              const SizedBox(height: AppSpacing.md),
              if (customer != null) ...[
                Row(
                  children: [
                    AvatarWidget(name: customer.name),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(customer.name, style: AppTextStyles.bodyMedium),
                          if (customer.email.isNotEmpty)
                            Text(
                              customer.email,
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.textSecondaryColor,
                              ),
                            ),
                          if (customer.phone.isNotEmpty)
                            Text(
                              customer.phone,
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.textSecondaryColor,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (customer.fullAddress.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    customer.fullAddress,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textSecondaryColor,
                    ),
                  ),
                ],
              ] else
                const Text(
                  'Customer information not available',
                  style: AppTextStyles.bodyMedium,
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildItemsList() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Items', style: AppTextStyles.h4),
          const SizedBox(height: AppSpacing.md),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: document.items.length,
            separatorBuilder: (context, index) => const Divider(),
            itemBuilder: (context, index) {
              final item = document.items[index];
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          if (item.description.isNotEmpty)
                            Text(
                              item.description,
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.textSecondaryColor,
                              ),
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Text(
                        '${item.quantity} ${item.unit}',
                        style: AppTextStyles.bodySmall,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        CurrencyUtils.formatAmount(item.unitPrice, document.currencySymbol),
                        style: AppTextStyles.bodySmall,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        CurrencyUtils.formatAmount(item.total, document.currencySymbol),
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTotals() {
    return CustomCard(
      child: Column(
        children: [
          _buildTotalRow('Subtotal', document.subtotal),
          if (document.discountAmount > 0)
            _buildTotalRow('Discount', -document.discountAmount),
          _buildTotalRow('Tax', document.taxAmount),
          const Divider(),
          _buildTotalRow(
            'Total',
            document.total,
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildTotalRow(String label, double amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isTotal ? AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w600,
            ) : AppTextStyles.bodyMedium,
          ),
          Text(
            CurrencyUtils.formatAmount(amount, document.currencySymbol),
            style: isTotal ? AppTextStyles.h4.copyWith(
              color: AppColors.primaryColor,
            ) : AppTextStyles.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildNotes() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Notes', style: AppTextStyles.h4),
          const SizedBox(height: AppSpacing.sm),
          Text(
            document.notes!,
            style: AppTextStyles.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildTerms() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Terms & Conditions', style: AppTextStyles.h4),
          const SizedBox(height: AppSpacing.sm),
          Text(
            document.terms!,
            style: AppTextStyles.bodyMedium,
          ),
        ],
      ),
    );
  }

  void _handleMenuAction(BuildContext context, String action) {
    switch (action) {
      case 'share':
        _shareDocument(context);
        break;
      case 'download':
        _downloadPDF(context);
        break;
      case 'print':
        _printDocument(context);
        break;
      case 'duplicate':
        _duplicateDocument(context);
        break;
      case 'convert':
        _convertDocument(context);
        break;
      case 'delete':
        _deleteDocument(context);
        break;
    }
  }

  Future<void> _shareDocument(BuildContext context) async {
    try {
      NavigationUtils.showLoadingDialog(context, message: 'Generating PDF...');
      
      // Mock PDF generation
      await Future.delayed(const Duration(seconds: 2));
      
      if (context.mounted) {
        NavigationUtils.hideLoadingDialog(context);
        
        // Show sharing options
        showModalBottomSheet(
          context: context,
          builder: (context) => _buildSharingOptions(context),
        );
      }
    } catch (e) {
      if (context.mounted) {
        NavigationUtils.hideLoadingDialog(context);
        NavigationUtils.showSnackBar(
          context,
          'Failed to generate PDF: ${e.toString()}',
          type: SnackBarType.error,
        );
      }
    }
  }

  Widget _buildSharingOptions(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Share Document', style: AppTextStyles.h4),
          const SizedBox(height: AppSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildSharingOption(
                context,
                Icons.email,
                'Email',
                () => _shareViaEmail(context),
              ),
              _buildSharingOption(
                context,
                Icons.message,
                'WhatsApp',
                () => _shareViaWhatsApp(context),
              ),
              _buildSharingOption(
                context,
                Icons.sms,
                'SMS',
                () => _shareViaSMS(context),
              ),
              _buildSharingOption(
                context,
                Icons.share,
                'More',
                () => _shareViaOther(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSharingOption(
    BuildContext context,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Icon(icon, color: AppColors.primaryColor),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(label, style: AppTextStyles.bodySmall),
        ],
      ),
    );
  }

  void _shareViaEmail(BuildContext context) {
    Navigator.of(context).pop();
    NavigationUtils.showSnackBar(
      context,
      'Document shared via email',
      type: SnackBarType.success,
    );
  }

  void _shareViaWhatsApp(BuildContext context) {
    Navigator.of(context).pop();
    NavigationUtils.showSnackBar(
      context,
      'Document shared via WhatsApp',
      type: SnackBarType.success,
    );
  }

  void _shareViaSMS(BuildContext context) {
    Navigator.of(context).pop();
    NavigationUtils.showSnackBar(
      context,
      'Document shared via SMS',
      type: SnackBarType.success,
    );
  }

  void _shareViaOther(BuildContext context) {
    Navigator.of(context).pop();
    NavigationUtils.showSnackBar(
      context,
      'Document shared',
      type: SnackBarType.success,
    );
  }

  Future<void> _downloadPDF(BuildContext context) async {
    try {
      NavigationUtils.showLoadingDialog(context, message: 'Downloading PDF...');
      await Future.delayed(const Duration(seconds: 2));
      
      if (context.mounted) {
        NavigationUtils.hideLoadingDialog(context);
        NavigationUtils.showSnackBar(
          context,
          'PDF downloaded successfully',
          type: SnackBarType.success,
        );
      }
    } catch (e) {
      if (context.mounted) {
        NavigationUtils.hideLoadingDialog(context);
        NavigationUtils.showSnackBar(
          context,
          'Failed to download PDF',
          type: SnackBarType.error,
        );
      }
    }
  }

  Future<void> _printDocument(BuildContext context) async {
    try {
      NavigationUtils.showLoadingDialog(context, message: 'Preparing to print...');
      await Future.delayed(const Duration(seconds: 1));
      
      if (context.mounted) {
        NavigationUtils.hideLoadingDialog(context);
        NavigationUtils.showSnackBar(
          context,
          'Document sent to printer',
          type: SnackBarType.success,
        );
      }
    } catch (e) {
      if (context.mounted) {
        NavigationUtils.hideLoadingDialog(context);
        NavigationUtils.showSnackBar(
          context,
          'Failed to print document',
          type: SnackBarType.error,
        );
      }
    }
  }

  void _duplicateDocument(BuildContext context) {
    Navigator.of(context).pushNamed('/document/create', arguments: document);
  }

  Future<void> _convertDocument(BuildContext context) async {
    if (document.type != 'Quotation' && document.type != 'Estimate') return;

    final confirmed = await NavigationUtils.showConfirmDialog(
      context,
      title: 'Convert to Invoice',
      message: 'This will create a new invoice based on this ${document.type.toLowerCase()}.',
      confirmText: 'Convert',
    );

    if (confirmed == true) {
      try {
        final documentsProvider = Provider.of<DocumentsProvider>(context, listen: false);
        final invoice = await documentsProvider.convertQuoteToInvoice(document.id);
        
        if (context.mounted && invoice != null) {
          NavigationUtils.showSnackBar(
            context,
            'Successfully converted to invoice',
            type: SnackBarType.success,
          );
          Navigator.of(context).pushReplacementNamed('/document/view', arguments: invoice);
        }
      } catch (e) {
        if (context.mounted) {
          NavigationUtils.showSnackBar(
            context,
            'Failed to convert document',
            type: SnackBarType.error,
          );
        }
      }
    }
  }

  Future<void> _deleteDocument(BuildContext context) async {
    final confirmed = await NavigationUtils.showConfirmDialog(
      context,
      title: 'Delete Document',
      message: 'Are you sure you want to delete this document? This action cannot be undone.',
      confirmText: 'Delete',
      isDestructive: true,
    );

    if (confirmed == true) {
      try {
        final documentsProvider = Provider.of<DocumentsProvider>(context, listen: false);
        final success = await documentsProvider.deleteDocument(document.id);
        
        if (context.mounted) {
          if (success) {
            NavigationUtils.showSnackBar(
              context,
              'Document deleted successfully',
              type: SnackBarType.success,
            );
            Navigator.of(context).pop();
          } else {
            NavigationUtils.showSnackBar(
              context,
              'Failed to delete document',
              type: SnackBarType.error,
            );
          }
        }
      } catch (e) {
        if (context.mounted) {
          NavigationUtils.showSnackBar(
            context,
            'Failed to delete document',
            type: SnackBarType.error,
          );
        }
      }
    }
  }
}



// Document Create/Edit Screen
class DocumentCreateScreen extends StatefulWidget {
  final Document? document;

  const DocumentCreateScreen({super.key, this.document});

  @override
  State<DocumentCreateScreen> createState() => _DocumentCreateScreenState();
}

class _DocumentCreateScreenState extends State<DocumentCreateScreen> {
  final PageController _pageController = PageController();
  int _currentStep = 0;
  final int _totalSteps = 4;

  // Form controllers and data
  late String _documentType;
  late String _documentNumber;
  late DateTime _documentDate;
  DateTime? _dueDate;
  String? _selectedCustomerId;
  final List<DocumentItem> _items = [];
  String _notes = '';
  String _terms = 'Payment due within 30 days';
  String _currency = AppConstants.defaultCurrency;
  String _currencySymbol = AppConstants.defaultCurrencySymbol;

  @override
  void initState() {
    super.initState();
    _initializeForm();
  }

  void _initializeForm() {
    if (widget.document != null) {
      // Edit mode
      final doc = widget.document!;
      _documentType = doc.type;
      _documentNumber = doc.number;
      _documentDate = doc.date;
      _dueDate = doc.dueDate;
      _selectedCustomerId = doc.customerId;
      _items.addAll(doc.items);
      _notes = doc.notes ?? '';
      _terms = doc.terms ?? 'Payment due within 30 days';
      _currency = doc.currency;
      _currencySymbol = doc.currencySymbol;
    } else {
      // Create mode
      _documentType = 'Quotation';
      _documentNumber = ''; // Will be generated
      _documentDate = DateTime.now();
      _dueDate = DateTime.now().add(const Duration(days: 30));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: widget.document != null ? 'Edit Document' : 'Create Document',
        actions: [
          if (_currentStep > 0)
            IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: _previousStep,
            ),
        ],
      ),
      body: Column(
        children: [
          _buildProgressIndicator(),
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildDocumentInfoStep(),
                _buildCustomerSelectionStep(),
                _buildItemsStep(),
                _buildReviewStep(),
              ],
            ),
          ),
          _buildBottomNavigation(),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: List.generate(_totalSteps, (index) {
          final isActive = index <= _currentStep;
          
          return Expanded(
            child: Container(
              height: 4,
              margin: EdgeInsets.only(
                right: index < _totalSteps - 1 ? AppSpacing.sm : 0,
              ),
              decoration: BoxDecoration(
                color: isActive ? AppColors.primaryColor : AppColors.borderColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildDocumentInfoStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Document Information', style: AppTextStyles.h3),
          const SizedBox(height: AppSpacing.lg),
          DropdownField<String>(
            label: 'Document Type',
            value: _documentType,
            items: AppConstants.documentTypes.map((type) => 
              DropdownItem(value: type, label: type)
            ).toList(),
            onChanged: (value) => setState(() => _documentType = value!),
          ),
          const SizedBox(height: AppSpacing.lg),
          DatePickerField(
            label: 'Document Date',
            value: _documentDate,
            onChanged: (date) => setState(() => _documentDate = date),
          ),
          const SizedBox(height: AppSpacing.lg),
          if (_documentType == 'Invoice' || _documentType == 'Bill')
            DatePickerField(
              label: 'Due Date',
              value: _dueDate,
              onChanged: (date) => setState(() => _dueDate = date),
            ),
          const SizedBox(height: AppSpacing.lg),
          DropdownField<String>(
            label: 'Currency',
            value: _currency,
            items: AppConstants.currencies.map((currency) => 
              DropdownItem(
                value: currency['code']!,
                label: '${currency['name']} (${currency['symbol']})',
              )
            ).toList(),
            onChanged: (value) {
              setState(() {
                _currency = value!;
                final currencyData = AppConstants.currencies.firstWhere(
                  (c) => c['code'] == value,
                );
                _currencySymbol = currencyData['symbol']!;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerSelectionStep() {
    return Consumer<CustomersProvider>(
      builder: (context, customersProvider, _) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Select Customer', style: AppTextStyles.h3),
                  const SizedBox(height: AppSpacing.lg),
                  AppSearchBar(
                    hint: 'Search customers...',
                    onChanged: customersProvider.updateSearchQuery,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  CustomButton(
                    text: 'Add New Customer',
                    type: ButtonType.secondary,
                    icon: const Icon(Icons.person_add, size: 18),
                    isFullWidth: false,
                    onPressed: () async {
                      final result = await Navigator.of(context).pushNamed('/customer/create');
                      if (result is Customer) {
                        setState(() {
                          _selectedCustomerId = result.id;
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: customersProvider.isLoading
                  ? const LoadingWidget(message: 'Loading customers...')
                  : customersProvider.filteredCustomers.isEmpty
                      ? const EmptyStateWidget(
                          icon: Icons.people,
                          title: 'No Customers Found',
                          message: 'Add customers to create documents.',
                        )
                      : ListView.builder(
                          itemCount: customersProvider.filteredCustomers.length,
                          itemBuilder: (context, index) {
                            final customer = customersProvider.filteredCustomers[index];
                            final isSelected = _selectedCustomerId == customer.id;
                            
                            return CustomListTile(
                              leading: AvatarWidget(name: customer.name),
                              title: customer.name,
                              subtitle: customer.email.isNotEmpty ? customer.email : customer.phone,
                              trailing: isSelected 
                                  ? const Icon(Icons.check_circle, color: AppColors.primaryColor)
                                  : null,
                              onTap: () {
                                setState(() {
                                  _selectedCustomerId = customer.id;
                                });
                              },
                            );
                          },
                        ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildItemsStep() {
    return Consumer<ItemsProvider>(
      builder: (context, itemsProvider, _) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Add Items', style: AppTextStyles.h3),
                      CustomButton(
                        text: 'Add Item',
                        type: ButtonType.secondary,
                        icon: const Icon(Icons.add, size: 18),
                        isFullWidth: false,
                        onPressed: () => _showAddItemDialog(),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  if (_items.isNotEmpty) _buildItemsSummary(),
                ],
              ),
            ),
            Expanded(
              child: _items.isEmpty
                  ? const EmptyStateWidget(
                      icon: Icons.inventory,
                      title: 'No Items Added',
                      message: 'Add items to your document.',
                    )
                  : ListView.builder(
                      itemCount: _items.length,
                      itemBuilder: (context, index) {
                        final item = _items[index];
                        return CustomCard(
                          margin: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.xs,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      item.name,
                                      style: AppTextStyles.bodyMedium.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete, color: AppColors.errorColor),
                                    onPressed: () => _removeItem(index),
                                  ),
                                ],
                              ),
                              if (item.description.isNotEmpty) ...[
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  item.description,
                                  style: AppTextStyles.bodySmall.copyWith(
                                    color: AppColors.textSecondaryColor,
                                  ),
                                ),
                              ],
                              const SizedBox(height: AppSpacing.sm),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Qty: ${item.quantity} ${item.unit}',
                                      style: AppTextStyles.bodySmall,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Rate: ${CurrencyUtils.formatAmount(item.unitPrice, _currencySymbol)}',
                                      style: AppTextStyles.bodySmall,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Total: ${CurrencyUtils.formatAmount(item.total, _currencySymbol)}',
                                      style: AppTextStyles.bodySmall.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildItemsSummary() {
    final calculations = DocumentCalculations.calculateTotals(_items);
    
    return CustomCard(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Subtotal'),
              Text(CurrencyUtils.formatAmount(calculations.subtotal, _currencySymbol)),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Tax'),
              Text(CurrencyUtils.formatAmount(calculations.taxAmount, _currencySymbol)),
            ],
          ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                CurrencyUtils.formatAmount(calculations.total, _currencySymbol),
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReviewStep() {
    final calculations = DocumentCalculations.calculateTotals(_items);
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Review Document', style: AppTextStyles.h3),
          const SizedBox(height: AppSpacing.lg),
          
          // Document Info
          CustomCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Document Information', style: AppTextStyles.h4),
                const SizedBox(height: AppSpacing.sm),
                Text('Type: $_documentType'),
                Text('Date: ${AppDateUtils.formatDate(_documentDate)}'),
                if (_dueDate != null)
                  Text('Due Date: ${AppDateUtils.formatDate(_dueDate!)}'),
                Text('Currency: $_currency'),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          
          // Customer Info
          Consumer<CustomersProvider>(
            builder: (context, provider, _) {
              final customer = provider.customers.cast<Customer?>().firstWhere(
                (c) => c?.id == _selectedCustomerId,
                orElse: () => null,
              );
              
              return CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Customer', style: AppTextStyles.h4),
                    const SizedBox(height: AppSpacing.sm),
                    if (customer != null) ...[
                      Text('Name: ${customer.name}'),
                      if (customer.email.isNotEmpty)
                        Text('Email: ${customer.email}'),
                      if (customer.phone.isNotEmpty)
                        Text('Phone: ${customer.phone}'),
                    ] else
                      const Text('No customer selected'),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: AppSpacing.md),
          
          // Items Summary
          CustomCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Items', style: AppTextStyles.h4),
                const SizedBox(height: AppSpacing.sm),
                Text('${_items.length} item(s)'),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Subtotal:'),
                    Text(CurrencyUtils.formatAmount(calculations.subtotal, _currencySymbol)),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Tax:'),
                    Text(CurrencyUtils.formatAmount(calculations.taxAmount, _currencySymbol)),
                  ],
                ),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total:',
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      CurrencyUtils.formatAmount(calculations.total, _currencySymbol),
                      style: AppTextStyles.h4.copyWith(
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          
          // Notes and Terms
          CustomTextField(
            label: 'Notes (Optional)',
            hint: 'Add any notes...',
            initialValue: _notes,
            maxLines: 3,
            onChanged: (value) => _notes = value,
          ),
          const SizedBox(height: AppSpacing.md),
          CustomTextField(
            label: 'Terms & Conditions',
            hint: 'Enter terms and conditions...',
            initialValue: _terms,
            maxLines: 3,
            onChanged: (value) => _terms = value,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          if (_currentStep > 0)
            Expanded(
              child: CustomButton(
                text: 'Previous',
                type: ButtonType.secondary,
                onPressed: _previousStep,
              ),
            ),
          if (_currentStep > 0) const SizedBox(width: AppSpacing.md),
          Expanded(
            child: CustomButton(
              text: _currentStep == _totalSteps - 1 ? 'Save Document' : 'Next',
              onPressed: _currentStep == _totalSteps - 1 ? _saveDocument : _nextStep,
            ),
          ),
        ],
      ),
    );
  }

  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      if (_validateCurrentStep()) {
        setState(() {
          _currentStep++;
        });
        _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  bool _validateCurrentStep() {
    switch (_currentStep) {
      case 0:
        // Document info validation
        return true;
      case 1:
        // Customer selection validation
        if (_selectedCustomerId == null) {
          NavigationUtils.showSnackBar(
            context,
            'Please select a customer',
            type: SnackBarType.error,
          );
          return false;
        }
        return true;
      case 2:
        // Items validation
        if (_items.isEmpty) {
          NavigationUtils.showSnackBar(
            context,
            'Please add at least one item',
            type: SnackBarType.error,
          );
          return false;
        }
        return true;
      default:
        return true;
    }
  }

  void _showAddItemDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => AddItemSheet(
        onItemAdded: _addItem,
        currencySymbol: _currencySymbol,
      ),
    );
  }

  void _addItem(DocumentItem item) {
    setState(() {
      _items.add(item.copyWith(
        id: DatabaseService.generateId(),
        documentId: '', // Will be set when document is saved
      ));
    });
  }

  void _removeItem(int index) {
    setState(() {
      _items.removeAt(index);
    });
  }

  Future<void> _saveDocument() async {
    try {
      final calculations = DocumentCalculations.calculateTotals(_items);
      
      final document = Document(
        id: widget.document?.id ?? DatabaseService.generateId(),
        type: _documentType,
        number: _documentNumber,
        customerId: _selectedCustomerId!,
        date: _documentDate,
        dueDate: _dueDate,
        status: 'Draft',
        currency: _currency,
        currencySymbol: _currencySymbol,
        items: _items.map((item) => item.copyWith(
          documentId: widget.document?.id ?? DatabaseService.generateId(),
        )).toList(),
        subtotal: calculations.subtotal,
        taxAmount: calculations.taxAmount,
        discountAmount: calculations.discountAmount,
        total: calculations.total,
        notes: _notes.isNotEmpty ? _notes : null,
        terms: _terms.isNotEmpty ? _terms : null,
        createdAt: widget.document?.createdAt ?? DateTime.now(),
        updatedAt: DateTime.now(),
      );

      final documentsProvider = Provider.of<DocumentsProvider>(context, listen: false);
      
      bool success;
      if (widget.document != null) {
        success = await documentsProvider.updateDocument(document);
      } else {
        success = await documentsProvider.createDocument(document);
      }

      if (mounted) {
        if (success) {
          NavigationUtils.showSnackBar(
            context,
            widget.document != null ? 'Document updated successfully' : 'Document created successfully',
            type: SnackBarType.success,
          );
          Navigator.of(context).pop();
        } else {
          NavigationUtils.showSnackBar(
            context,
            documentsProvider.error ?? 'Failed to save document',
            type: SnackBarType.error,
          );
        }
      }
    } catch (e) {
      if (mounted) {
        NavigationUtils.showSnackBar(
          context,
          'Failed to save document: ${e.toString()}',
          type: SnackBarType.error,
        );
      }
    }
  }
}

// Add Item Sheet
class AddItemSheet extends StatefulWidget {
  final Function(DocumentItem) onItemAdded;
  final String currencySymbol;

  const AddItemSheet({
    super.key,
    required this.onItemAdded,
    required this.currencySymbol,
  });

  @override
  State<AddItemSheet> createState() => _AddItemSheetState();
}

class _AddItemSheetState extends State<AddItemSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _quantityController = TextEditingController(text: '1');
  final _priceController = TextEditingController();
  final _taxRateController = TextEditingController(text: '18');
  String _unit = 'pcs';

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
    _taxRateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        top: AppSpacing.lg,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.lg,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Add Item', style: AppTextStyles.h4),
            const SizedBox(height: AppSpacing.lg),
            
            CustomTextField(
              label: 'Item Name',
              hint: 'Enter item name',
              controller: _nameController,
              validator: (value) => ValidationService.validateRequired(value, 'Item name'),
            ),
            const SizedBox(height: AppSpacing.md),
            
            CustomTextField(
              label: 'Description (Optional)',
              hint: 'Enter item description',
              controller: _descriptionController,
              maxLines: 2,
            ),
            const SizedBox(height: AppSpacing.md),
            
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: CustomTextField(
                    label: 'Quantity',
                    hint: '1',
                    controller: _quantityController,
                    keyboardType: TextInputType.number,
                    validator: (value) => ValidationService.validateNumber(value, 'Quantity'),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: DropdownField<String>(
                    label: 'Unit',
                    value: _unit,
                    items: ['pcs', 'kg', 'hrs', 'days', 'months'].map((unit) => 
                      DropdownItem(value: unit, label: unit)
                    ).toList(),
                    onChanged: (value) => setState(() => _unit = value!),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    label: 'Unit Price',
                    hint: '0.00',
                    controller: _priceController,
                    keyboardType: TextInputType.number,
                    prefixText: widget.currencySymbol,
                    validator: (value) => ValidationService.validateAmount(value, 'Price'),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: CustomTextField(
                    label: 'Tax Rate (%)',
                    hint: '18',
                    controller: _taxRateController,
                    keyboardType: TextInputType.number,
                    suffixText: '%',
                    validator: ValidationService.validatePercentage,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    text: 'Cancel',
                    type: ButtonType.secondary,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: CustomButton(
                    text: 'Add Item',
                    onPressed: _addItem,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _addItem() {
    if (!_formKey.currentState!.validate()) return;

    final quantity = double.parse(_quantityController.text);
    final unitPrice = double.parse(_priceController.text);
    final taxRate = double.parse(_taxRateController.text);
    
    final item = DocumentItem(
      id: DatabaseService.generateId(),
      documentId: '',
      itemId: DatabaseService.generateId(),
      name: _nameController.text.trim(),
      description: _descriptionController.text.trim(),
      quantity: quantity,
      unitPrice: unitPrice,
      discount: 0,
      taxRate: taxRate,
      total: DocumentCalculations.calculateItemTotal(DocumentItem(
        id: '',
        documentId: '',
        itemId: '',
        name: '',
        description: '',
        quantity: quantity,
        unitPrice: unitPrice,
        discount: 0,
        taxRate: taxRate,
        total: 0,
        unit: _unit,
      )),
      unit: _unit,
    );

    widget.onItemAdded(item);
    Navigator.of(context).pop();
  }
}


// Customers Screen
class CustomersScreen extends StatefulWidget {
  const CustomersScreen({super.key});

  @override
  State<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Customers'),
      body: Consumer<CustomersProvider>(
        builder: (context, customersProvider, _) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: AppSearchBar
(
                  hint: 'Search customers...',
                  onChanged: customersProvider.updateSearchQuery,
                ),
              ),
              Expanded(
                child: customersProvider.isLoading
                    ? const LoadingWidget(message: 'Loading customers...')
                    : customersProvider.filteredCustomers.isEmpty
                        ? EmptyStateWidget(
                            icon: Icons.people,
                            title: 'No Customers Found',
                            message: customersProvider.searchQuery.isNotEmpty
                                ? 'No customers match your search.'
                                : 'Add your first customer to get started.',
                            actionText: 'Add Customer',
                            onActionPressed: () => Navigator.of(context).pushNamed('/customer/create'),
                          )
                        : RefreshIndicator(
                            onRefresh: () => customersProvider.loadCustomers(),
                            child: ListView.builder(
                              itemCount: customersProvider.filteredCustomers.length,
                              itemBuilder: (context, index) {
                                final customer = customersProvider.filteredCustomers[index];
                                return CustomListTile(
                                  leading: AvatarWidget(name: customer.name),
                                  title: customer.name,
                                  subtitle: customer.email.isNotEmpty ? customer.email : customer.phone,
                                  trailing: PopupMenuButton<String>(
                                    onSelected: (value) => _handleCustomerAction(context, value, customer),
                                    itemBuilder: (context) => [
                                      const PopupMenuItem(value: 'view', child: Text('View Details')),
                                      const PopupMenuItem(value: 'edit', child: Text('Edit')),
                                      const PopupMenuItem(value: 'delete', child: Text('Delete')),
                                    ],
                                  ),
                                  onTap: () => Navigator.of(context).pushNamed('/customer/view', arguments: customer),
                                );
                              },
                            ),
                          ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _handleCustomerAction(BuildContext context, String action, Customer customer) {
    switch (action) {
      case 'view':
        Navigator.of(context).pushNamed('/customer/view', arguments: customer);
        break;
      case 'edit':
        Navigator.of(context).pushNamed('/customer/edit', arguments: customer);
        break;
      case 'delete':
        _deleteCustomer(context, customer);
        break;
    }
  }

  Future<void> _deleteCustomer(BuildContext context, Customer customer) async {
    final confirmed = await NavigationUtils.showConfirmDialog(
      context,
      title: 'Delete Customer',
      message: 'Are you sure you want to delete ${customer.name}?',
      confirmText: 'Delete',
      isDestructive: true,
    );

    if (confirmed == true) {
      final customersProvider = Provider.of<CustomersProvider>(context, listen: false);
      final success = await customersProvider.deleteCustomer(customer.id);
      
      if (context.mounted) {
        NavigationUtils.showSnackBar(
          context,
          success ? 'Customer deleted successfully' : customersProvider.error ?? 'Failed to delete customer',
          type: success ? SnackBarType.success : SnackBarType.error,
        );
      }
    }
  }
}

// Customer Form Screen
class CustomerFormScreen extends StatefulWidget {
  final Customer? customer;

  const CustomerFormScreen({super.key, this.customer});

  @override
  State<CustomerFormScreen> createState() => _CustomerFormScreenState();
}

class _CustomerFormScreenState extends State<CustomerFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _countryController = TextEditingController();
  final _zipCodeController = TextEditingController();
  final _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.customer != null) {
      _populateForm();
    }
  }

  void _populateForm() {
    final customer = widget.customer!;
    _nameController.text = customer.name;
    _emailController.text = customer.email;
    _phoneController.text = customer.phone;
    _addressController.text = customer.address;
    _cityController.text = customer.city;
    _stateController.text = customer.state;
    _countryController.text = customer.country;
    _zipCodeController.text = customer.zipCode;
    _notesController.text = customer.notes ?? '';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _countryController.dispose();
    _zipCodeController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: widget.customer != null ? 'Edit Customer' : 'Add Customer',
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(
                label: 'Customer Name',
                hint: 'Enter customer name',
                controller: _nameController,
                validator: (value) => ValidationService.validateRequired(value, 'Customer name'),
              ),
              const SizedBox(height: AppSpacing.lg),
              CustomTextField(
                label: 'Email',
                hint: 'Enter email address',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                validator: ValidationService.validateEmail,
              ),
              const SizedBox(height: AppSpacing.lg),
              CustomTextField(
                label: 'Phone',
                hint: 'Enter phone number',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                validator: ValidationService.validatePhone,
              ),
              const SizedBox(height: AppSpacing.lg),
              CustomTextField(
                label: 'Address',
                hint: 'Enter address',
                controller: _addressController,
                maxLines: 2,
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      label: 'City',
                      hint: 'Enter city',
                      controller: _cityController,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: CustomTextField(
                      label: 'State',
                      hint: 'Enter state',
                      controller: _stateController,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      label: 'Country',
                      hint: 'Enter country',
                      controller: _countryController,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: CustomTextField(
                      label: 'ZIP Code',
                      hint: 'Enter ZIP',
                      controller: _zipCodeController,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              CustomTextField(
                label: 'Notes (Optional)',
                hint: 'Add any notes...',
                controller: _notesController,
                maxLines: 3,
              ),
              const SizedBox(height: AppSpacing.xl),
              Consumer<CustomersProvider>(
                builder: (context, customersProvider, _) {
                  return CustomButton(
                    text: widget.customer != null ? 'Update Customer' : 'Add Customer',
                    onPressed: customersProvider.isLoading ? null : _saveCustomer,
                    isLoading: customersProvider.isLoading,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _saveCustomer() async {
    if (!_formKey.currentState!.validate()) return;

    final customer = Customer(
      id: widget.customer?.id ?? DatabaseService.generateId(),
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      address: _addressController.text.trim(),
      city: _cityController.text.trim(),
      state: _stateController.text.trim(),
      country: _countryController.text.trim(),
      zipCode: _zipCodeController.text.trim(),
      notes: _notesController.text.trim().isNotEmpty ? _notesController.text.trim() : null,
      createdAt: widget.customer?.createdAt ?? DateTime.now(),
    );

    final customersProvider = Provider.of<CustomersProvider>(context, listen: false);
    
    bool success;
    if (widget.customer != null) {
      success = await customersProvider.updateCustomer(customer);
    } else {
      success = await customersProvider.createCustomer(customer);
    }

    if (mounted) {
      if (success) {
        NavigationUtils.showSnackBar(
          context,
          widget.customer != null ? 'Customer updated successfully' : 'Customer added successfully',
          type: SnackBarType.success,
        );
        Navigator.of(context).pop(customer);
      } else {
        NavigationUtils.showSnackBar(
          context,
          customersProvider.error ?? 'Failed to save customer',
          type: SnackBarType.error,
        );
      }
    }
  }
}

// Customer Detail Screen
class CustomerDetailScreen extends StatelessWidget {
  final Customer customer;

  const CustomerDetailScreen({super.key, required this.customer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: customer.name,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => Navigator.of(context).pushNamed('/customer/edit', arguments: customer),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            CustomCard(
              child: Column(
                children: [
                  AvatarWidget(
                    name: customer.name,
                    size: 80,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(customer.name, style: AppTextStyles.h3),
                  const SizedBox(height: AppSpacing.sm),
                  if (customer.email.isNotEmpty)
                    Text(
                      customer.email,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondaryColor,
                      ),
                    ),
                  if (customer.phone.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      customer.phone,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondaryColor,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            if (customer.fullAddress.isNotEmpty)
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Address', style: AppTextStyles.h4),
                    const SizedBox(height: AppSpacing.sm),
                    Text(customer.fullAddress),
                  ],
                ),
              ),
            const SizedBox(height: AppSpacing.md),
            if (customer.notes != null && customer.notes!.isNotEmpty)
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Notes', style: AppTextStyles.h4),
                    const SizedBox(height: AppSpacing.sm),
                    Text(customer.notes!),
                  ],
                ),
              ),
            const SizedBox(height: AppSpacing.md),
            _buildQuickActions(context),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Quick Actions', style: AppTextStyles.h4),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              if (customer.phone.isNotEmpty)
                Expanded(
                  child: CustomButton(
                    text: 'Call',
                    type: ButtonType.secondary,
                    icon: const Icon(Icons.phone, size: 18),
                    onPressed: () => PlatformUtils.launchPhone(customer.phone),
                  ),
                ),
              if (customer.phone.isNotEmpty && customer.email.isNotEmpty)
                const SizedBox(width: AppSpacing.sm),
              if (customer.email.isNotEmpty)
                Expanded(
                  child: CustomButton(
                    text: 'Email',
                    type: ButtonType.secondary,
                    icon: const Icon(Icons.email, size: 18),
                    onPressed: () => PlatformUtils.launchEmail(customer.email),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          CustomButton(
            text: 'Create Document',
            icon: const Icon(Icons.add, size: 18),
            onPressed: () {
              // Navigate to document creation with pre-selected customer
              Navigator.of(context).pushNamed('/document/create');
            },
          ),
        ],
      ),
    );
  }
}

// Items Screen
class ItemsScreen extends StatefulWidget {
  const ItemsScreen({super.key});

  @override
  State<ItemsScreen> createState() => _ItemsScreenState();
}

class _ItemsScreenState extends State<ItemsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Items'),
      body: Consumer<ItemsProvider>(
        builder: (context, itemsProvider, _) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: AppSearchBar(
                  hint: 'Search items...',
                  onChanged: itemsProvider.updateSearchQuery,
                ),
              ),
              Expanded(
                child: itemsProvider.isLoading
                    ? const LoadingWidget(message: 'Loading items...')
                    : itemsProvider.filteredItems.isEmpty
                        ? EmptyStateWidget(
                            icon: Icons.inventory,
                            title: 'No Items Found',
                            message: itemsProvider.searchQuery.isNotEmpty
                                ? 'No items match your search.'
                                : 'Add your first item to get started.',
                            actionText: 'Add Item',
                            onActionPressed: () => Navigator.of(context).pushNamed('/item/create'),
                          )
                        : RefreshIndicator(
                            onRefresh: () => itemsProvider.loadItems(),
                            child: ListView.builder(
                              itemCount: itemsProvider.filteredItems.length,
                              itemBuilder: (context, index) {
                                final item = itemsProvider.filteredItems[index];
                                return CustomCard(
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.md,
                                    vertical: AppSpacing.xs,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              item.name,
                                              style: AppTextStyles.bodyMedium.copyWith(
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                          PopupMenuButton<String>(
                                            onSelected: (value) => _handleItemAction(context, value, item),
                                            itemBuilder: (context) => [
                                              const PopupMenuItem(value: 'edit', child: Text('Edit')),
                                              const PopupMenuItem(value: 'delete', child: Text('Delete')),
                                            ],
                                          ),
                                        ],
                                      ),
                                      if (item.description.isNotEmpty) ...[
                                        const SizedBox(height: AppSpacing.xs),
                                        Text(
                                          item.description,
                                          style: AppTextStyles.bodySmall.copyWith(
                                            color: AppColors.textSecondaryColor,
                                          ),
                                        ),
                                      ],
                                      const SizedBox(height: AppSpacing.sm),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              'Price: ${CurrencyUtils.formatAmount(item.price)}',
                                              style: AppTextStyles.bodySmall,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              'Unit: ${item.unit}',
                                              style: AppTextStyles.bodySmall,
                                            ),
                                          ),
                                          if (item.category != null)
                                            Expanded(
                                              child: Text(
                                                'Category: ${item.category}',
                                                style: AppTextStyles.bodySmall,
                                              ),
                                            ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _handleItemAction(BuildContext context, String action, Item item) {
    switch (action) {
      case 'edit':
        Navigator.of(context).pushNamed('/item/edit', arguments: item);
        break;
      case 'delete':
        _deleteItem(context, item);
        break;
    }
  }

  Future<void> _deleteItem(BuildContext context, Item item) async {
    final confirmed = await NavigationUtils.showConfirmDialog(
      context,
      title: 'Delete Item',
      message: 'Are you sure you want to delete ${item.name}?',
      confirmText: 'Delete',
      isDestructive: true,
    );

    if (confirmed == true) {
      final itemsProvider = Provider.of<ItemsProvider>(context, listen: false);
      final success = await itemsProvider.deleteItem(item.id);
      
      if (context.mounted) {
        NavigationUtils.showSnackBar(
          context,
          success ? 'Item deleted successfully' : itemsProvider.error ?? 'Failed to delete item',
          type: success ? SnackBarType.success : SnackBarType.error,
        );
      }
    }
  }
}

// Item Form Screen
class ItemFormScreen extends StatefulWidget {
  final Item? item;

  const ItemFormScreen({super.key, this.item});

  @override
  State<ItemFormScreen> createState() => _ItemFormScreenState();
}

class _ItemFormScreenState extends State<ItemFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _taxRateController = TextEditingController(text: '18');
  final _categoryController = TextEditingController();
  String _unit = 'pcs';

  @override
  void initState() {
    super.initState();
    if (widget.item != null) {
      _populateForm();
    }
  }

  void _populateForm() {
    final item = widget.item!;
    _nameController.text = item.name;
    _descriptionController.text = item.description;
    _priceController.text = item.price.toString();
    _taxRateController.text = item.taxRate.toString();
    _categoryController.text = item.category ?? '';
    _unit = item.unit;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _taxRateController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: widget.item != null ? 'Edit Item' : 'Add Item',
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(
                label: 'Item Name',
                hint: 'Enter item name',
                controller: _nameController,
                validator: (value) => ValidationService.validateRequired(value, 'Item name'),
              ),
              const SizedBox(height: AppSpacing.lg),
              CustomTextField(
                label: 'Description',
                hint: 'Enter item description',
                controller: _descriptionController,
                maxLines: 3,
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: CustomTextField(
                      label: 'Price',
                      hint: '0.00',
                      controller: _priceController,
                      keyboardType: TextInputType.number,
                      validator: (value) => ValidationService.validateAmount(value, 'Price'),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: DropdownField<String>(
                      label: 'Unit',
                      value: _unit,
                      items: ['pcs', 'kg', 'hrs', 'days', 'months', 'years'].map((unit) => 
                        DropdownItem(value: unit, label: unit)
                      ).toList(),
                      onChanged: (value) => setState(() => _unit = value!),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      label: 'Tax Rate (%)',
                      hint: '18',
                      controller: _taxRateController,
                      keyboardType: TextInputType.number,
                      validator: ValidationService.validatePercentage,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: CustomTextField(
                      label: 'Category (Optional)',
                      hint: 'Enter category',
                      controller: _categoryController,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              Consumer<ItemsProvider>(
                builder: (context, itemsProvider, _) {
                  return CustomButton(
                    text: widget.item != null ? 'Update Item' : 'Add Item',
                    onPressed: itemsProvider.isLoading ? null : _saveItem,
                    isLoading: itemsProvider.isLoading,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _saveItem() async {
    if (!_formKey.currentState!.validate()) return;

    final item = Item(
      id: widget.item?.id ?? DatabaseService.generateId(),
      name: _nameController.text.trim(),
      description: _descriptionController.text.trim(),
      price: double.parse(_priceController.text),
      taxRate: double.parse(_taxRateController.text),
      unit: _unit,
      category: _categoryController.text.trim().isNotEmpty ? _categoryController.text.trim() : null,
      createdAt: widget.item?.createdAt ?? DateTime.now(),
    );

    final itemsProvider = Provider.of<ItemsProvider>(context, listen: false);
    
    bool success;
    if (widget.item != null) {
      success = await itemsProvider.updateItem(item);
    } else {
      success = await itemsProvider.createItem(item);
    }

    if (mounted) {
      if (success) {
        NavigationUtils.showSnackBar(
          context,
          widget.item != null ? 'Item updated successfully' : 'Item added successfully',
          type: SnackBarType.success,
        );
        Navigator.of(context).pop();
      } else {
        NavigationUtils.showSnackBar(
          context,
          itemsProvider.error ?? 'Failed to save item',
          type: SnackBarType.error,
        );
      }
    }
  }
}

// Settings Screen
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Settings'),
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, _) {
          final user = authProvider.currentUser;
          
          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                // Profile Section
                CustomCard(
                  child: Column(
                    children: [
                      AvatarWidget(
                        name: user?.businessName ?? 'User',
                        imageUrl: user?.logoPath,
                        size: 80,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        user?.businessName ?? 'Business Name',
                        style: AppTextStyles.h4,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        user?.email ?? 'user@example.com',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textSecondaryColor,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      CustomButton(
                        text: 'Edit Profile',
                        type: ButtonType.secondary,
                        onPressed: () {
                          // TODO: Navigate to profile edit screen
                        },
                        isFullWidth: false,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                
                // Settings Options
                _buildSettingsSection('Business', [
                  _buildSettingsTile(
                    icon: Icons.business,
                    title: 'Business Information',
                    subtitle: 'Update your business details',
                    onTap: () {
                      // TODO: Navigate to business info screen
                    },
                  ),
                  _buildSettingsTile(
                    icon: Icons.palette,
                    title: 'Templates & Themes',
                    subtitle: 'Customize document templates',
                    onTap: () {
                      // TODO: Navigate to templates screen
                    },
                  ),
                  _buildSettingsTile(
                    icon: Icons.attach_money,
                    title: 'Currency & Tax',
                    subtitle: 'Configure currency and tax settings',
                    onTap: () {
                      // TODO: Navigate to currency settings
                    },
                  ),
                ]),
                
                _buildSettingsSection('Data', [
                  _buildSettingsTile(
                    icon: Icons.cloud_upload,
                    title: 'Backup Data',
                    subtitle: 'Export your data',
                    onTap: () => _backupData(context),
                  ),
                  _buildSettingsTile(
                    icon: Icons.cloud_download,
                    title: 'Restore Data',
                    subtitle: 'Import your data',
                    onTap: () => _restoreData(context),
                  ),
                ]),
                
                _buildSettingsSection('Support', [
                  _buildSettingsTile(
                    icon: Icons.help,
                    title: 'Help & Support',
                    subtitle: 'Get help and contact support',
                    onTap: () {
                      // TODO: Navigate to help screen
                    },
                  ),
                  _buildSettingsTile(
                    icon: Icons.info,
                    title: 'About',
                    subtitle: 'App version and information',
                    onTap: () => _showAboutDialog(context),
                  ),
                ]),
                
                const SizedBox(height: AppSpacing.lg),
                
                // Logout Button
                CustomButton(
                  text: 'Logout',
                  type: ButtonType.secondary,
                  backgroundColor: AppColors.errorColor,
                  foregroundColor: Colors.white,
                  onPressed: () => _logout(context),
                ),
                
                const SizedBox(height: AppSpacing.xl),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSettingsSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.md),
          child: Text(
            title,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondaryColor,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ),
        CustomCard(
          padding: EdgeInsets.zero,
          child: Column(children: children),
        ),
        const SizedBox(height: AppSpacing.lg),
      ],
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return CustomListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.primaryColor, size: 20),
      ),
      title: title,
      subtitle: subtitle,
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
      showDivider: false,
    );
  }

  Future<void> _backupData(BuildContext context) async {
    try {
      NavigationUtils.showLoadingDialog(context, message: 'Creating backup...');
      
      final backupData = await StorageService.backupData();
      
      if (context.mounted) {
        NavigationUtils.hideLoadingDialog(context);
        NavigationUtils.showSnackBar(
          context,
          'Data backup created successfully',
          type: SnackBarType.success,
        );
      }
    } catch (e) {
      if (context.mounted) {
        NavigationUtils.hideLoadingDialog(context);
        NavigationUtils.showSnackBar(
          context,
          'Failed to create backup',
          type: SnackBarType.error,
        );
      }
    }
  }

  Future<void> _restoreData(BuildContext context) async {
    final confirmed = await NavigationUtils.showConfirmDialog(
      context,
      title: 'Restore Data',
      message: 'This will replace all your current data. Are you sure?',
      confirmText: 'Restore',
      isDestructive: true,
    );

    if (confirmed == true) {
      try {
        NavigationUtils.showLoadingDialog(context, message: 'Restoring data...');
        
        // Mock restore functionality
        await Future.delayed(const Duration(seconds: 2));
        
        if (context.mounted) {
          NavigationUtils.hideLoadingDialog(context);
          NavigationUtils.showSnackBar(
            context,
            'Data restored successfully',
            type: SnackBarType.success,
          );
        }
      } catch (e) {
        if (context.mounted) {
          NavigationUtils.hideLoadingDialog(context);
          NavigationUtils.showSnackBar(
            context,
            'Failed to restore data',
            type: SnackBarType.error,
          );
        }
      }
    }
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About QuotationMaker'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Version: ${AppConstants.appVersion}'),
            const SizedBox(height: AppSpacing.sm),
            const Text('A professional invoicing and quotation app for businesses.'),
            const SizedBox(height: AppSpacing.sm),
            const Text('© 2024 QuotationMaker. All rights reserved.'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> _logout(BuildContext context) async {
    final confirmed = await NavigationUtils.showConfirmDialog(
      context,
      title: 'Logout',
      message: 'Are you sure you want to logout?',
      confirmText: 'Logout',
    );

    if (confirmed == true) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      await authProvider.logout();
      
      if (context.mounted) {
        Navigator.of(context).pushNamedAndRemoveUntil(
          '/login',
          (route) => false,
        );
      }
    }
  }
}
