// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'menu_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$menuItemsHash() => r'69f8b2d1956c040523ae5fda1d598c7916c2c59c';

/// See also [menuItems].
@ProviderFor(menuItems)
final menuItemsProvider = AutoDisposeFutureProvider<List<MenuItem>>.internal(
  menuItems,
  name: r'menuItemsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$menuItemsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MenuItemsRef = AutoDisposeFutureProviderRef<List<MenuItem>>;
String _$filteredMenuItemsHash() => r'c30dff70f46eac60d5930a16c2d84e0089a8bec9';

/// See also [filteredMenuItems].
@ProviderFor(filteredMenuItems)
final filteredMenuItemsProvider = AutoDisposeProvider<List<MenuItem>>.internal(
  filteredMenuItems,
  name: r'filteredMenuItemsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$filteredMenuItemsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FilteredMenuItemsRef = AutoDisposeProviderRef<List<MenuItem>>;
String _$selectedCategoryHash() => r'9c6edc54691c4852d4d1cf5fdf0f04043d4b0ea4';

/// See also [SelectedCategory].
@ProviderFor(SelectedCategory)
final selectedCategoryProvider =
    AutoDisposeNotifierProvider<SelectedCategory, String>.internal(
  SelectedCategory.new,
  name: r'selectedCategoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$selectedCategoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SelectedCategory = AutoDisposeNotifier<String>;
String _$menuRepositoryHash() => r'75bca9fba10d634e386a96861be20784c0977da5';

/// See also [MenuRepository].
@ProviderFor(MenuRepository)
final menuRepositoryProvider =
    AutoDisposeNotifierProvider<MenuRepository, void>.internal(
  MenuRepository.new,
  name: r'menuRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$menuRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$MenuRepository = AutoDisposeNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
