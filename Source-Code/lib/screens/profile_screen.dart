import 'package:material_ui/material_ui.dart';

import '../../services/auth/auth_service.dart';
import '../../services/profile/profile_service.dart';
import '../../widgets/app_card.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/responsive_layout.dart';
import 'auth/login_screen.dart';

class ProfileScreen extends StatefulWidget {
  final Widget loginNextScreen;

  const ProfileScreen({super.key, required this.loginNextScreen});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _profileService = ProfileService();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _constituencyController = TextEditingController();

  UserProfile? _profile;
  bool _isSaving = false;

  static const List<IconData> _avatarIcons = [
    Icons.person_rounded,
    Icons.how_to_vote_rounded,
    Icons.verified_user_rounded,
    Icons.account_circle_rounded,
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final profile = await _profileService.loadProfile();
    if (!mounted) return;
    setState(() {
      _profile = profile;
      _nameController.text = profile.name;
      _phoneController.text = profile.phone;
      _constituencyController.text = profile.constituency;
    });
  }

  Future<void> _save() async {
    final current = _profile;
    if (current == null) return;
    setState(() => _isSaving = true);

    final updated = current.copyWith(
      name: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
      constituency: _constituencyController.text.trim(),
    );
    await _profileService.saveProfile(updated);

    if (!mounted) return;
    setState(() {
      _profile = updated;
      _isSaving = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated successfully')),
    );
  }

  void _cycleAvatar() {
    final current = _profile;
    if (current == null) return;
    final nextIndex = (current.avatarIndex + 1) % _avatarIcons.length;
    final updated = current.copyWith(avatarIndex: nextIndex);
    setState(() => _profile = updated);
    _profileService.saveProfile(updated);
  }

  Future<void> _logout() async {
    await AuthService().logout();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (_) => LoginScreen(nextScreen: widget.loginNextScreen),
      ),
      (_) => false,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _constituencyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final profile = _profile;

    if (profile == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 680,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Header & Picture
              Center(
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: _cycleAvatar,
                      child: Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          CircleAvatar(
                            radius: 44,
                            backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.14),
                            child: Icon(
                              _avatarIcons[profile.avatarIndex % _avatarIcons.length],
                              size: 46,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.edit, size: 14, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(profile.name, style: theme.textTheme.titleLarge),
                    Text(profile.email, style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Editable Personal Information
              Text('Personal Information', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  children: [
                    TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Full Name',
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Phone Number',
                        prefixIcon: Icon(Icons.phone_outlined),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _constituencyController,
                      decoration: const InputDecoration(
                        labelText: 'Constituency / District',
                        prefixIcon: Icon(Icons.location_city_outlined),
                      ),
                    ),
                    const SizedBox(height: 16),
                    PrimaryButton(
                      label: 'Save Changes',
                      icon: Icons.save_outlined,
                      isLoading: _isSaving,
                      onPressed: _save,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Preferences
              Text('Preferences', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              AppCard(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('Election Reminders'),
                      subtitle: const Text('Receive alerts for upcoming voting dates'),
                      value: profile.notificationsEnabled,
                      onChanged: (val) {
                        final updated = profile.copyWith(notificationsEnabled: val);
                        setState(() => _profile = updated);
                        _profileService.saveProfile(updated);
                      },
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      title: const Text('Email Updates'),
                      subtitle: const Text('Get voter roll & booth updates via email'),
                      value: profile.emailUpdatesEnabled,
                      onChanged: (val) {
                        final updated = profile.copyWith(emailUpdatesEnabled: val);
                        setState(() => _profile = updated);
                        _profileService.saveProfile(updated);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Account Settings
              Text('Account Settings', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              AppCard(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.logout_rounded, color: Colors.redAccent),
                      title: const Text('Logout', style: TextStyle(color: Colors.redAccent)),
                      subtitle: const Text('Sign out of your Electra account'),
                      onTap: _logout,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
