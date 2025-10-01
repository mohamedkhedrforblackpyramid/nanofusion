import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../models/service_model.dart';
import '../models/branch_model.dart';
import '../services/data_service.dart';

class BookingScreen extends StatefulWidget {
  final ServiceModel? selectedService;

  const BookingScreen({
    super.key,
    this.selectedService,
    
  });

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen>
    with TickerProviderStateMixin {
  final DataService _dataService = DataService();
  final _formKey = GlobalKey<FormState>();
  final PageController _pageController = PageController();
  
  ServiceModel? _selectedService;
  BranchModel? _selectedBranch;
  DateTime? _selectedDate;
  String _selectedTime = '';
  String _customerName = '';
  String _customerPhone = '';
  String _customerEmail = '';
  String _carModel = '';
  String _carYear = '';
  String _notes = '';
  List<String> _carMakes = [];
  List<String> _carModels = [];
  String _selectedCarMake = '';
  bool _isLoadingMakes = true;
  bool _isLoadingModels = false;
  int _currentStep = 0;
  bool _isSubmitting = false;

  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

  final List<String> _timeSlots = [
    '9:00 AM',
    '10:00 AM',
    '11:00 AM',
    '12:00 PM',
    '1:00 PM',
    '2:00 PM',
    '3:00 PM',
    '4:00 PM',
    '5:00 PM',
  ];

  final List<Map<String, dynamic>> _bookingSteps = [
    {
      'title': 'Select Service',
      'subtitle': 'Choose the service you want',
      'icon': Icons.build,
      'color': const Color(0xFF6366F1),
    },
    {
      'title': 'Select Branch',
      'subtitle': 'Choose the nearest branch',
      'icon': Icons.location_on,
      'color': const Color(0xFF10B981),
    },
    {
      'title': 'Date & Time',
      'subtitle': 'Set your preferred appointment',
      'icon': Icons.schedule,
      'color': const Color(0xFFF59E0B),
    },
    {
      'title': 'Your Information',
      'subtitle': 'Enter your personal details',
      'icon': Icons.person,
      'color': const Color(0xFFEF4444),
    },
    {
      'title': 'Car Information',
      'subtitle': 'Enter your car details',
      'icon': Icons.directions_car,
      'color': const Color(0xFF8B5CF6),
    },
    {
      'title': 'Confirmation',
      'subtitle': 'Review and submit your request',
      'icon': Icons.check_circle,
      'color': const Color(0xFF06B6D4),
    },
  ];

  @override
  void initState() {
    super.initState();
    _selectedService = widget.selectedService;
    _loadCarMakes();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    ));

    _fadeController.forward();
    _slideController.forward();
    _scaleController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _loadCarMakes() async {
    try {
      final makes = await _dataService.getCarMakes();
      setState(() {
        _carMakes = makes;
        _isLoadingMakes = false;
      });
    } catch (e) {
      setState(() {
        _isLoadingMakes = false;
      });
    }
  }

