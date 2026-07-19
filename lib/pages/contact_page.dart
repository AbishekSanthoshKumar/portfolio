import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactPage extends StatefulWidget {
  final ScrollController? scrollController;
  const ContactPage({super.key, this.scrollController});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _msgCtrl = TextEditingController();

  final String _myEmail = 'abhisheksanthosh77@gmail.com';
  bool _sending = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _msgCtrl.dispose();
    super.dispose();
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not launch $url')),
        );
      }
    }
  }

  Future<void> _sendEmail() async {
    if (!_formKey.currentState!.validate()) return;

    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: _myEmail,
      query: encodeQueryParameters({
        'subject': 'Portfolio Inquiry from ${_nameCtrl.text}',
        'body': 'Name: ${_nameCtrl.text}\nEmail: ${_emailCtrl.text}\n\nMessage:\n${_msgCtrl.text}',
      }),
    );

    if (await canLaunchUrl(emailLaunchUri)) {
      await launchUrl(emailLaunchUri);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open email app. Please copy the email address.')),
        );
      }
    }
  }

  String? encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map((MapEntry<String, String> e) =>
            '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
        .join('&');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 900;

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          controller: widget.scrollController,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 5, child: _ContactForm(
                        formKey: _formKey,
                        nameCtrl: _nameCtrl,
                        emailCtrl: _emailCtrl,
                        msgCtrl: _msgCtrl,
                        onSend: _sendEmail,
                      )),
                      const SizedBox(width: 40),
                      Expanded(flex: 4, child: _ContactDetails(
                        email: _myEmail,
                        onUrlLaunch: _launchUrl,
                      )),
                    ],
                  )
                : Column(
                    children: [
                      _ContactDetails(
                        email: _myEmail,
                        onUrlLaunch: _launchUrl,
                      ),
                      const SizedBox(height: 40),
                      _ContactForm(
                        formKey: _formKey,
                        nameCtrl: _nameCtrl,
                        emailCtrl: _emailCtrl,
                        msgCtrl: _msgCtrl,
                        onSend: _sendEmail,
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _ContactForm extends StatelessWidget {
  const _ContactForm({
    required this.formKey,
    required this.nameCtrl,
    required this.emailCtrl,
    required this.msgCtrl,
    required this.onSend,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController nameCtrl;
  final TextEditingController emailCtrl;
  final TextEditingController msgCtrl;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Get in Touch', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          const Text('Fill out the form below or send me an email directly.'),
          const SizedBox(height: 32),
          _CustomField(label: 'Name', controller: nameCtrl),
          const SizedBox(height: 20),
          _CustomField(label: 'Email', controller: emailCtrl, isEmail: true),
          const SizedBox(height: 20),
          _CustomField(label: 'Message', controller: msgCtrl, maxLines: 5),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 54,
            child: FilledButton.icon(
              onPressed: onSend,
              icon: const Icon(Icons.send_rounded),
              label: const Text('Send Message', style: TextStyle(fontWeight: FontWeight.bold)),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFFFD700),
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CustomField extends StatelessWidget {
  const _CustomField({
    required this.label,
    required this.controller,
    this.maxLines = 1,
    this.isEmail = false,
  });

  final String label;
  final TextEditingController controller;
  final int maxLines;
  final bool isEmail;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: (v) {
        if (v == null || v.isEmpty) return 'Field required';
        if (isEmail && !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(v)) {
          return 'Enter a valid email';
        }
        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.white12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFFFD700)),
        ),
        filled: true,
        fillColor: Colors.white.withOpacity(0.03),
      ),
    );
  }
}

class _ContactDetails extends StatelessWidget {
  const _ContactDetails({required this.email, required this.onUrlLaunch});
  final String email;
  final Function(String) onUrlLaunch;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Contact Info', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 24),
        _DetailItem(
          icon: Icons.email_outlined,
          title: 'Email',
          value: email,
          onTap: () => onUrlLaunch('mailto:$email'),
        ),
        const SizedBox(height: 16),
        _DetailItem(
          icon: Icons.location_on_outlined,
          title: 'Location',
          value: 'Bengaluru, India',
        ),
        const SizedBox(height: 32),
        const Text('Socials', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _SocialIcon(
              icon: Icons.business_center_outlined,
              label: 'LinkedIn',
              onTap: () => onUrlLaunch('https://linkedin.com/in/abishek-santhosh-kumar-9a87581b2/'),
            ),
            _SocialIcon(
              icon: Icons.code_outlined,
              label: 'GitHub',
              onTap: () => onUrlLaunch('https://github.com/AbishekSanthoshKumar'),
            ),
          ],
        ),
      ],
    );
  }
}

class _DetailItem extends StatelessWidget {
  const _DetailItem({required this.icon, required this.title, required this.value, this.onTap});
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFD700).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: const Color(0xFFFFD700)),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialIcon extends StatelessWidget {
  const _SocialIcon({required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      onPressed: onTap,
      avatar: Icon(icon, size: 18, color: const Color(0xFFFFD700)),
      label: Text(label),
      backgroundColor: Colors.white.withOpacity(0.05),
      shape: StadiumBorder(side: BorderSide(color: Colors.white12)),
    );
  }
}
