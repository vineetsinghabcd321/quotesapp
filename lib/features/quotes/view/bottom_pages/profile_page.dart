import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import 'package:quotesapp/providers/theme_provider.dart';
import 'package:quotesapp/custom_widget/custom_back_button.dart';
import 'package:quotesapp/routes/app_routes.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  static const TextStyle statsLabelStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w800,
  );

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final ImagePicker _imagePicker = ImagePicker();
  String? _profileImagePath;
  String? _backgroundImagePath;

  static const String _profileImageKey = 'profile_image_bytes';
  static const String _backgroundImageKey = 'background_image_bytes';

  @override
  void initState() {
    super.initState();
    _loadSavedImages();
  }

  Future<void> _handleLogout() async {
    try {
      await FirebaseAuth.instance.signOut();
    } catch (_) {
      // ignore errors on sign out
    }

    if (!mounted) return;
    Get.offAllNamed(AppRoutes.signin);
  }

  Future<void> _loadSavedImages() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    final String? profileImage = preferences.getString(_profileImageKey);
    final String? backgroundImage = preferences.getString(_backgroundImageKey);
    final bool profileExists =
        profileImage != null && File(profileImage).existsSync();
    final bool backgroundExists =
        backgroundImage != null && File(backgroundImage).existsSync();

    if (!mounted) {
      return;
    }

    setState(() {
      _profileImagePath = profileExists ? profileImage : null;
      _backgroundImagePath = backgroundExists ? backgroundImage : null;
    });
  }

  Future<String> _saveImageFile(String prefix, XFile imageFile) async {
    final Directory directory = await getApplicationDocumentsDirectory();
    final String fileName =
        '${prefix}_${DateTime.now().millisecondsSinceEpoch}.png';
    final String filePath = '${directory.path}/$fileName';

    await imageFile.saveTo(filePath);
    return filePath;
  }

  Future<void> _saveImagePath(String key, String filePath) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setString(key, filePath);
  }

  Future<XFile?> _pickImageFile() async {
    return _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 90,
    );
  }

  Future<void> _setProfilePhoto() async {
    final XFile? imageFile = await _pickImageFile();

    if (imageFile == null || !mounted) {
      return;
    }

    final String filePath = await _saveImageFile('profile', imageFile);

    setState(() {
      _profileImagePath = filePath;
    });

    await _saveImagePath(_profileImageKey, filePath);
  }

  Future<void> _setBackgroundPhoto() async {
    final XFile? imageFile = await _pickImageFile();

    if (imageFile == null || !mounted) {
      return;
    }

    final String filePath = await _saveImageFile('background', imageFile);

    setState(() {
      _backgroundImagePath = filePath;
    });

    await _saveImagePath(_backgroundImageKey, filePath);
  }

  void _showPhotoOptions() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext sheetContext) {
        final bool isDark =
            Theme.of(sheetContext).brightness == Brightness.dark;

        return Container(
          margin: EdgeInsets.all(16.w),
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1A1A31) : Colors.white,
            borderRadius: BorderRadius.circular(24.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(999.r),
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Choose Photo Option',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 16.h),
              _buildQuickActionCard(
                context: sheetContext,
                icon: Icons.person_outline,
                title: 'Change Profile Photo',
                onTap: () {
                  Navigator.pop(sheetContext);
                  _setProfilePhoto();
                },
                tint: const Color(0xFF8A5CFF),
              ),
              SizedBox(height: 10.h),
              _buildQuickActionCard(
                context: sheetContext,
                icon: Icons.photo_outlined,
                title: 'Change Background Photo',
                onTap: () {
                  Navigator.pop(sheetContext);
                  _setBackgroundPhoto();
                },
                tint: const Color(0xFF33A1FD),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showThemeDialog() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final themeProvider = Provider.of<ThemeProvider>(dialogContext);
        return AlertDialog(
          title: const Text('Choose Theme'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<bool>(
                value: false,
                groupValue: themeProvider.isDark,
                onChanged: (v) async {
                  await themeProvider.setDark(false);
                  Navigator.pop(dialogContext);
                },
                title: const Text('Light Mode'),
              ),
              RadioListTile<bool>(
                value: true,
                groupValue: themeProvider.isDark,
                onChanged: (v) async {
                  await themeProvider.setDark(true);
                  Navigator.pop(dialogContext);
                },
                title: const Text('Dark Mode'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildQuickActionCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    required Color tint,
  }) {
    final Color cardColor = Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF1A1A31)
        : Colors.white;

    return Material(
      color: cardColor,
      elevation: 0,
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(16.r),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.transparent),
          ),
          child: Row(
            children: [
              Container(
                width: 42.w,
                height: 42.h,
                decoration: BoxDecoration(
                  color: tint.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(icon, color: tint, size: 22.sp),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: Colors.grey.shade400,
                size: 22.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard({
    required BuildContext context,
    required List<Widget> children,
  }) {
    final Color cardColor = Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF1A1A31)
        : Colors.white;

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 18.r,
            offset: Offset(0, 8.h),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18.r),
        child: Column(children: children),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 12.sp,
        color: Colors.grey.shade600,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color accent = const Color(0xFF8A5CFF);
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 0,
        title: Text(
          'Profile',
          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w700),
        ),
        leading: const CustomBackButton(iconColor: Colors.white),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 14.w),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.settings_outlined),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
        children: [
          Container(
            height: 200.h,
            margin: EdgeInsets.only(bottom: 18.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 24.r,
                  offset: Offset(0, 12.h),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22.r),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: _backgroundImagePath != null
                            ? FileImage(File(_backgroundImagePath!))
                            : const AssetImage('images/background_image.png')
                                  as ImageProvider,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.18),
                          Colors.black.withOpacity(0.42),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 14.h,
                    left: 14.w,
                    child: Text(
                      'Profile',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.95),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Transform.translate(
                      offset: const Offset(0, 0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            alignment: Alignment.bottomRight,
                            children: [
                              Container(
                                padding: EdgeInsets.all(4.w),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isDark
                                      ? const Color(0xFF141427)
                                      : Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.16),
                                      blurRadius: 18.r,
                                      offset: Offset(0, 8.h),
                                    ),
                                  ],
                                ),
                                child: CircleAvatar(
                                  radius: 46.r,
                                  backgroundColor: Colors.white,
                                  backgroundImage: _profileImagePath != null
                                      ? FileImage(File(_profileImagePath!))
                                      : const AssetImage('images/boy.png')
                                            as ImageProvider,
                                ),
                              ),
                              Positioned(
                                right: 2.w,
                                bottom: 2.h,
                                child: GestureDetector(
                                  onTap: _showPhotoOptions,
                                  child: Container(
                                    width: 30.w,
                                    height: 30.h,
                                    decoration: BoxDecoration(
                                      color: accent,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2.w,
                                      ),
                                    ),
                                    child: Icon(
                                      Icons.camera_alt_outlined,
                                      color: Colors.white,
                                      size: 16.sp,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Text(
                    'John Doe',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              SizedBox(width: 8.w),
              Icon(Icons.verified, color: accent, size: 18.sp),
            ],
          ),

          SizedBox(height: 18.h),
          Container(
            padding: EdgeInsets.symmetric(vertical: 17.h),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A1A31) : Colors.white,
              borderRadius: BorderRadius.circular(18.r),
              border: Border.all(color: Colors.grey.shade200),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 18.r,
                  offset: Offset(0, 8.h),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                _StatsPair(value: '120', label: 'Saved'),
                _StatsDivider(),
                _StatsPair(value: '120', label: 'Liked'),
                _StatsDivider(),
                _StatsPair(value: '120', label: 'Shared'),
              ],
            ),
          ),
          SizedBox(height: 14.h),
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: accent.withOpacity(0.12),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: accent.withOpacity(0.08)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.format_quote_rounded, color: accent, size: 26.sp),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    'Collecting moments,\nsharing inspiration.',
                    style: TextStyle(
                      fontSize: 14.sp,
                      height: 1.35,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 18.h),
          _buildSectionTitle('More'),
          SizedBox(height: 10.h),
          _buildActionCard(
            context: context,
            children: [
              _buildQuickActionCard(
                context: context,
                icon: Icons.dark_mode_outlined,
                title: 'Theme',
                onTap: _showThemeDialog,
                tint: const Color(0xFF8A5CFF),
              ),
              const Divider(height: 1),
              _buildQuickActionCard(
                context: context,
                icon: Icons.language,
                title: 'Language',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Language tapped')),
                  );
                },
                tint: const Color(0xFF33A1FD),
              ),
              const Divider(height: 1),

              _buildQuickActionCard(
                context: context,
                icon: Icons.notification_add_outlined,
                title: 'Notifications',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Notifications tapped')),
                  );
                },
                tint: const Color(0xFe33A1FD),
              ),
              const Divider(height: 1),

              _buildQuickActionCard(
                context: context,
                icon: Icons.info_outline,
                title: 'About App',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('About App tapped')),
                  );
                },
                tint: const Color(0xFF6C6F7A),
              ),
              const Divider(height: 1),

              _buildQuickActionCard(
                context: context,
                icon: Icons.share_outlined,
                title: 'Share App',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Share App tapped')),
                  );
                },
                tint: const Color(0xFF0DB8A3),
              ),
              const Divider(height: 1),
              _buildQuickActionCard(
                context: context,
                icon: Icons.logout,
                title: 'Log Out',
                onTap: () async {
                  await _handleLogout();
                },
                tint: const Color(0xFFEE5B63),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatsPair extends StatelessWidget {
  const _StatsPair({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w800),
        ),
        SizedBox(height: 2.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 11.sp,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _StatsDivider extends StatelessWidget {
  const _StatsDivider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1.w, height: 30.h, color: Colors.grey.shade300);
  }
}
