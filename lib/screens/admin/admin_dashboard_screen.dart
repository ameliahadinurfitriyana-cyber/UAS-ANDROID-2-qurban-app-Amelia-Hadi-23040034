import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../providers/auth_provider.dart';
import '../../providers/data_providers.dart';
import '../../utils/formatters.dart';
import '../../utils/icon_helper.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final totalUsers = ref.watch(adminTotalUsersProvider);
    final totalTransactions = ref.watch(adminTotalTransactionsProvider);
    final totalBalance = ref.watch(adminTotalBalanceProvider);
    final recentTransactions = ref
        .watch(transactionListProvider)
        .take(4)
        .toList();
    final theme = Theme.of(context);
    final adminUser = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Admin'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () {
              context.go('/announcements');
            },
          ),
          IconButton(
            icon: const Icon(Icons.account_circle_outlined),
            onPressed: () {
              context.go('/profile');
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: Column(
          children: [
            // Styled Drawer Header with modern gradient
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white24,
                child: Icon(
                  FontAwesomeIcons.userShield,
                  color: Colors.white,
                  size: 32,
                ),
              ),
              accountName: Text(
                adminUser?.fullName ?? 'Administrator',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              accountEmail: Text(
                adminUser?.email ?? 'admin@qurban.app',
                style: TextStyle(color: Colors.blue.shade100, fontSize: 13),
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  ListTile(
                    leading: Icon(
                      IconHelper.getIcon('dashboard'),
                      color: const Color(0xFF1565C0),
                      size: 20,
                    ),
                    title: const Text('Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
                    onTap: () => context.go('/admin'),
                  ),
                  ListTile(
                    leading: Icon(
                      IconHelper.getIcon('rt'),
                      color: const Color(0xFF1565C0),
                      size: 20,
                    ),
                    title: const Text('Manajemen RT'),
                    onTap: () => context.go('/admin/rt'),
                  ),
                  ListTile(
                    leading: Icon(
                      IconHelper.getIcon('group'),
                      color: const Color(0xFF1565C0),
                      size: 20,
                    ),
                    title: const Text('Manajemen Jamaah'),
                    onTap: () => context.go('/admin/jamaah'),
                  ),
                  ListTile(
                    leading: Icon(
                      IconHelper.getIcon('announcement'),
                      color: const Color(0xFF1565C0),
                      size: 20,
                    ),
                    title: const Text('Pengumuman'),
                    onTap: () => context.go('/announcements'),
                  ),
                  const Divider(),
                  ListTile(
                    leading: Icon(
                      IconHelper.getIcon('profile'),
                      color: const Color(0xFF1565C0),
                      size: 20,
                    ),
                    title: const Text('Profil Saya'),
                    onTap: () => context.go('/profile'),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: OutlinedButton.icon(
                onPressed: () {
                  ref.read(authProvider).logout();
                  context.go('/login');
                },
                icon: const Icon(FontAwesomeIcons.rightFromBracket, size: 16),
                label: const Text('Logout'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red.shade700,
                  side: BorderSide(color: Colors.red.shade200),
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        children: [
          Text(
            'Ringkasan Keuangan',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: const Color(0xFF0D47A1),
            ),
          ),
          const SizedBox(height: 14),

          // Stat Cards Grid
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            childAspectRatio: 1.3,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            children: [
              _StatCard(
                title: 'Total User',
                value: '$totalUsers',
                icon: FontAwesomeIcons.users,
                color: const Color(0xFF1565C0),
              ),
              _StatCard(
                title: 'Total Transaksi',
                value: '$totalTransactions',
                icon: FontAwesomeIcons.receipt,
                color: const Color(0xFF1E88E5),
              ),
              _StatCard(
                title: 'Total Dana',
                value: formatCurrency(totalBalance),
                icon: FontAwesomeIcons.wallet,
                color: const Color(0xFF42A5F5),
                isFullWidth: true,
              ),
            ],
          ),
          const SizedBox(height: 28),

          // Fitur Utama
          Text(
            'Layanan Admin',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: const Color(0xFF0D47A1),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            elevation: 3,
            shadowColor: Colors.black12,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                _AdminServiceTile(
                  title: 'Manajemen RT',
                  subtitle: 'CRUD data wilayah & ketua RT',
                  icon: IconHelper.getIcon('rt'),
                  color: const Color(0xFF1565C0),
                  onTap: () => context.go('/admin/rt'),
                ),
                Divider(color: Colors.grey.shade100, height: 1, indent: 64),
                _AdminServiceTile(
                  title: 'Manajemen Jamaah',
                  subtitle: 'Kelola pendaftaran & profil jamaah',
                  icon: IconHelper.getIcon('group'),
                  color: const Color(0xFF1E88E5),
                  onTap: () => context.go('/admin/jamaah'),
                ),
                Divider(color: Colors.grey.shade100, height: 1, indent: 64),
                _AdminServiceTile(
                  title: 'Pengumuman Jamaah',
                  subtitle: 'Buat & publikasi berita',
                  icon: IconHelper.getIcon('announcement'),
                  color: const Color(0xFF42A5F5),
                  onTap: () => context.go('/announcements'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),

          // Transaksi Terbaru
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Transaksi Masuk',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF0D47A1),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (recentTransactions.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Center(
                child: Text(
                  'Belum ada transaksi masuk.',
                  style: TextStyle(color: Colors.grey.shade600),
                ),
              ),
            )
          else
            ...recentTransactions.map(
              (tx) {
                final payer = ref.watch(userByIdProvider(tx.userId));
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 2,
                  shadowColor: Colors.black12,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFFE3F2FD),
                      child: Icon(
                        tx.type == 'Setoran'
                            ? IconHelper.getIcon('money')
                            : IconHelper.getIcon('info'),
                        color: const Color(0xFF1565C0),
                        size: 20,
                      ),
                    ),
                    title: Text(
                      payer?.fullName ?? 'Penyetor tidak diketahui',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 2),
                        Text(
                          '${tx.type} • ${formatDate(tx.createdAt)}',
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          tx.description,
                          style: TextStyle(color: Colors.grey.shade500, fontSize: 11),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              tx.proofPath != null
                                  ? 'Bukti bayar terunggah'
                                  : 'Bukti bayar kosong',
                              style: TextStyle(
                                fontSize: 11,
                                color: tx.proofPath != null
                                    ? const Color(0xFF1565C0)
                                    : Colors.red.shade400,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: tx.verified
                                    ? const Color(0xFFE3F2FD)
                                    : const Color(0xFFFFF3E0),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                tx.verified ? 'Terverifikasi' : 'Pending',
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  color: tx.verified
                                      ? const Color(0xFF1565C0)
                                      : const Color(0xFFE65100),
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (!tx.verified) ...[
                          const SizedBox(height: 8),
                          ElevatedButton.icon(
                            icon: const Icon(Icons.check_circle_outline, size: 14),
                            label: const Text('Verifikasi', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              backgroundColor: const Color(0xFF1976D2),
                              foregroundColor: Colors.white,
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () {
                              ref.read(transactionStateNotifierProvider.notifier).verifyTransaction(tx.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Transaksi ${payer?.fullName ?? ""} berhasil diverifikasi!'),
                                  backgroundColor: const Color(0xFF1565C0),
                                ),
                              );
                            },
                          ),
                        ],
                      ],
                    ),
                    trailing: Text(
                      formatCurrency(tx.amount),
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1565C0),
                        fontSize: 15,
                      ),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final bool isFullWidth;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    this.isFullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    final widgetContent = Card(
      elevation: 3,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withAlpha(25),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 18),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: isFullWidth ? 26 : 20,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF0D47A1),
                letterSpacing: -0.5,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );

    if (isFullWidth) {
      return GridTile(
        child: Container(
          margin: EdgeInsets.zero,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SizedBox(
                width: double.infinity,
                child: widgetContent,
              );
            },
          ),
        ),
      );
    }

    return widgetContent;
  }
}

class _AdminServiceTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _AdminServiceTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withAlpha(25),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Color(0xFF0D47A1),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }
}
