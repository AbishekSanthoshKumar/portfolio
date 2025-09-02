import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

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

  void _copyEmail() async {
    await Clipboard.setData(ClipboardData(text: _myEmail));
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Email copied to clipboard')));
  }

  Future<void> _send() async {
    final form = _formKey.currentState;
    if (form == null) return;
    if (!form.validate()) return;

    setState(() => _sending = true);

    // In a real app you’d call your backend here.
    // For now we just simulate a success and show a snackbar.
    await Future.delayed(const Duration(milliseconds: 800));

    if (!mounted) return;
    setState(() => _sending = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Message sent (demo). Replace with your backend call).'),
      ),
    );

    _msgCtrl.clear();
  }

  void _mailto() {
    // Mailto fallback without url_launcher (works on web when clicked as a link in SelectableText.rich)
    final subject = Uri.encodeComponent('Portfolio Inquiry');
    final body = Uri.encodeComponent(
      'Hi Abishek,\n\nMy name is ${_nameCtrl.text.isEmpty ? '...' : _nameCtrl.text}.\n${_msgCtrl.text}\n\n— ${_emailCtrl.text}',
    );
    final uri = 'mailto:$_myEmail?subject=$subject&body=$body';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Open mail app'),
        content: SelectableText.rich(
          TextSpan(
            text: 'Tap this mailto link to open your default mail client:\n\n',
            style: Theme.of(context).textTheme.bodyMedium,
            children: [
              WidgetSpan(
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: InkWell(
                    onTap: () {
                      // For best UX add url_launcher later. For now, copying the link:
                      Clipboard.setData(ClipboardData(text: uri));
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Mailto link copied')),
                      );
                    },
                    child: Text(
                      uri,
                      style: const TextStyle(
                        color: Color(0xFFFFD700),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  String? _validateName(String? v) {
    if (v == null || v.trim().isEmpty) return 'Please enter your name';
    if (v.trim().length < 2) return 'Name looks too short';
    return null;
  }

  String? _validateEmail(String? v) {
    if (v == null || v.trim().isEmpty) return 'Please enter your email';
    final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim());
    if (!ok) return 'Enter a valid email';
    return null;
  }

  String? _validateMsg(String? v) {
    if (v == null || v.trim().isEmpty) return 'Please write a message';
    if (v.trim().length < 10) return 'Say a bit more (10+ chars)';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final w = MediaQuery.sizeOf(context).width;
    final isWide = w >= 900;

    final cardBg = theme.colorScheme.surfaceVariant.withOpacity(0.06);
    final border = theme.colorScheme.outline.withOpacity(0.10);

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 5,
                        child: _ContactCard(
                          cardBg: cardBg,
                          border: border,
                          child: _form(theme),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        flex: 4,
                        child: _ContactCard(
                          cardBg: cardBg,
                          border: border,
                          child: _SideInfo(
                            email: _myEmail,
                            onCopyEmail: _copyEmail,
                          ),
                        ),
                      ),
                    ],
                  )
                : ListView(
                    children: [
                      _ContactCard(
                        cardBg: cardBg,
                        border: border,
                        child: _form(theme),
                      ),
                      const SizedBox(height: 16),
                      _ContactCard(
                        cardBg: cardBg,
                        border: border,
                        child: _SideInfo(
                          email: _myEmail,
                          onCopyEmail: _copyEmail,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _form(ThemeData theme) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          _Field(
            label: 'Name',
            controller: _nameCtrl,
            validator: _validateName,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 12),
          _Field(
            label: 'Email',
            controller: _emailCtrl,
            validator: _validateEmail,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 12),
          _Field(
            label: 'Message',
            controller: _msgCtrl,
            validator: _validateMsg,
            maxLines: 6,
            textInputAction: TextInputAction.newline,
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _sending ? null : _send,
                  icon: _sending
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.send_rounded),
                  label: Text(_sending ? 'Sending...' : 'Send'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFFFD700),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              OutlinedButton.icon(
                onPressed: _mailto,
                icon: const Icon(Icons.email_rounded),
                label: const Text('Open mail app'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.cardBg,
    required this.border,
    required this.child,
  });

  final Color cardBg;
  final Color border;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardBg,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(14),
      ),
      child: child,
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.controller,
    this.validator,
    this.keyboardType,
    this.maxLines = 1,
    this.textInputAction,
  });

  final String label;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final int maxLines;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      maxLines: maxLines,
      textInputAction: textInputAction,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

class _SideInfo extends StatelessWidget {
  const _SideInfo({required this.email, required this.onCopyEmail});

  final String email;
  final VoidCallback onCopyEmail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Let’s talk',
          style: theme.textTheme.headlineMedium?.copyWith(fontSize: 26),
        ),
        const SizedBox(height: 8),
        Text(
          'Have a project in mind or want to collaborate? '
          'Send me a message and I’ll get back to you.',
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        Wrap(
          children: [
            const Icon(Icons.email_rounded, color: Color(0xFFFFD700)),
            const SizedBox(width: 8),
            SelectableText(email, style: theme.textTheme.bodyMedium),
            const SizedBox(width: 8),
            TextButton.icon(
              onPressed: onCopyEmail,
              icon: const Icon(Icons.copy_rounded, size: 18),
              label: const Text('Copy'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const Icon(Icons.location_on_rounded, color: Color(0xFFFFD700)),
            const SizedBox(width: 8),
            Text('Bengaluru, India', style: theme.textTheme.bodyMedium),
          ],
        ),
        const SizedBox(height: 20),
        const Divider(),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _SocialPill(
              icon: Icons.link_rounded,
              label: 'Website',
              url: 'https://abisheksanthoshkumar.github.io/portfolio/',
            ),
            _SocialPill(
              icon: Icons.code_rounded,
              label: 'GitHub',
              url: 'https://github.com/abisheksanthoshkumar',
            ),
            _SocialPill(
              icon: Icons.business_center_rounded,
              label: 'LinkedIn',
              url:
                  'https://www.linkedin.com/in/abishek-santhosh-kumar-9a87581b2',
            ),
          ],
        ),
      ],
    );
  }
}

class _SocialPill extends StatelessWidget {
  _SocialPill({required this.icon, required this.label, this.url});

  final IconData icon;
  final String label;
  String? url;

  @override
  Widget build(BuildContext context) {
    final bg = Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.08);
    final border = Theme.of(context).colorScheme.outline.withOpacity(0.10);
    return InkWell(
      onTap: () async {
        // Add url_launcher later to open links

        final Uri uri = Uri.parse(url ?? "https://flutter.dev");
        if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
          throw Exception("Could not launch $url");
        }
      },
      borderRadius: BorderRadius.circular(28),
      child: Ink(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: const Color(0xFFFFD700)),
            const SizedBox(width: 6),
            Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
