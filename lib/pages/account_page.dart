import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'dart:ui';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../models/user_profile.dart';
import '../services/profile_service.dart';
import '../providers/app_provider.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage>
    with SingleTickerProviderStateMixin {
  UserProfile? _userProfile;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _loadProfile();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _animationController.forward();
  }

  void _loadProfile() async {
    final profile = await ProfileService.getProfile();
    if (!mounted) return;
    setState(() => _userProfile = profile);
    // Update the profile in AppProvider if it's different
    final appProvider = Provider.of<AppProvider>(context, listen: false);
    if (appProvider.currentUser?.profileImageUrl != profile.profileImageUrl) {
      appProvider.setCurrentUser(profile);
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
      body: Stack(
        children: [
          // Background (warna TIDAK diubah)
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFE91E63), // Pink
                  Color(0xFF9C27B0), // Purple
                  Color(0xFF3F51B5), // Indigo
                  Color(0xFF2196F3), // Blue
                ],
                stops: [0.0, 0.3, 0.7, 1.0],
              ),
            ),
          ),
          // Floating particles
          _buildFloatingParticles(),
          // Content
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: _buildContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingParticles() {
    return Positioned.fill(
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, _) => CustomPaint(
          painter: AccountParticlesPainter(_animationController.value),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      child: Column(
        children: [
          _buildHeader(),
          const SizedBox(height: 28),
          _buildProfileCard(),
          const SizedBox(height: 20),
          _buildMenuCard(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _GlassIconButton(
          icon: Icons.arrow_back_ios_new_rounded,
          onTap: () => Navigator.pop(context),
        ),
        const Text(
          'My Account',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            letterSpacing: 0.2,
            shadows: [
              Shadow(offset: Offset(0, 1), blurRadius: 3, color: Colors.black26),
            ],
          ),
        ),
        _GlassIconButton(
          icon: Icons.logout_rounded,
          onTap: () => _showLogoutDialog(context),
        ),
      ],
    );
  }

  Widget _buildProfileCard() {
    final name = _userProfile?.name ?? '';
    final email = _userProfile?.email ?? '';

    return _GlassCard(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
      child: Column(
        children: [
          // Avatar + ring
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.45), width: 3),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.18),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.28),
                  Colors.white.withOpacity(0.12),
                ],
              ),
            ),
            child: CircleAvatar(
              radius: 54,
              backgroundImage: _resolveProfileImage(),
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () async {
              if (name.isEmpty) {
                final result = await Navigator.pushNamed(context, '/edit-profile');
                if (result == true) _loadProfile();
              }
            },
            child: Text(
              name.isEmpty ? 'Tap to set your name' : name,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: name.isEmpty ? 18 : 24,
                fontWeight: FontWeight.w800,
                fontStyle: name.isEmpty ? FontStyle.italic : FontStyle.normal,
                color: Colors.white,
                height: 1.2,
                shadows: const [
                  Shadow(offset: Offset(0, 1), blurRadius: 2, color: Colors.black26),
                ],
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            email.isEmpty ? '—' : email,
            style: TextStyle(
              fontSize: 14.5,
              color: Colors.white.withOpacity(0.82),
              fontWeight: FontWeight.w400,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 18),
          // Stats
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.10),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withOpacity(0.12)),
            ),
            child: Row(
              children: [
                Expanded(child: _ProfileStat(title: 'Orders', value: '12', isGlass: true)),
                _DividerV(),
                Expanded(child: _ProfileStat(title: 'Wishlist', value: '24', isGlass: true)),
                _DividerV(),
                Expanded(child: _ProfileStat(title: 'Reviews', value: '8', isGlass: true)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  ImageProvider _resolveProfileImage() {
    final url = _userProfile?.profileImageUrl;
    if (url == null || url.isEmpty) {
      return const NetworkImage(
        'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=400&h=400&fit=crop&crop=face',
      );
    }
    if (url.startsWith('http')) return NetworkImage(url);
    return kIsWeb ? NetworkImage(url) : FileImage(File(url)) as ImageProvider;
  }

  Widget _buildMenuCard() {
    return _GlassCard(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
      child: Column(
        children: [
          _MenuItem(
            icon: Icons.person_outline_rounded,
            title: 'Edit Profile',
            subtitle: 'Update your personal information',
            onTap: () async {
              final result = await Navigator.pushNamed(context, '/edit-profile');
              if (result == true) _loadProfile();
            },
          ),
          _MenuItem(
            icon: Icons.lock_outline_rounded,
            title: 'Change Password',
            subtitle: 'Update your password',
            onTap: () => Navigator.pushNamed(context, '/change-password'),
          ),
          _MenuItem(
            icon: Icons.shopping_bag_outlined,
            title: 'Order History',
            subtitle: 'View your past orders',
            onTap: () {},
          ),
          _MenuItem(
            icon: Icons.favorite_outline_rounded,
            title: 'Wishlist',
            subtitle: 'Your saved items',
            onTap: () {},
          ),
          _MenuItem(
            icon: Icons.notifications_outlined,
            title: 'Notifications',
            subtitle: 'Manage your notifications',
            onTap: () {},
          ),
          _MenuItem(
            icon: Icons.help_outline_rounded,
            title: 'Help & Support',
            subtitle: 'Get help and support',
            onTap: () {},
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
          contentPadding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
          actionsPadding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.logout_rounded, color: Colors.red),
              ),
              const SizedBox(width: 12),
              const Text(
                'Konfirmasi Logout',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ],
          ),
          content: const Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Text(
              'Apakah Anda yakin ingin keluar dari akun?',
              style: TextStyle(fontSize: 15.5, color: Color(0xFF718096)),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text(
                'Batal',
                style: TextStyle(color: Color(0xFF718096), fontWeight: FontWeight.w700),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _performLogout(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('Ya, Logout', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _performLogout(BuildContext context) {
    ProfileService.clearCache();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 12),
            Text('Logout Successful', style: TextStyle(fontWeight: FontWeight.w700)),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(milliseconds: 800),
      ),
    );
    Navigator.pushReplacementNamed(context, '/login');
  }
}

class _DividerV extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 36,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      color: Colors.white.withOpacity(0.20),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String title;
  final String value;
  final bool isGlass;
  const _ProfileStat({required this.title, required this.value, this.isGlass = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: isGlass ? Colors.white : const Color(0xFF4C53A5),
            shadows: isGlass
                ? [Shadow(color: Colors.black.withOpacity(0.25), offset: const Offset(0, 1), blurRadius: 2)]
                : null,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
            color: isGlass ? Colors.white.withOpacity(0.82) : const Color(0xFF718096),
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }
}

class _GlassIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _GlassIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Material(
          color: Colors.white.withOpacity(0.18),
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  const _GlassCard({required this.child, this.padding = const EdgeInsets.all(24)});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.14),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white.withOpacity(0.20), width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.10),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  const _MenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return _MenuTileShell(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color(0xFF6366F1).withOpacity(0.85),
                      const Color(0xFF8B5CF6).withOpacity(0.85),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6366F1).withOpacity(0.28),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(icon, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        )),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.72),
                        fontSize: 13.5,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.arrow_forward_ios_rounded,
                    size: 16, color: Colors.white.withOpacity(0.85)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuTileShell extends StatelessWidget {
  final Widget child;
  const _MenuTileShell({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.10), width: 1),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: child,
      ),
    );
  }
}

