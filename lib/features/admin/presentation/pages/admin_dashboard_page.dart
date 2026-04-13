import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../orders/providers/orders_provider.dart';
import '../../../orders/models/order.dart';
import 'package:somaiya_canteen/features/admin/providers/admin_provider.dart';

class AdminDashboardPage extends ConsumerWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final adminAuth = ref.watch(adminAuthProvider);

    return adminAuth.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Center(child: Text('Error: $e'))),
      data: (isAuth) {
        if (!isAuth) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.go('/admin/login');
          });
          return const Scaffold(
              body: Center(child: CircularProgressIndicator()));
        }
        return _DashboardContent();
      },
    );
  }
}

class _DashboardContent extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allOrdersStream = ref.watch(allOrdersStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: () async {
              await ref.read(adminAuthProvider.notifier).logout();
              if (context.mounted) context.go('/admin/login');
            },
          ),
        ],
      ),
      body: allOrdersStream.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (orders) {
          final today = DateTime.now();
          final todayOrders = orders.where((o) {
            return o.createdAt.year == today.year &&
                o.createdAt.month == today.month &&
                o.createdAt.day == today.day;
          }).toList();

          final pending = todayOrders
              .where((o) =>
                  o.status == OrderStatus.pending ||
                  o.status == OrderStatus.preparing)
              .length;
          final completed = todayOrders
              .where((o) => o.status == OrderStatus.completed)
              .length;
          final revenue = todayOrders
              .where((o) => o.status == OrderStatus.completed)
              .fold<double>(0, (sum, o) => sum + o.totalAmount);

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // Welcome
              Text(
                'Canteen Staff Panel',
                style: Theme.of(context).textTheme.headlineSmall,
              ).animate().fadeIn(),
              const SizedBox(height: 4),
              Text(
                'Manage orders and menu from here',
                style: Theme.of(context).textTheme.bodyMedium,
              ).animate().fadeIn(delay: 100.ms),

              const SizedBox(height: 24),

              // Stats grid
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                childAspectRatio: 1.4,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  _StatCard(
                    label: 'Active Orders',
                    value: '$pending',
                    icon: Icons.hourglass_bottom_rounded,
                    color: AppTheme.warning,
                  ),
                  _StatCard(
                    label: 'Completed Today',
                    value: '$completed',
                    icon: Icons.check_circle_rounded,
                    color: AppTheme.success,
                  ),
                  _StatCard(
                    label: 'Today\'s Revenue',
                    value: '₹${revenue.toStringAsFixed(0)}',
                    icon: Icons.currency_rupee_rounded,
                    color: AppTheme.accent,
                  ),
                  _StatCard(
                    label: 'Total Orders',
                    value: '${todayOrders.length}',
                    icon: Icons.receipt_long_rounded,
                    color: AppTheme.accentLight,
                  ),
                ],
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 24),

              // Quick actions
              Text(
                'Quick Actions',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              _ActionCard(
                icon: Icons.receipt_rounded,
                title: 'Manage Orders',
                subtitle: 'View and update order statuses',
                color: AppTheme.accent,
                onTap: () => context.push('/admin/orders'),
                badge: pending > 0 ? '$pending' : null,
              ).animate().slideX(begin: -0.05, delay: 300.ms),
              const SizedBox(height: 12),
              _ActionCard(
                icon: Icons.restaurant_menu_rounded,
                title: 'Manage Menu',
                subtitle: 'Add, edit, or toggle items',
                color: AppTheme.accentLight,
                onTap: () => context.push('/admin/menu'),
              ).animate().slideX(begin: -0.05, delay: 350.ms),
            ],
          );
        },
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.divider, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: 24),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w800,
                  fontSize: 24,
                ),
              ),
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;
  final String? badge;

  const _ActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.divider, width: 0.5),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Stack(
                children: [
                  Center(child: Icon(icon, color: color, size: 26)),
                  if (badge != null)
                    Positioned(
                      top: 4,
                      right: 4,
                      child: Container(
                        width: 18,
                        height: 18,
                        decoration: const BoxDecoration(
                          color: AppTheme.error,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            badge!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: AppTheme.textHint),
          ],
        ),
      ),
    );
  }
}
