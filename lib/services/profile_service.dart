import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';

class ProfileService {
  static const String _profileKey = 'user_profile';
  static UserProfile? _cachedProfile;

  static Future<UserProfile> getProfile() async {
    if (_cachedProfile != null) {
      return _cachedProfile!;
    }

    final prefs = await SharedPreferences.getInstance();
    final profileJson = prefs.getString(_profileKey);
    
    if (profileJson != null) {
      final profileMap = jsonDecode(profileJson);
      _cachedProfile = UserProfile.fromJson(profileMap);
      return _cachedProfile!;
    }
    
    // Return default profile if none exists
    _cachedProfile = UserProfile.getDefault();
    await saveProfile(_cachedProfile!);
    return _cachedProfile!;
  }

  static Future<void> saveProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    final profileJson = jsonEncode(profile.toJson());
    await prefs.setString(_profileKey, profileJson);
    _cachedProfile = profile;
  }

  static Future<void> updateProfile({
    String? name,
    String? email,
    String? phone,
    String? address,
    String? gender,
    String? profileImageUrl,
  }) async {
    final currentProfile = await getProfile();
    
    final updatedProfile = UserProfile(
      name: name ?? currentProfile.name,
      email: email ?? currentProfile.email,
      phone: phone ?? currentProfile.phone,
      address: address ?? currentProfile.address,
      gender: gender ?? currentProfile.gender,
      profileImageUrl: profileImageUrl ?? currentProfile.profileImageUrl,
    );
    
    await saveProfile(updatedProfile);
  }

  static void clearCache() {
    _cachedProfile = null;
  }
}
