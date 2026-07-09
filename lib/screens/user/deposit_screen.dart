import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import '../../models/transaction_model.dart';
import '../../providers/data_providers.dart';
import '../../utils/icon_helper.dart';

class DepositScreen extends ConsumerStatefulWidget {
  const DepositScreen({super.key});

  @override
  ConsumerState<DepositScreen> createState() => _DepositScreenState();
}

class _DepositScreenState extends ConsumerState<DepositScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _picker = ImagePicker();
  String? _proofPath;
  bool _submitting = false;

  Future<void> _pickProof() async {
    final image = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1200,
    );
    if (image != null) {
      setState(() {
        _proofPath = image.path;
      });
    }
  }

  void _submitDeposit() {
    if (!_formKey.currentState!.validate()) return;
    if (_proofPath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Silakan unggah bukti transfer terlebih dahulu.'),
        ),
      );
      return;
    }

    setState(() {
      _submitting = true;
    });

    final currentUser = ref.read(currentUserProvider);
    final notifier = ref.read(transactionStateNotifierProvider.notifier);
    if (currentUser != null) {
      final rawText = _amountController.text
          .replaceAll('.', '')
          .replaceAll(',', '');
      final amount = double.tryParse(rawText) ?? 0;
      final transaction = TransactionModel(
        id: const Uuid().v4(),
        userId: currentUser.id,
        amount: amount,
        type: 'Setoran',
        description: _descriptionController.text.isEmpty
            ? 'Setoran tabungan qurban'
            : _descriptionController.text,
        createdBy: currentUser.id,
        createdAt: DateTime.now(),
        proofPath: _proofPath,
        verified: false,
      );

      notifier.addTransaction(transaction);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Setoran berhasil dicatat.')),
      );
      Navigator.of(context).pop();
    }

    setState(() {
      _submitting = false;
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Setoran Baru')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Text(
                'Kirim Bukti Pembayaran',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF004D40),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Masukkan nominal setoran tabungan Anda dan unggah lembar struk/bukti transfer.',
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 24),
              
              // Amount Input
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Nominal Setoran (Rp)',
                  hintText: 'Contoh: 500000',
                  prefixIcon: Icon(
                    IconHelper.getIcon('money'),
                    size: 20,
                    color: const Color(0xFF00695C),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nominal wajib diisi';
                  }
                  final amount = double.tryParse(
                    value.replaceAll(',', '').replaceAll('.', ''),
                  );
                  if (amount == null || amount <= 0) {
                    return 'Nominal tidak valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),
              
              // Description Input
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Keterangan (Opsional)',
                  hintText: 'Contoh: Setoran minggu ke-3',
                  prefixIcon: Icon(Icons.notes, size: 20, color: Color(0xFF00695C)),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 20),
              
              // Upload Button area
              InkWell(
                onTap: _pickProof,
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF4F7F6),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFFB2DFDB),
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.cloud_upload_outlined,
                        color: Color(0xFF00695C),
                        size: 36,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _proofPath == null ? 'Unggah Bukti Transfer' : 'Ganti Bukti Transfer',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF00695C),
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Ketuk di sini untuk mengambil foto bukti transfer',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              if (_proofPath != null) ...[
                const SizedBox(height: 16),
                Text(
                  'Pratinjau Bukti:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: Colors.grey.shade700,
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: AspectRatio(
                    aspectRatio: 16 / 10,
                    child: Image.file(
                      File(_proofPath!),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 28),
              
              // Submit Button
              ElevatedButton(
                onPressed: _submitting ? null : _submitDeposit,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: _submitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text('Kirim Setoran'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