  Future<void> _loadCarModels(String make) async {
    if (make.isEmpty) return;
    
    setState(() {
      _isLoadingModels = true;
      _carModels = [];
      _carModel = '';
    });

    try {
      final models = await _dataService.getCarModels(make);
      setState(() {
        _carModels = models;
        _isLoadingModels = false;
      });
    } catch (e) {
      setState(() {
        _isLoadingModels = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.textPrimary,
            size: 28,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Book Your Appointment',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x40000000),
                          blurRadius: 20,
                          offset: Offset(0, -5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildProgressIndicator(),
                        Expanded(
                          child: PageView(
                            controller: _pageController,
                            onPageChanged: (index) {
                              setState(() {
                                _currentStep = index;
                              });
                            },
                            children: [
                              _buildServiceSelectionPage(),
                              _buildBranchSelectionPage(),
                              _buildDateTimeSelectionPage(),
                              _buildCustomerInfoPage(),
                              _buildCarInfoPage(),
                              _buildConfirmationPage(),
                            ],
                          ),
                        ),
                        _buildNavigationButtons(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      height: 120,
      decoration: const BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: AppColors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Book Your Appointment',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Simple Steps',
                      style: TextStyle(
                        color: AppColors.white.withOpacity(0.9),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.calendar_today,
                  color: AppColors.white,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: List.generate(_bookingSteps.length, (index) {
              final isActive = index <= _currentStep;
              final isCompleted = index < _currentStep;
              
              return Expanded(
            child: Row(
              children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? AppColors.accent
                            : isActive
                                ? AppColors.accent
                                : AppColors.grey600,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: isCompleted
                            ? const Icon(
                                Icons.check,
                                color: AppColors.black,
                                size: 16,
                              )
                            : Text(
                                '${index + 1}',
                                style: TextStyle(
                                  color: isActive
                                      ? AppColors.black
                                      : AppColors.grey300,
            fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                      ),
                    ),
                    if (index < _bookingSteps.length - 1)
                Expanded(
                        child: Container(
                          height: 2,
                          color: isCompleted
                              ? AppColors.accent
                              : AppColors.grey600,
                        ),
                      ),
                  ],
                ),
              );
            }),
        ),
        const SizedBox(height: 16),
                      Text(
            _bookingSteps[_currentStep]['title'] as String,
                        style: const TextStyle(
              fontSize: 18,
                          fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
                        ),
                      ),
          const SizedBox(height: 4),
                      Text(
            _bookingSteps[_currentStep]['subtitle'] as String,
                        style: const TextStyle(
              fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
        ],
      ),
    );
  }

  Widget _buildServiceSelectionPage() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Choose the Right Service for You',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'All our services meet the highest quality standards',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: _dataService.getServices().length,
              itemBuilder: (context, index) {
                final service = _dataService.getServices()[index];
                final isSelected = _selectedService?.id == service.id;
                
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Material(
                    elevation: isSelected ? 8 : 2,
                    borderRadius: BorderRadius.circular(16),
                    color: isSelected 
                        ? AppColors.surfaceElevated
                        : AppColors.surface,
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          _selectedService = service;
                        });
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.accent
                                : AppColors.grey600,
                            width: isSelected ? 2 : 1,
                          ),
            ),
            child: Row(
              children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.accent
                                    : AppColors.grey600,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Icons.build,
                                color: isSelected
                                    ? AppColors.black
                                    : AppColors.grey300,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                                    service.name,
                                    style: TextStyle(
                          fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: isSelected
                                          ? AppColors.accent
                                          : AppColors.textPrimary,
                        ),
                      ),
                                  const SizedBox(height: 4),
                      Text(
                                    service.description,
                        style: const TextStyle(
                                      fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                                  const SizedBox(height: 8),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 4,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.accent,
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          '\$${service.price.toStringAsFixed(0)}',
                        style: const TextStyle(
                                            color: AppColors.black,
                          fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.grey600,
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: const Text(
                                          '2-4 hours',
                                          style: TextStyle(
                                            color: AppColors.grey300,
                                            fontSize: 12,
                                          ),
                        ),
                      ),
                    ],
                  ),
                                ],
                              ),
                            ),
                            if (isSelected)
                              const Icon(
                                Icons.check_circle,
                                color: AppColors.accent,
                                size: 24,
                ),
              ],
            ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBranchSelectionPage() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
          const Text(
            'Choose the Nearest Branch',
            style: TextStyle(
              fontSize: 20,
            fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'All our branches are equipped with the latest technology',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: _dataService.getBranches().length,
              itemBuilder: (context, index) {
                final branch = _dataService.getBranches()[index];
                final isSelected = _selectedBranch?.id == branch.id;
                
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Material(
                    elevation: isSelected ? 8 : 2,
                    borderRadius: BorderRadius.circular(16),
                    color: isSelected 
                        ? AppColors.surfaceElevated
                        : AppColors.surface,
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          _selectedBranch = branch;
                        });
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.accent
                                : AppColors.grey600,
                            width: isSelected ? 2 : 1,
                          ),
            ),
            child: Row(
              children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.accent
                                    : AppColors.grey600,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Icons.location_on,
                                color: isSelected
                                    ? AppColors.black
                                    : AppColors.grey300,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                                    branch.name,
                                    style: TextStyle(
                          fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: isSelected
                                          ? AppColors.accent
                                          : AppColors.textPrimary,
                        ),
                      ),
                                  const SizedBox(height: 4),
                      Text(
                                    branch.address,
                        style: const TextStyle(
                                      fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                                  const SizedBox(height: 4),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.phone,
                                            size: 14,
                                            color: AppColors.textSecondary,
                                          ),
                                          const SizedBox(width: 4),
                                          Expanded(
                                            child: Text(
                                              branch.phone,
                        style: const TextStyle(
                                                fontSize: 12,
                          color: AppColors.textSecondary,
                                              ),
                        ),
                      ),
                    ],
                  ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.access_time,
                                            size: 14,
                                            color: AppColors.textSecondary,
                                          ),
                                          const SizedBox(width: 4),
                                          const Text(
                                            '9:00 AM - 6:00 PM',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: AppColors.textSecondary,
                                            ),
                ),
              ],
            ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            if (isSelected)
                              const Icon(
                                Icons.check_circle,
                                color: AppColors.accent,
                                size: 24,
                ),
              ],
            ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateTimeSelectionPage() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
          const Text(
            'Choose Your Preferred Date & Time',
            style: TextStyle(
              fontSize: 20,
            fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Select the time that fits your schedule',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildDateSelector(),
        const SizedBox(height: 16),
                  _buildTimeSelector(),
                  const SizedBox(height: 16),
                  _buildAvailableSlots(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerInfoPage() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your Personal Information',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Enter your details so we can contact you',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildInputField(
                      label: 'Full Name',
                      icon: Icons.person,
                      onChanged: (value) => _customerName = value,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your name';
                        }
                        return null;
                      },
        ),
        const SizedBox(height: 16),
                    _buildInputField(
                      label: 'Phone Number',
                      icon: Icons.phone,
                      keyboardType: TextInputType.phone,
                      onChanged: (value) => _customerPhone = value,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your phone number';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    _buildInputField(
                      label: 'Email Address',
                      icon: Icons.email,
                      keyboardType: TextInputType.emailAddress,
                      onChanged: (value) => _customerEmail = value,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        if (!value.contains('@')) {
                          return 'Please enter a valid email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    _buildInputField(
                      label: 'Additional Notes (Optional)',
                      icon: Icons.note,
                      maxLines: 3,
                      onChanged: (value) => _notes = value,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCarInfoPage() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          const Text(
            'Car Information',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Enter your car details for the best service',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 20),
            Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildCarMakeSelector(),
                  const SizedBox(height: 16),
                  _buildCarModelSelector(),
                  const SizedBox(height: 16),
                  _buildInputField(
                    label: 'Manufacturing Year',
                    icon: Icons.calendar_today,
                    keyboardType: TextInputType.number,
                    onChanged: (value) => _carYear = value,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter the car manufacturing year';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmationPage() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Booking Confirmation',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Review your booking details before confirming',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 20),
            Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildBookingSummary(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          if (_currentStep > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: _previousStep,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(color: AppColors.accent),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Previous',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.accent,
                  ),
                ),
              ),
            ),
          if (_currentStep > 0) const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton(
              onPressed: _isSubmitting ? null : _nextStep,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _isSubmitting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.black),
                      ),
                    )
                  : Text(
                      _currentStep == _bookingSteps.length - 1 ? 'Confirm Booking' : 'Next',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateSelector() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.surfaceElevated,
            AppColors.surface,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.accent.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.accent, AppColors.accent.withOpacity(0.8)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accent.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.calendar_month,
                  color: AppColors.black,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Choose Your Preferred Date',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Select the day that fits your schedule',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          InkWell(
            onTap: _selectDate,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _selectedDate != null 
                      ? AppColors.accent 
                      : AppColors.grey600,
                  width: _selectedDate != null ? 2 : 1,
                ),
                boxShadow: _selectedDate != null ? [
                  BoxShadow(
                    color: AppColors.accent.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ] : null,
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _selectedDate != null 
                          ? AppColors.accent 
                          : AppColors.grey600,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.event_available,
                      color: _selectedDate != null 
                          ? AppColors.black 
                          : AppColors.grey300,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _selectedDate != null
                              ? '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'
                              : 'Tap to select date',
                          style: TextStyle(
                            color: _selectedDate != null
                                ? AppColors.textPrimary
                                : AppColors.textTertiary,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (_selectedDate != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            _getDayName(_selectedDate!),
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: _selectedDate != null 
                        ? AppColors.accent 
                        : AppColors.grey500,
                    size: 16,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeSelector() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.grey600),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.accent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.access_time,
                  color: AppColors.accent,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              const Text(
                'Choose Time',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
      value: _selectedTime.isEmpty ? null : _selectedTime,
            style: const TextStyle(color: AppColors.textPrimary),
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.grey600),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.grey600),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.accent),
              ),
              prefixIcon: const Icon(Icons.schedule, color: AppColors.accent),
            ),
            dropdownColor: AppColors.surfaceElevated,
      items: _timeSlots.map((time) {
        return DropdownMenuItem(
          value: time,
                child: Text(
                  time,
                  style: const TextStyle(color: AppColors.textPrimary),
                ),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          _selectedTime = value ?? '';
        });
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
                return 'Please select a time';
        }
        return null;
      },
          ),
        ],
      ),
    );
  }

  Widget _buildAvailableSlots() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.grey600),
      ),
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.check_circle,
                  color: AppColors.success,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              const Text(
                'Available Times',
                style: TextStyle(
                  fontSize: 16,
            fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
          ),
              ),
            ],
        ),
        const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _timeSlots.map((time) {
              final isSelected = _selectedTime == time;
              final isAvailable = true; // Can add logic to check availability
              
              return GestureDetector(
                onTap: isAvailable ? () {
                  setState(() {
                    _selectedTime = time;
                  });
                } : null,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.accent
                        : isAvailable
                            ? AppColors.surface
                            : AppColors.grey600,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.accent
                          : isAvailable
                              ? AppColors.grey600
                              : AppColors.grey600,
                    ),
                  ),
                  child: Text(
                    time,
                    style: TextStyle(
                      color: isSelected
                          ? AppColors.black
                          : isAvailable
                              ? AppColors.textPrimary
                              : AppColors.textTertiary,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      fontSize: 12,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    int maxLines = 1,
    required Function(String) onChanged,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      style: const TextStyle(color: AppColors.textPrimary),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: AppColors.textSecondary),
        prefixIcon: Icon(icon, color: AppColors.accent),
        filled: true,
        fillColor: AppColors.surfaceElevated,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.grey600),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.grey600),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.accent),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        errorStyle: const TextStyle(color: AppColors.error),
      ),
      keyboardType: keyboardType,
      maxLines: maxLines,
      onChanged: onChanged,
      validator: validator,
    );
  }

  Widget _buildCarMakeSelector() {
    return DropdownButtonFormField<String>(
          value: _selectedCarMake.isEmpty ? null : _selectedCarMake,
      style: const TextStyle(color: AppColors.textPrimary),
      decoration: InputDecoration(
        labelText: 'Car Make',
        labelStyle: const TextStyle(color: AppColors.textSecondary),
        prefixIcon: const Icon(Icons.directions_car, color: AppColors.accent),
        filled: true,
        fillColor: AppColors.surfaceElevated,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.grey600),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.grey600),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.accent),
        ),
        errorStyle: const TextStyle(color: AppColors.error),
      ),
      dropdownColor: AppColors.surfaceElevated,
          items: _carMakes.map((make) {
            return DropdownMenuItem(
              value: make,
          child: Text(
            make,
            style: const TextStyle(color: AppColors.textPrimary),
          ),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              _selectedCarMake = value ?? '';
            });
            _loadCarModels(_selectedCarMake);
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
          return 'Please select car make';
            }
            return null;
          },
    );
  }

  Widget _buildCarModelSelector() {
    return DropdownButtonFormField<String>(
          value: _carModel.isEmpty ? null : _carModel,
      style: const TextStyle(color: AppColors.textPrimary),
          decoration: InputDecoration(
        labelText: 'Car Model',
        labelStyle: const TextStyle(color: AppColors.textSecondary),
        prefixIcon: const Icon(Icons.directions_car, color: AppColors.accent),
            suffixIcon: _isLoadingModels
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: Padding(
                      padding: EdgeInsets.all(12),
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.accent),
                  ),
                    ),
                  )
                : null,
        filled: true,
        fillColor: AppColors.surfaceElevated,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.grey600),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.grey600),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.accent),
        ),
        errorStyle: const TextStyle(color: AppColors.error),
      ),
      dropdownColor: AppColors.surfaceElevated,
          items: _carModels.map((model) {
            return DropdownMenuItem(
              value: model,
          child: Text(
            model,
            style: const TextStyle(color: AppColors.textPrimary),
          ),
            );
          }).toList(),
          onChanged: _isLoadingModels ? null : (value) {
            setState(() {
              _carModel = value ?? '';
            });
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
          return 'Please select car model';
            }
            return null;
          },
    );
  }

  Widget _buildBookingSummary() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.grey600),
      ),
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.accent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.summarize,
                  color: AppColors.accent,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              const Text(
                'Booking Summary',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildSummaryItem('Service', _selectedService?.name ?? 'Not selected', Icons.build),
          _buildSummaryItem('Branch', _selectedBranch?.name ?? 'Not selected', Icons.location_on),
          _buildSummaryItem('Date', _selectedDate != null ? '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}' : 'Not selected', Icons.calendar_today),
          _buildSummaryItem('Time', _selectedTime.isEmpty ? 'Not selected' : _selectedTime, Icons.access_time),
          _buildSummaryItem('Name', _customerName.isEmpty ? 'Not provided' : _customerName, Icons.person),
          _buildSummaryItem('Phone', _customerPhone.isEmpty ? 'Not provided' : _customerPhone, Icons.phone),
          _buildSummaryItem('Car', '${_selectedCarMake} ${_carModel} ${_carYear}', Icons.directions_car),
          if (_notes.isNotEmpty)
            _buildSummaryItem('Notes', _notes, Icons.note),
          const Divider(color: AppColors.grey600),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total',
          style: TextStyle(
                  fontSize: 18,
            fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                '\$${_selectedService?.price.toStringAsFixed(0) ?? '0'}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
          children: [
          Icon(icon, size: 16, color: AppColors.accent),
          const SizedBox(width: 8),
            Text(
            '$label: ',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
            Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textPrimary,
              ),
              ),
            ),
          ],
      ),
    );
  }

  void _nextStep() {
    if (_currentStep < _bookingSteps.length - 1) {
      if (_validateCurrentStep()) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    } else {
      _submitBooking();
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  bool _validateCurrentStep() {
    switch (_currentStep) {
      case 0:
        if (_selectedService == null) {
          _showErrorSnackBar('Please select a service');
          return false;
        }
        return true;
      case 1:
        if (_selectedBranch == null) {
          _showErrorSnackBar('Please select a branch');
          return false;
        }
        return true;
      case 2:
        if (_selectedDate == null) {
          _showErrorSnackBar('Please select a date');
          return false;
        }
        if (_selectedTime.isEmpty) {
          _showErrorSnackBar('Please select a time');
          return false;
        }
        return true;
      case 3:
        if (_formKey.currentState!.validate()) {
          return true;
        }
        return false;
      case 4:
        if (_selectedCarMake.isEmpty) {
          _showErrorSnackBar('Please select car make');
          return false;
        }
        if (_carModel.isEmpty) {
          _showErrorSnackBar('Please select car model');
          return false;
        }
        if (_carYear.isEmpty) {
          _showErrorSnackBar('Please enter car manufacturing year');
          return false;
        }
        return true;
      default:
        return true;
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildServiceSelection() {
    return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
          AppStrings.selectService,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
        if (_selectedService != null)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary),
            ),
            child: Row(
              children: [
                Icon(Icons.build, color: AppColors.primary),
                const SizedBox(width: 12),
            Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _selectedService!.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        _selectedService!.description,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        '\$${_selectedService!.price.toStringAsFixed(0)}',
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    // Can add logic to go back to service selection page
                  },
                ),
              ],
            ),
          )
        else
          ElevatedButton.icon(
            onPressed: () {
              // Can add logic to go back to service selection page
            },
            icon: const Icon(Icons.add),
            label: const Text('Select Service'),
          ),
      ],
    );
  }


  String _getDayName(DateTime date) {
    const days = ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'];
    return days[date.weekday % 7];
  }

  Future<void> _selectDate() async {
    final DateTime today = DateTime.now();
    final DateTime firstDate = DateTime(today.year, today.month, today.day);
    final DateTime lastDate = DateTime(today.year + 1, today.month, today.day);
    
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? firstDate,
      firstDate: firstDate,
      lastDate: lastDate,
      locale: const Locale('en', 'US'),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.accent,
              onPrimary: AppColors.black,
              surface: AppColors.surfaceElevated,
              onSurface: AppColors.textPrimary,
              secondary: AppColors.accent,
              onSecondary: AppColors.black,
            ),
            textTheme: Theme.of(context).textTheme.copyWith(
              bodyLarge: const TextStyle(color: AppColors.textPrimary),
              bodyMedium: const TextStyle(color: AppColors.textSecondary),
              titleMedium: const TextStyle(color: AppColors.textPrimary),
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: AppColors.accent,
              foregroundColor: AppColors.black,
            ),
            cardTheme: const CardThemeData(
              color: AppColors.surfaceElevated,
            ),
            dialogBackgroundColor: AppColors.surfaceElevated,
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _submitBooking() async {
    setState(() {
      _isSubmitting = true;
    });

    // Simulate submission process
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isSubmitting = false;
    });

    // Show success message
    _showSuccessDialog();
  }

  void _showSuccessDialog() {
      showDialog(
        context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.primary, AppColors.accent],
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  color: AppColors.success,
                  size: 40,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Booking Confirmed!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              const Text(
                'Your appointment has been booked successfully\nYou will receive a confirmation message soon',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.white,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Booking ID:',
                          style: TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '#${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
                          style: const TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Date:',
                          style: TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          _selectedDate != null
                              ? DateFormat('MMM dd, yyyy', 'en').format(_selectedDate!)
                              : '',
                          style: const TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Time:',
                          style: TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          _selectedTime,
                          style: const TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
                Navigator.pop(context); // Go back to previous screen
              },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.white,
                    foregroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Great!',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
