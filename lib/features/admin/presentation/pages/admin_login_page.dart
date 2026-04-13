import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import 'package:somaiya_canteen/features/admin/providers/admin_provider.dart';

class AdminLoginPage extends ConsumerStatefulWidget {
  const AdminLoginPage({super.key});

  @override
  ConsumerState<AdminLoginPage> createState() => _AdminLoginPageState();
}

class _AdminLoginPageState extends ConsumerState<AdminLoginPage> {
  final List<String> _pin = [];
  bool _isLoading = false;
  bool _hasError = false;

  void _onDigit(String digit) {
    if (_pin.length >= 4) return;
    setState(() {
      _pin.add(digit);
      _hasError = false;
    });
    if (_pin.length == 4) _submit();
  }

  void _onBackspace() {
    if (_pin.isEmpty) return;
    setState(() => _pin.removeLast());
  }

  Future<void> _submit() async {
    setState(() => _isLoading = true);
    final pin = _pin.join();
    final success =
        await ref.read(adminAuthProvider.notifier).authenticate(pin);
    if (mounted) {
      if (success) {
        context.go('/admin');
      } else {
        setState(() {
          _pin.clear();
          _hasError = true;
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Access'),
        leading: BackButton(onPressed: () => context.pop()),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.divider),
                ),
                child: const Icon(
                  Icons.admin_panel_settings_rounded,
                  color: AppTheme.accent,
                  size: 36,
                ),
              ).animate().scale(),
              const SizedBox(height: 24),
              Text(
                'Enter Admin PIN',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                'This area is for canteen staff only',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 48),

              // PIN dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  4,
                  (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _hasError
                          ? AppTheme.error
                          : i < _pin.length
                              ? AppTheme.accent
                              : AppTheme.surfaceVariant,
                      border: Border.all(
                        color: _hasError
                            ? AppTheme.error
                            : i < _pin.length
                                ? AppTheme.accent
                                : AppTheme.divider,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
              ),

              if (_hasError)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    'Incorrect PIN. Try again.',
                    style: const TextStyle(color: AppTheme.error, fontSize: 13),
                  ).animate().shake(),
                ),

              const SizedBox(height: 48),

              // Keypad
              if (_isLoading)
                const CircularProgressIndicator()
              else
                Column(
                  children: [
                    for (final row in [
                      ['1', '2', '3'],
                      ['4', '5', '6'],
                      ['7', '8', '9'],
                      ['', '0', '⌫'],
                    ])
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: row.map((key) {
                            if (key.isEmpty) return const SizedBox(width: 80);
                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: GestureDetector(
                                onTap: () {
                                  if (key == '⌫') {
                                    _onBackspace();
                                  } else {
                                    _onDigit(key);
                                  }
                                },
                                child: Container(
                                  width: 64,
                                  height: 64,
                                  decoration: BoxDecoration(
                                    color: key == '⌫'
                                        ? Colors.transparent
                                        : AppTheme.surface,
                                    shape: BoxShape.circle,
                                    border: key == '⌫'
                                        ? null
                                        : Border.all(color: AppTheme.divider),
                                  ),
                                  child: Center(
                                    child: Text(
                                      key,
                                      style: TextStyle(
                                        fontSize: key == '⌫' ? 20 : 22,
                                        fontWeight: FontWeight.w600,
                                        color: key == '⌫'
                                            ? AppTheme.textSecondary
                                            : AppTheme.textPrimary,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
