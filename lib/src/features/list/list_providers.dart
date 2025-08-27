import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'list_repository.dart';
import 'models/list_item.dart';

final listRepositoryProvider = Provider((_) => ListRepository());

final shoppingListProvider = FutureProvider<List<ListItem>>((ref) async {
  final repo = ref.read(listRepositoryProvider);
  return repo.fetchList();
});
