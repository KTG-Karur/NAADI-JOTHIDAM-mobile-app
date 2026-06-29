// view/contact.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nadi_astrologer/controller/language_controller.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:get/get.dart';

class Contact extends StatefulWidget {
  const Contact({super.key});

  @override
  State<Contact> createState() => _ContactState();
}

class _ContactState extends State<Contact> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();

  // Animation controllers
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;
  late Animation<double> _scaleAnimation;

  // Get the language controller
  final LanguageController languageController = Get.find<LanguageController>();

  // Get current language
  bool get _isEnglish => languageController.isEnglishValue;

  // Translations
  String _getAppBarTitle() => _isEnglish ? "Contact Us" : "தொடர்பு கொள்ளுங்கள்";
  String _getHeaderTitle() =>
      _isEnglish ? "Contact Details" : "தொடர்பு விவரங்கள்";
  String _getHeaderSubtitle() => _isEnglish
      ? "Get in touch with us for Nadi Astrology consultation"
      : "நாடி ஜோதிட ஆலோசனைக்கு எங்களை தொடர்பு கொள்ளுங்கள்";

  String _getLocationTitle() =>
      _isEnglish ? "Find Location" : "இருப்பிடத்தை கண்டறியுங்கள்";
  String _getLocationContent() => _isEnglish
      ? "Gandhigrammam, KVB Bank Upstairs,\nKarur - 639004."
      : "காந்திகிராமம், கே.வி.பி வங்கி மேல் மாடி,\nகரூர் - 639004.";
  String _getOpenMapsText() =>
      _isEnglish ? "Open in Maps" : "வரைபடத்தில் திறக்க";

  String _getPhoneTitle() =>
      _isEnglish ? "Call Us 24/7" : "எங்களை 24/7 அழைக்கவும்";
  String _getCallNowText() => _isEnglish ? "Call Now" : "இப்போது அழைக்கவும்";

  String _getEmailTitle() => _isEnglish ? "Mail Us" : "மின்னஞ்சல் அனுப்பு";
  String _getSendEmailText() =>
      _isEnglish ? "Send Email" : "மின்னஞ்சல் அனுப்பு";

  String _getFormTitle() =>
      _isEnglish ? "Ask A Question" : "ஒரு கேள்வியைக் கேளுங்கள்";

  // Form field labels
  String _getNameLabel() => _isEnglish ? "Name" : "பெயர்";
  String _getNameHint() =>
      _isEnglish ? "Enter your full name" : "உங்கள் முழு பெயரை உள்ளிடுக";
  String _getNameError() => _isEnglish
      ? "Please enter your name"
      : "தயவுசெய்து உங்கள் பெயரை உள்ளிடுக";

  String _getPhoneLabel() => _isEnglish ? "Phone" : "தொலைபேசி";
  String _getPhoneHint() =>
      _isEnglish ? "Enter your phone number" : "உங்கள் தொலைபேசி எண்ணை உள்ளிடுக";
  String _getPhoneError() => _isEnglish
      ? "Please enter your phone number"
      : "தயவுசெய்து உங்கள் தொலைபேசி எண்ணை உள்ளிடுக";
  String _getPhoneValidError() => _isEnglish
      ? "Please enter a valid phone number"
      : "தயவுசெய்து சரியான தொலைபேசி எண்ணை உள்ளிடுக";

  String _getEmailLabel() => _isEnglish ? "Email" : "மின்னஞ்சல்";
  String _getEmailHint() => _isEnglish
      ? "Enter your email address"
      : "உங்கள் மின்னஞ்சல் முகவரியை உள்ளிடுக";
  String _getEmailError() => _isEnglish
      ? "Please enter your email"
      : "தயவுசெய்து உங்கள் மின்னஞ்சலை உள்ளிடுக";
  String _getEmailValidError() => _isEnglish
      ? "Please enter a valid email"
      : "தயவுசெய்து சரியான மின்னஞ்சலை உள்ளிடுக";

  String _getSubjectLabel() => _isEnglish ? "Subject" : "பொருள்";
  String _getSubjectHint() => _isEnglish ? "Enter subject" : "பொருளை உள்ளிடுக";
  String _getSubjectError() =>
      _isEnglish ? "Please enter subject" : "தயவுசெய்து பொருளை உள்ளிடுக";

  String _getMessageLabel() => _isEnglish ? "Message" : "செய்தி";
  String _getMessageHint() => _isEnglish
      ? "Enter your message here..."
      : "உங்கள் செய்தியை இங்கே உள்ளிடுக...";
  String _getMessageError() => _isEnglish
      ? "Please enter your message"
      : "தயவுசெய்து உங்கள் செய்தியை உள்ளிடுக";

  String _getSendMessageText() =>
      _isEnglish ? "Send Message" : "செய்தியை அனுப்பு";

  String _getWorkingHoursTitle() => _isEnglish ? "Working Hours" : "வேலை நேரம்";
  String _getWorkingHoursContent() => _isEnglish
      ? "Monday - Saturday: 9:00 AM - 7:00 PM\nSunday: Closed"
      : "திங்கள் - சனி: காலை 9:00 - மாலை 7:00\nஞாயிறு: மூடப்பட்டது";

  // Snackbar messages
  String _getCallError(String number) =>
      _isEnglish ? 'Could not launch $number' : '$number ஐ திறக்க முடியவில்லை';
  String _getEmailLaunchError() =>
      _isEnglish ? 'Could not launch email' : 'மின்னஞ்சலை திறக்க முடியவில்லை';
  String _getMapError() =>
      _isEnglish ? 'Could not open map' : 'வரைபடத்தை திறக்க முடியவில்லை';
  String _getSendingMessage() => _isEnglish
      ? 'Sending your message...'
      : 'உங்கள் செய்தியை அனுப்புகிறது...';
  String _getMessageSent() => _isEnglish
      ? 'Message sent successfully!'
      : 'செய்தி வெற்றிகரமாக அனுப்பப்பட்டது!';

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _slideAnimation = Tween<double>(begin: 0.05, end: 0.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutQuad),
    );
    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_getCallError(phoneNumber))));
    }
  }

  Future<void> _sendEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'karurnadijothidam@gmail.com',
      query:
          'subject=${Uri.encodeComponent(_subjectController.text)}&body=${Uri.encodeComponent('Name: ${_nameController.text}\nPhone: ${_phoneController.text}\nEmail: ${_emailController.text}\n\nMessage: ${_messageController.text}')}',
    );
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_getEmailLaunchError())));
    }
  }

  Future<void> _openMap() async {
    final Uri mapUri = Uri.parse(
      'https://maps.google.com/?q=Gandhigrammam,+KVB+Bank+Upstairs,+Karur,+Tamil+Nadu+639004',
    );
    if (await canLaunchUrl(mapUri)) {
      await launchUrl(mapUri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_getMapError())));
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _sendEmail();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_getSendingMessage()),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );

      // Clear form after submission
      _nameController.clear();
      _phoneController.clear();
      _emailController.clear();
      _subjectController.clear();
      _messageController.clear();

      // Show success message
      Future.delayed(const Duration(seconds: 2), () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_getMessageSent()),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Obx(
          () => Text(
            _getAppBarTitle(),
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: 18.sp,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        backgroundColor: Colors.red,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Get.back();
          },
        ),
        actions: [
          Obx(
            () => Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => languageController.toggleLanguage(),
                borderRadius: BorderRadius.circular(30.r),
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 8.w),
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.language, color: Colors.white, size: 18.sp),
                      SizedBox(width: 4.w),
                      Text(
                        languageController.isEnglishValue ? "தமிழ்" : "EN",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Opacity(
              opacity: _fadeAnimation.value,
              child: Transform.translate(
                offset: Offset(0, _slideAnimation.value * 100),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Contact Header with Animation
                      TweenAnimationBuilder(
                        duration: const Duration(milliseconds: 600),
                        tween: Tween<double>(begin: 0.8, end: 1.0),
                        builder: (context, value, child) {
                          return Transform.scale(scale: value, child: child);
                        },
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(16.w),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.red.shade700,
                                Colors.red.shade900,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(16.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Obx(
                            () => Column(
                              children: [
                                TweenAnimationBuilder(
                                  duration: const Duration(milliseconds: 800),
                                  tween: Tween<double>(begin: 0.5, end: 1.0),
                                  builder: (context, value, child) {
                                    return Transform.scale(
                                      scale: value,
                                      child: child,
                                    );
                                  },
                                  child: Icon(
                                    Icons.contact_phone,
                                    size: 40.sp,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: 8.h),
                                Text(
                                  _getHeaderTitle(),
                                  style: GoogleFonts.poppins(
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    letterSpacing: 1.2,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 2,
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  _getHeaderSubtitle(),
                                  style: GoogleFonts.poppins(
                                    fontSize: 11.sp,
                                    color: Colors.white70,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 3,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 16.h),

                      /// Location Card with Animation
                      TweenAnimationBuilder(
                        duration: const Duration(milliseconds: 600),
                        tween: Tween<double>(begin: 0.9, end: 1.0),
                        builder: (context, value, child) {
                          return Transform.scale(scale: value, child: child);
                        },
                        child: Obx(
                          () => _buildContactCard(
                            icon: Icons.location_on,
                            title: _getLocationTitle(),
                            content: _getLocationContent(),
                            color: Colors.red,
                            onTap: _openMap,
                            buttonText: _getOpenMapsText(),
                          ),
                        ),
                      ),

                      SizedBox(height: 12.h),

                      /// Phone Card with Animation
                      TweenAnimationBuilder(
                        duration: const Duration(milliseconds: 700),
                        tween: Tween<double>(begin: 0.9, end: 1.0),
                        builder: (context, value, child) {
                          return Transform.scale(scale: value, child: child);
                        },
                        child: Obx(
                          () => _buildContactCard(
                            icon: Icons.phone,
                            title: _getPhoneTitle(),
                            content: "+91 6384 6384 37\n+91 6384 6384 87",
                            color: Colors.green,
                            onTap: () => _makePhoneCall("+916384638437"),
                            buttonText: _getCallNowText(),
                          ),
                        ),
                      ),

                      SizedBox(height: 12.h),

                      /// Email Card with Animation
                      TweenAnimationBuilder(
                        duration: const Duration(milliseconds: 800),
                        tween: Tween<double>(begin: 0.9, end: 1.0),
                        builder: (context, value, child) {
                          return Transform.scale(scale: value, child: child);
                        },
                        child: Obx(
                          () => _buildContactCard(
                            icon: Icons.email,
                            title: _getEmailTitle(),
                            content: "karurnadijothidam@gmail.com",
                            color: Colors.blue,
                            onTap: () {
                              final Uri emailUri = Uri(
                                scheme: 'mailto',
                                path: 'karurnadijothidam@gmail.com',
                              );
                              canLaunchUrl(emailUri).then((value) {
                                if (value) launchUrl(emailUri);
                              });
                            },
                            buttonText: _getSendEmailText(),
                          ),
                        ),
                      ),

                      SizedBox(height: 20.h),

                      /// Ask A Question Form
                      TweenAnimationBuilder(
                        duration: const Duration(milliseconds: 900),
                        tween: Tween<double>(begin: 0.95, end: 1.0),
                        builder: (context, value, child) {
                          return Transform.scale(scale: value, child: child);
                        },
                        child: Container(
                          padding: EdgeInsets.all(16.w),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Obx(
                            () => Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.question_answer,
                                      color: Colors.red,
                                      size: 24.sp,
                                    ),
                                    SizedBox(width: 8.w),
                                    Expanded(
                                      child: Text(
                                        _getFormTitle(),
                                        style: GoogleFonts.poppins(
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.red.shade700,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 2,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 16.h),

                                Form(
                                  key: _formKey,
                                  child: Column(
                                    children: [
                                      /// Name Field
                                      TweenAnimationBuilder(
                                        duration: Duration(milliseconds: 400),
                                        tween: Tween<double>(
                                          begin: 0.95,
                                          end: 1.0,
                                        ),
                                        builder: (context, value, child) {
                                          return Transform.scale(
                                            scale: value,
                                            child: child,
                                          );
                                        },
                                        child: TextFormField(
                                          controller: _nameController,
                                          decoration: InputDecoration(
                                            labelText: _getNameLabel(),
                                            hintText: _getNameHint(),
                                            prefixIcon: Icon(
                                              Icons.person,
                                              color: Colors.red,
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                              borderSide: BorderSide(
                                                color: Colors.red,
                                                width: 2,
                                              ),
                                            ),
                                          ),
                                          validator: (value) {
                                            if (value == null ||
                                                value.isEmpty) {
                                              return _getNameError();
                                            }
                                            return null;
                                          },
                                        ),
                                      ),
                                      SizedBox(height: 12.h),

                                      /// Phone Field
                                      TweenAnimationBuilder(
                                        duration: Duration(milliseconds: 500),
                                        tween: Tween<double>(
                                          begin: 0.95,
                                          end: 1.0,
                                        ),
                                        builder: (context, value, child) {
                                          return Transform.scale(
                                            scale: value,
                                            child: child,
                                          );
                                        },
                                        child: TextFormField(
                                          controller: _phoneController,
                                          keyboardType: TextInputType.phone,
                                          decoration: InputDecoration(
                                            labelText: _getPhoneLabel(),
                                            hintText: _getPhoneHint(),
                                            prefixIcon: Icon(
                                              Icons.phone,
                                              color: Colors.red,
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                              borderSide: BorderSide(
                                                color: Colors.red,
                                                width: 2,
                                              ),
                                            ),
                                          ),
                                          validator: (value) {
                                            if (value == null ||
                                                value.isEmpty) {
                                              return _getPhoneError();
                                            }
                                            if (value.length < 10) {
                                              return _getPhoneValidError();
                                            }
                                            return null;
                                          },
                                        ),
                                      ),
                                      SizedBox(height: 12.h),

                                      /// Email Field
                                      TweenAnimationBuilder(
                                        duration: Duration(milliseconds: 600),
                                        tween: Tween<double>(
                                          begin: 0.95,
                                          end: 1.0,
                                        ),
                                        builder: (context, value, child) {
                                          return Transform.scale(
                                            scale: value,
                                            child: child,
                                          );
                                        },
                                        child: TextFormField(
                                          controller: _emailController,
                                          keyboardType:
                                              TextInputType.emailAddress,
                                          decoration: InputDecoration(
                                            labelText: _getEmailLabel(),
                                            hintText: _getEmailHint(),
                                            prefixIcon: Icon(
                                              Icons.email,
                                              color: Colors.red,
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                              borderSide: BorderSide(
                                                color: Colors.red,
                                                width: 2,
                                              ),
                                            ),
                                          ),
                                          validator: (value) {
                                            if (value == null ||
                                                value.isEmpty) {
                                              return _getEmailError();
                                            }
                                            if (!value.contains('@') ||
                                                !value.contains('.')) {
                                              return _getEmailValidError();
                                            }
                                            return null;
                                          },
                                        ),
                                      ),
                                      SizedBox(height: 12.h),

                                      /// Subject Field
                                      TweenAnimationBuilder(
                                        duration: Duration(milliseconds: 700),
                                        tween: Tween<double>(
                                          begin: 0.95,
                                          end: 1.0,
                                        ),
                                        builder: (context, value, child) {
                                          return Transform.scale(
                                            scale: value,
                                            child: child,
                                          );
                                        },
                                        child: TextFormField(
                                          controller: _subjectController,
                                          decoration: InputDecoration(
                                            labelText: _getSubjectLabel(),
                                            hintText: _getSubjectHint(),
                                            prefixIcon: Icon(
                                              Icons.subject,
                                              color: Colors.red,
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                              borderSide: BorderSide(
                                                color: Colors.red,
                                                width: 2,
                                              ),
                                            ),
                                          ),
                                          validator: (value) {
                                            if (value == null ||
                                                value.isEmpty) {
                                              return _getSubjectError();
                                            }
                                            return null;
                                          },
                                        ),
                                      ),
                                      SizedBox(height: 12.h),

                                      /// Message Field
                                      TweenAnimationBuilder(
                                        duration: Duration(milliseconds: 800),
                                        tween: Tween<double>(
                                          begin: 0.95,
                                          end: 1.0,
                                        ),
                                        builder: (context, value, child) {
                                          return Transform.scale(
                                            scale: value,
                                            child: child,
                                          );
                                        },
                                        child: TextFormField(
                                          controller: _messageController,
                                          maxLines: 4,
                                          decoration: InputDecoration(
                                            labelText: _getMessageLabel(),
                                            hintText: _getMessageHint(),
                                            prefixIcon: Icon(
                                              Icons.message,
                                              color: Colors.red,
                                            ),
                                            alignLabelWithHint: true,
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                              borderSide: BorderSide(
                                                color: Colors.red,
                                                width: 2,
                                              ),
                                            ),
                                          ),
                                          validator: (value) {
                                            if (value == null ||
                                                value.isEmpty) {
                                              return _getMessageError();
                                            }
                                            return null;
                                          },
                                        ),
                                      ),
                                      SizedBox(height: 20.h),

                                      /// Submit Button with Animation
                                      TweenAnimationBuilder(
                                        duration: const Duration(
                                          milliseconds: 900,
                                        ),
                                        tween: Tween<double>(
                                          begin: 0.95,
                                          end: 1.0,
                                        ),
                                        builder: (context, value, child) {
                                          return Transform.scale(
                                            scale: value,
                                            child: child,
                                          );
                                        },
                                        child: SizedBox(
                                          width: double.infinity,
                                          height: 50.h,
                                          child: ElevatedButton(
                                            onPressed: _submitForm,
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.red,
                                              foregroundColor: Colors.white,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(25.r),
                                              ),
                                              elevation: 2,
                                            ),
                                            child: Text(
                                              _getSendMessageText(),
                                              style: GoogleFonts.poppins(
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20.h),

                      /// Working Hours with Animation
                      TweenAnimationBuilder(
                        duration: const Duration(milliseconds: 1000),
                        tween: Tween<double>(begin: 0.95, end: 1.0),
                        builder: (context, value, child) {
                          return Transform.scale(scale: value, child: child);
                        },
                        child: Obx(
                          () => Container(
                            padding: EdgeInsets.all(16.w),
                            decoration: BoxDecoration(
                              color: Colors.red.shade50,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(color: Colors.red.shade200),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.access_time,
                                  color: Colors.red,
                                  size: 24.sp,
                                ),
                                SizedBox(width: 12.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _getWorkingHoursTitle(),
                                        style: GoogleFonts.poppins(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.red.shade700,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      Text(
                                        _getWorkingHoursContent(),
                                        style: GoogleFonts.poppins(
                                          fontSize: 12.sp,
                                          color: Colors.grey.shade700,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContactCard({
    required IconData icon,
    required String title,
    required String content,
    required Color color,
    required VoidCallback onTap,
    required String buttonText,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(icon, color: color, size: 28.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade800,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                ),
                SizedBox(height: 4.h),
                Text(
                  content,
                  style: GoogleFonts.poppins(
                    fontSize: 12.sp,
                    color: Colors.grey.shade600,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 3,
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                buttonText,
                style: GoogleFonts.poppins(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
