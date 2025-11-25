import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'buttons/animated_hover_button.dart';

class CustomFooter extends StatelessWidget {
  const CustomFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final currentYear = DateTime.now().year;

    return Container(
      margin: const EdgeInsets.only(top: 64),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 768) {
                  return _buildDesktopFooter();
                } else {
                  return _buildMobileFooter();
                }
              },
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.only(top: 24),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: Colors.grey.shade300)),
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth > 768) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '© $currentYear MarketMingle. All rights reserved.',
                          style: const TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        Row(
                          children: [
                            _buildSocialIcon(Icons.facebook),
                            const SizedBox(width: 16),
                            _buildSocialIcon(Icons.camera_alt),
                            const SizedBox(width: 16),
                            _buildSocialIcon(Icons.code),
                          ],
                        ),
                      ],
                    );
                  } else {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '© $currentYear MarketMingle. All rights reserved.',
                          style: const TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            _buildSocialIcon(Icons.facebook),
                            const SizedBox(width: 16),
                            _buildSocialIcon(Icons.camera_alt),
                            const SizedBox(width: 16),
                            _buildSocialIcon(Icons.code),
                          ],
                        ),
                      ],
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopFooter() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'MarketMingle',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              const Text(
                'Curating the finest products for your lifestyle.',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ],
          ),
        ),
        Expanded(
          child: _buildFooterSection('Shop', [
            'All Products',
            'Audio',
            'Wearables',
            'Computers',
          ]),
        ),
        Expanded(
          child: _buildFooterSection('Company', [
            'About Us',
            'Contact',
            'Terms & Conditions',
            'Privacy Policy',
          ]),
        ),
        Expanded(child: _buildNewsletterSection()),
      ],
    );
  }

  Widget _buildMobileFooter() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFooterSection('MarketMingle', [
          'Curating the finest products for your lifestyle.',
        ]),
        const SizedBox(height: 24),
        _buildFooterSection('Shop', [
          'All Products',
          'Audio',
          'Wearables',
          'Computers',
        ]),
        const SizedBox(height: 24),
        _buildFooterSection('Company', [
          'About Us',
          'Contact',
          'Terms & Conditions',
          'Privacy Policy',
        ]),
        const SizedBox(height: 24),
        _buildNewsletterSection(),
      ],
    );
  }

  Widget _buildFooterSection(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        ...items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              item,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNewsletterSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Connect',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        const Text(
          'Sign up for our newsletter to receive updates and exclusive offers.',
          style: TextStyle(fontSize: 14, color: Colors.grey),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Enter your email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Builder(
              builder: (BuildContext innerContext) {
                return ShadButtonWithAnimation(
                  onPressed: () {},
                  backgroundColor: ShadTheme.of(
                    innerContext,
                  ).colorScheme.primary,
                  hoverColor: ShadTheme.of(
                    innerContext,
                  ).colorScheme.primary.withValues(alpha: 0.8),
                  child: Text(
                    'subscribe',
                    style: ShadTheme.of(innerContext).textTheme.p.copyWith(
                      color: ShadTheme.of(
                        innerContext,
                      ).colorScheme.primaryForeground,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialIcon(IconData icon) {
    return Icon(icon, size: 20, color: Colors.grey);
  }
}
