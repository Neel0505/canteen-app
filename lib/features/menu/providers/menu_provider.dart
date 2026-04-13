import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/menu_item.dart';

part 'menu_provider.g.dart';

@riverpod
Future<List<MenuItem>> menuItems(MenuItemsRef ref) async {
  final response = await Supabase.instance.client
      .from('menu_items')
      .select()
      .order('category')
      .order('name');

  return (response as List<dynamic>)
      .map((e) => MenuItem.fromJson(e as Map<String, dynamic>))
      .toList();
}

@riverpod
class SelectedCategory extends _$SelectedCategory {
  @override
  String build() => MenuCategory.all;

  void setCategory(String category) => state = category;
}

@riverpod
List<MenuItem> filteredMenuItems(FilteredMenuItemsRef ref) {
  final items = ref.watch(menuItemsProvider).valueOrNull ?? [];
  final category = ref.watch(selectedCategoryProvider);

  if (category == MenuCategory.all) return items;
  return items.where((item) => item.category == category).toList();
}

@riverpod
class MenuRepository extends _$MenuRepository {
  @override
  void build() {}

  Future<void> addMenuItem(Map<String, dynamic> data) async {
    await Supabase.instance.client.from('menu_items').insert(data);
    ref.invalidate(menuItemsProvider);
  }

  Future<void> updateMenuItem(String id, Map<String, dynamic> data) async {
    await Supabase.instance.client
        .from('menu_items')
        .update(data)
        .eq('id', id);
    ref.invalidate(menuItemsProvider);
  }

  Future<void> deleteMenuItem(String id) async {
    await Supabase.instance.client.from('menu_items').delete().eq('id', id);
    ref.invalidate(menuItemsProvider);
  }

  Future<void> toggleAvailability(String id, bool isAvailable) async {
    await Supabase.instance.client
        .from('menu_items')
        .update({'is_available': isAvailable})
        .eq('id', id);
    ref.invalidate(menuItemsProvider);
  }
}
