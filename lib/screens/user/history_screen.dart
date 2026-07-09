import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/transaction_model.dart';
import '../../providers/data_providers.dart';
import '../../utils/formatters.dart';
import '../../utils/icon_helper.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactions = ref.watch(currentUserTransactionsProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Transaksi')),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        children: [
          Text(
            'Catatan Keuangan Anda',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: const Color(0xFF004D40),
            ),
          ),
          const SizedBox(height: 16),
          if (transactions.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      IconHelper.getIcon('history'),
                      size: 48,
                      color: Colors.grey.shade300,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Belum ada transaksi tercatat.',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            )
          else
            ...transactions.map((tx) => _TransactionCard(tx: tx)),
        ],
      ),
    );
  }
}

class _TransactionCard extends ConsumerWidget {
  final TransactionModel tx;

  const _TransactionCard({required this.tx});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final creator = ref.watch(userByIdProvider(tx.createdBy));
    final payer = ref.watch(userByIdProvider(tx.userId));

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE0F2F1),
          child: Icon(
            tx.type == 'Setoran'
                ? IconHelper.getIcon('money')
                : IconHelper.getIcon('info'),
            color: const Color(0xFF00695C),
            size: 20,
          ),
        ),
        title: Text(
          '${tx.type} • ${payer?.fullName ?? 'Penyetor'}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              '${formatDate(tx.createdAt)} • ${tx.description}',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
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
                        ? const Color(0xFF00695C)
                        : Colors.red.shade400,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: tx.verified
                        ? const Color(0xFFE8F5E9)
                        : const Color(0xFFFFF3E0),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    tx.verified ? 'Terverifikasi' : 'Pending',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: tx.verified
                          ? const Color(0xFF2E7D32)
                          : const Color(0xFFE65100),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: Text(
          formatCurrency(tx.amount),
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            color: Color(0xFF00695C),
            fontSize: 15,
          ),
        ),
        onTap: () => _showTransactionDetail(context, tx, payer, creator),
      ),
    );
  }

  void _showTransactionDetail(
    BuildContext context,
    TransactionModel tx,
    dynamic payer,
    dynamic creator,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          title: Row(
            children: [
              const Icon(Icons.receipt_long_outlined, color: Color(0xFF00695C)),
              const SizedBox(width: 10),
              Text(
                'Detail Transaksi',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade800,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDetailRow('Jenis', tx.type),
              _buildDetailRow('Jumlah', formatCurrency(tx.amount), isHighlight: true),
              _buildDetailRow('Tanggal', formatDate(tx.createdAt)),
              _buildDetailRow('Penyetor', payer?.fullName ?? 'Tidak diketahui'),
              _buildDetailRow('Dibuat Oleh', creator?.fullName ?? 'Tidak diketahui'),
              _buildDetailRow('Keterangan', tx.description),
              _buildDetailRow(
                'Status Bukti',
                tx.proofPath != null ? 'Tersedia' : 'Belum diunggah',
                isStatus: true,
                statusValue: tx.proofPath != null,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Tutup'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDetailRow(
    String label,
    String value, {
    bool isHighlight = false,
    bool isStatus = false,
    bool statusValue = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(color: Colors.grey.shade500, fontSize: 11),
          ),
          const SizedBox(height: 2),
          isStatus
              ? Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: statusValue ? const Color(0xFFE8F5E9) : Colors.red.shade50,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    value,
                    style: TextStyle(
                      color: statusValue ? const Color(0xFF2E7D32) : Colors.red.shade800,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                )
              : Text(
                  value,
                  style: TextStyle(
                    fontWeight: isHighlight ? FontWeight.w800 : FontWeight.bold,
                    fontSize: isHighlight ? 16 : 13,
                    color: isHighlight ? const Color(0xFF00695C) : Colors.black87,
                  ),
                ),
        ],
      ),
    );
  }
}