// ===== Particles Painter (tetap, hanya dirapikan) =====
class AccountParticlesPainter extends CustomPainter {
  final double animationValue;
  AccountParticlesPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.08)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 15; i++) {
      final x = (size.width * 0.12 * i + animationValue * 30) % size.width;
      final y = (size.height * 0.25 + (animationValue * 60 * i)) % size.height;
      final radius = 1.5 + (i % 3);
      canvas.drawCircle(Offset(x, y), radius, paint);
    }

    paint.color = Colors.white.withOpacity(0.04);
    for (int i = 0; i < 6; i++) {
      final x = (size.width * 0.2 * i + animationValue * 40) % size.width;
      final y = (size.height * 0.5 + (animationValue * 70 * i)) % size.height;
      final radius = 3.0 + (i % 2) * 1.5;
      canvas.drawCircle(Offset(x, y), radius, paint);
    }

    paint.color = Colors.white.withOpacity(0.15);
    for (int i = 0; i < 8; i++) {
      final x = (size.width * 0.18 * i + animationValue * 25) % size.width;
      final y = (size.height * 0.35 + (animationValue * 45 * i)) % size.height;
      canvas.drawLine(Offset(x - 2, y), Offset(x + 2, y), paint..strokeWidth = 0.8);
      canvas.drawLine(Offset(x, y - 2), Offset(x, y + 2), paint..strokeWidth = 0.8);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
