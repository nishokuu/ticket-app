import 'package:flutter/material.dart';
import 'package:ticket_app/base/res/styles/app_styles.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _name = TextEditingController(text: 'Flutter DB');
  final _email = TextEditingController(text: 'flutter.db@example.com');
  final _phone = TextEditingController(text: '+60 12-345 6789');
  final _passport = TextEditingController(text: '5221 478566');
  bool _editing = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _passport.dispose();
    super.dispose();
  }

  Widget _field(String label, TextEditingController controller, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        readOnly: !_editing,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: AppStyles.primaryColor),
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text('Profile', style: AppStyles.headlineStyle1),
            const SizedBox(height: 24),
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 48,
                    backgroundColor: AppStyles.primaryColor,
                    child: const Icon(Icons.person, size: 52, color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  Text(_name.text, style: AppStyles.headlineStyle2),
                  const SizedBox(height: 4),
                  Text('Premium member', style: AppStyles.textStyle.copyWith(color: AppStyles.primaryColor)),
                ],
              ),
            ),
            const SizedBox(height: 28),
            _field('Full name', _name, Icons.person_outline),
            _field('Email address', _email, Icons.email_outlined),
            _field('Phone number', _phone, Icons.phone_outlined),
            _field('Passport number', _passport, Icons.badge_outlined),
            const SizedBox(height: 8),
            SizedBox(
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppStyles.findTicketColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  setState(() => _editing = !_editing);
                  if (!_editing) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Profile changes saved for this session')),
                    );
                  }
                },
                child: Text(_editing ? 'Save profile' : 'Edit profile'),
              ),
            ),
            const SizedBox(height: 24),
            Card(
              color: Colors.white,
              child: ListTile(
                leading: const Icon(Icons.card_membership, color: AppStyles.primaryColor),
                title: const Text('Premium status'),
                subtitle: const Text('Enjoy your travel benefits'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => showDialog<void>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Premium status'),
                    content: const Text('Your account is currently marked as a premium member.'),
                    actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
