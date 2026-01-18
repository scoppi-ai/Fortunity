import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Notification Toggle
          SwitchListTile(
            title: const Text('Daily Notifications'),
            subtitle: const Text('Get fortune updates every morning'),
            value: _notificationsEnabled,
            onChanged: (value) => setState(() => _notificationsEnabled = value),
          ),
          const Divider(),

          // Dark Mode
          SwitchListTile(
            title: const Text('Dark Mode'),
            value: _darkModeEnabled,
            onChanged: (value) => setState(() => _darkModeEnabled = value),
          ),
          const Divider(),

          // Legal Links
          ListTile(
            title: const Text('Terms & Disclaimer'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showLegalDialog('Terms & Disclaimer'),
          ),
          const Divider(),

          // Feedback
          ListTile(
            title: const Text('Send Feedback'),
            trailing: const Icon(Icons.email),
            onTap: () => _sendFeedback(),
          )
        ],
      ),
    );
  }

  void _showLegalDialog(String title) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Row(
        children: [
          Icon(Icons.gavel, color: Theme.of(context).primaryColor),
          const SizedBox(width: 8),
          Expanded(child: Text(title)),
        ],
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Entertainment Purpose Section
              _buildSectionHeader('📖 Entertainment Purpose'),
              const SizedBox(height: 8),
              const Text(
                'Fortunity provides astrological insights based on traditional Chinese metaphysics and Western astrology for ENTERTAINMENT PURPOSES ONLY. While we respect these ancient traditions, all readings and guidance should be viewed as entertainment and personal reflection tools.',
                style: TextStyle(fontSize: 14, height: 1.5),
              ),
              
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 16),
              
              // Not Professional Advice Section
              _buildSectionHeader('⚠️ Not Professional Advice'),
              const SizedBox(height: 8),
              const Text(
                'The information provided by Fortunity does NOT constitute or replace:',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 4),
              _buildBulletPoint('Medical or health advice'),
              _buildBulletPoint('Legal consultation'),
              _buildBulletPoint('Financial or investment guidance'),
              _buildBulletPoint('Psychological or psychiatric counseling'),
              _buildBulletPoint('Professional decision-making of any kind'),
              const SizedBox(height: 8),
              const Text(
                'For such matters, please consult appropriate licensed professionals.',
                style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
              ),
              
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 16),
              
              // Personal Responsibility Section
              _buildSectionHeader('👤 Personal Responsibility'),
              const SizedBox(height: 8),
              const Text(
                'You are solely responsible for your own decisions and actions. Any interpretation or application of the app\'s content is at your own discretion and risk. Fortunity and its creators cannot be held liable for any outcomes resulting from your use of this app.',
                style: TextStyle(fontSize: 14, height: 1.5),
              ),
              
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: const Text(
                  'By continuing to use Fortunity, you acknowledge that you have read, understood, and agree to these terms.',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              
              const SizedBox(height: 12),
              Text(
                'Last updated: ${DateTime.now().toString().split(' ')[0]}',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontStyle: FontStyle.italic,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text(
            'I UNDERSTAND',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    ),
  );
}

// Helper method to build section headers
Widget _buildSectionHeader(String title) {
  return Text(
    title,
    style: const TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
    ),
  );
}

// Helper method to build bullet points
Widget _buildBulletPoint(String text) {
  return Padding(
    padding: const EdgeInsets.only(left: 16, top: 2, bottom: 2),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('• ', style: TextStyle(fontSize: 14)),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ],
    ),
  );
}

  void _sendFeedback() {
    // Implement email launch or form
  }
}
