import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:powerps/helper/donation_helper.dart';
import 'package:powerps/styles/app_theme.dart';

Future<void> showDonationDialog(
  BuildContext context, {
  bool markAsShown = true,
}) async {
  if (markAsShown) {
    await DonationWallets.markPromptShown();
  }

  if (!context.mounted) return;

  await showDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (ctx) => const DonationDialog(),
  );
}

/// Periodically remind admins that the project is open source and needs support.
Future<void> maybeShowDonationPrompt(BuildContext context) async {
  if (!await DonationWallets.shouldShowPrompt()) return;
  if (!context.mounted) return;
  await showDonationDialog(context, markAsShown: true);
}

class DonationDialog extends StatelessWidget {
  const DonationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        backgroundColor: AppStyle.secondaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.favorite, color: Colors.pinkAccent),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'حمایت از پروژهٔ آزاد',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        content: SizedBox(
          width: 420,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Power Proxy Seller حالا کاملاً Open Source است. '
                  'اگر از ربات و پنل استفاده می‌کنید، با یک دونیت کوچک به ادامهٔ '
                  'توسعه و نگه‌داری کمک کنید.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white70,
                        height: 1.6,
                      ),
                ),
                const SizedBox(height: 16),
                _WalletTile(
                  label: 'TRON (TRC20)',
                  address: DonationWallets.tronTrc20,
                ),
                const SizedBox(height: 10),
                _WalletTile(
                  label: 'Litecoin (LTC)',
                  address: DonationWallets.litecoin,
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('بعداً'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('متوجه شدم'),
          ),
        ],
      ),
    );
  }
}

class _WalletTile extends StatelessWidget {
  const _WalletTile({required this.label, required this.address});

  final String label;
  final String address;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppStyle.bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 6),
          SelectableText(
            address,
            style: const TextStyle(
              fontFamily: 'monospace',
              fontSize: 13,
              color: Colors.white,
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: address));
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('آدرس $label کپی شد'),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              icon: const Icon(Icons.copy, size: 16),
              label: const Text('کپی'),
            ),
          ),
        ],
      ),
    );
  }
}
