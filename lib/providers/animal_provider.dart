import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_data.dart';
import '../models/qurban_animal_model.dart';
import 'data_providers.dart';

final qurbanAnimalsProvider = Provider<List<QurbanAnimalModel>>((ref) {
  return MockData.qurbanAnimals;
});

final selectedAnimalProvider = Provider<QurbanAnimalModel?>((ref) {
  final animals = ref.watch(qurbanAnimalsProvider);
  final user = ref.watch(currentUserProvider);
  if (user == null) return null;
  final animal = animals.where((item) => item.id == user.targetAnimalId);
  return animal.isEmpty ? null : animal.first;
});
