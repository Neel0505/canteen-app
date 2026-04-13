// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'orders_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$userOrdersHash() => r'b9f904e46dbf2b8fd4cc04267064a95524511c1c';

/// See also [userOrders].
@ProviderFor(userOrders)
final userOrdersProvider = AutoDisposeFutureProvider<List<Order>>.internal(
  userOrders,
  name: r'userOrdersProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$userOrdersHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef UserOrdersRef = AutoDisposeFutureProviderRef<List<Order>>;
String _$orderByIdHash() => r'c34d9d67aec58f9ac90268b75cf0a39b1d5db31b';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [orderById].
@ProviderFor(orderById)
const orderByIdProvider = OrderByIdFamily();

/// See also [orderById].
class OrderByIdFamily extends Family<AsyncValue<Order?>> {
  /// See also [orderById].
  const OrderByIdFamily();

  /// See also [orderById].
  OrderByIdProvider call(
    String orderId,
  ) {
    return OrderByIdProvider(
      orderId,
    );
  }

  @override
  OrderByIdProvider getProviderOverride(
    covariant OrderByIdProvider provider,
  ) {
    return call(
      provider.orderId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'orderByIdProvider';
}

/// See also [orderById].
class OrderByIdProvider extends AutoDisposeFutureProvider<Order?> {
  /// See also [orderById].
  OrderByIdProvider(
    String orderId,
  ) : this._internal(
          (ref) => orderById(
            ref as OrderByIdRef,
            orderId,
          ),
          from: orderByIdProvider,
          name: r'orderByIdProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$orderByIdHash,
          dependencies: OrderByIdFamily._dependencies,
          allTransitiveDependencies: OrderByIdFamily._allTransitiveDependencies,
          orderId: orderId,
        );

  OrderByIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.orderId,
  }) : super.internal();

  final String orderId;

  @override
  Override overrideWith(
    FutureOr<Order?> Function(OrderByIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: OrderByIdProvider._internal(
        (ref) => create(ref as OrderByIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        orderId: orderId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Order?> createElement() {
    return _OrderByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is OrderByIdProvider && other.orderId == orderId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, orderId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin OrderByIdRef on AutoDisposeFutureProviderRef<Order?> {
  /// The parameter `orderId` of this provider.
  String get orderId;
}

class _OrderByIdProviderElement extends AutoDisposeFutureProviderElement<Order?>
    with OrderByIdRef {
  _OrderByIdProviderElement(super.provider);

  @override
  String get orderId => (origin as OrderByIdProvider).orderId;
}

String _$orderStreamHash() => r'999b864f7f2517fa8bf3349675a5a76760d69fd8';

/// See also [orderStream].
@ProviderFor(orderStream)
const orderStreamProvider = OrderStreamFamily();

/// See also [orderStream].
class OrderStreamFamily extends Family<AsyncValue<Order?>> {
  /// See also [orderStream].
  const OrderStreamFamily();

  /// See also [orderStream].
  OrderStreamProvider call(
    String orderId,
  ) {
    return OrderStreamProvider(
      orderId,
    );
  }

  @override
  OrderStreamProvider getProviderOverride(
    covariant OrderStreamProvider provider,
  ) {
    return call(
      provider.orderId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'orderStreamProvider';
}

/// See also [orderStream].
class OrderStreamProvider extends AutoDisposeStreamProvider<Order?> {
  /// See also [orderStream].
  OrderStreamProvider(
    String orderId,
  ) : this._internal(
          (ref) => orderStream(
            ref as OrderStreamRef,
            orderId,
          ),
          from: orderStreamProvider,
          name: r'orderStreamProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$orderStreamHash,
          dependencies: OrderStreamFamily._dependencies,
          allTransitiveDependencies:
              OrderStreamFamily._allTransitiveDependencies,
          orderId: orderId,
        );

  OrderStreamProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.orderId,
  }) : super.internal();

  final String orderId;

  @override
  Override overrideWith(
    Stream<Order?> Function(OrderStreamRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: OrderStreamProvider._internal(
        (ref) => create(ref as OrderStreamRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        orderId: orderId,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<Order?> createElement() {
    return _OrderStreamProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is OrderStreamProvider && other.orderId == orderId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, orderId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin OrderStreamRef on AutoDisposeStreamProviderRef<Order?> {
  /// The parameter `orderId` of this provider.
  String get orderId;
}

class _OrderStreamProviderElement
    extends AutoDisposeStreamProviderElement<Order?> with OrderStreamRef {
  _OrderStreamProviderElement(super.provider);

  @override
  String get orderId => (origin as OrderStreamProvider).orderId;
}

String _$allOrdersStreamHash() => r'b24d5d9940ceacb6a4710acb84d9c9e1343e1788';

/// See also [allOrdersStream].
@ProviderFor(allOrdersStream)
final allOrdersStreamProvider = AutoDisposeStreamProvider<List<Order>>.internal(
  allOrdersStream,
  name: r'allOrdersStreamProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$allOrdersStreamHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllOrdersStreamRef = AutoDisposeStreamProviderRef<List<Order>>;
String _$activeOrdersStreamHash() =>
    r'28ef391cd9197925ff8655208893c38f85808efd';

/// See also [activeOrdersStream].
@ProviderFor(activeOrdersStream)
final activeOrdersStreamProvider =
    AutoDisposeStreamProvider<List<Order>>.internal(
  activeOrdersStream,
  name: r'activeOrdersStreamProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$activeOrdersStreamHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ActiveOrdersStreamRef = AutoDisposeStreamProviderRef<List<Order>>;
String _$orderRepositoryHash() => r'265ce018ce46e4759e890e172b0e7ef43e2f13f1';

/// See also [OrderRepository].
@ProviderFor(OrderRepository)
final orderRepositoryProvider =
    AutoDisposeNotifierProvider<OrderRepository, void>.internal(
  OrderRepository.new,
  name: r'orderRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$orderRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$OrderRepository = AutoDisposeNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
