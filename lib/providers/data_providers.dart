import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_data.dart';
import '../models/announcement_model.dart';
import '../models/rt_model.dart';
import '../models/transaction_model.dart';
import '../models/user_model.dart';
import 'auth_provider.dart';

class TransactionListNotifier extends StateNotifier<List<TransactionModel>> {
  TransactionListNotifier() : super(List.from(MockData.transactions));

  void addTransaction(TransactionModel transaction) {
    state = [transaction, ...state];
  }

  void verifyTransaction(String transactionId) {
    state = [
      for (final tx in state)
        if (tx.id == transactionId)
          TransactionModel(
            id: tx.id,
            userId: tx.userId,
            amount: tx.amount,
            type: tx.type,
            description: tx.description,
            createdBy: tx.createdBy,
            createdAt: tx.createdAt,
            proofPath: tx.proofPath,
            verified: true,
          )
        else
          tx
    ];
  }
}

final rtListProvider = Provider<List<RTModel>>((ref) {
  return MockData.rts;
});

class UserListNotifier extends StateNotifier<List<UserModel>> {
  UserListNotifier() : super(List.from(MockData.users));

  void addUser(UserModel user, {String password = 'qurban123'}) {
    state = [user, ...state];
    MockData.credentials[user.email] = password;
  }
}

final userListProvider =
    StateNotifierProvider<UserListNotifier, List<UserModel>>(
      (ref) => UserListNotifier(),
    );

final jamaahListProvider = Provider<List<UserModel>>((ref) {
  return ref
      .watch(userListProvider)
      .where((item) => item.role == 'user')
      .toList();
});

final transactionStateNotifierProvider =
    StateNotifierProvider<TransactionListNotifier, List<TransactionModel>>(
      (ref) => TransactionListNotifier(),
    );

final transactionListProvider = Provider<List<TransactionModel>>((ref) {
  return ref.watch(transactionStateNotifierProvider);
});

final announcementListProvider = Provider<List<AnnouncementModel>>((ref) {
  return MockData.announcements;
});

final currentUserProvider = Provider<UserModel?>((ref) {
  return ref.watch(authProvider).user;
});

final currentRtProvider = Provider<RTModel?>((ref) {
  final currentUser = ref.watch(currentUserProvider);
  if (currentUser == null) {
    return null;
  }
  final rts = ref.watch(rtListProvider);
  final match = rts.where((item) => item.id == currentUser.rtId);
  return match.isEmpty ? null : match.first;
});

final currentUserTransactionsProvider = Provider<List<TransactionModel>>((ref) {
  final currentUser = ref.watch(currentUserProvider);
  if (currentUser == null) {
    return [];
  }
  final transactions = ref.watch(transactionListProvider);
  final userTransactions = transactions
      .where((item) => item.userId == currentUser.id)
      .toList();
  userTransactions.sort((a, b) => b.createdAt.compareTo(a.createdAt));
  return userTransactions;
});

final currentUserDonationMembersProvider = Provider<List<UserModel>>((ref) {
  final currentUser = ref.watch(currentUserProvider);
  if (currentUser == null) {
    return [];
  }
  return ref
      .watch(userListProvider)
      .where(
        (item) =>
            item.role == 'user' &&
            item.createdBy == currentUser.id &&
            item.id != currentUser.id,
      )
      .toList();
});

final currentUserBalanceProvider = Provider<double>((ref) {
  final transactions = ref.watch(currentUserTransactionsProvider);
  return transactions.where((tx) => tx.verified).fold(
    0.0,
    (previousValue, element) => previousValue + element.amount,
  );
});

final userByIdProvider = Provider.family<UserModel?, String>((ref, userId) {
  final users = ref.watch(userListProvider);
  final match = users.where((item) => item.id == userId);
  return match.isEmpty ? null : match.first;
});

final adminTotalBalanceProvider = Provider<double>((ref) {
  final transactions = ref.watch(transactionListProvider);
  return transactions.where((tx) => tx.verified).fold(
    0.0,
    (previousValue, element) => previousValue + element.amount,
  );
});

final adminTotalTransactionsProvider = Provider<int>((ref) {
  return ref.watch(transactionListProvider).length;
});

final adminTotalUsersProvider = Provider<int>((ref) {
  return ref.watch(jamaahListProvider).length;
});
