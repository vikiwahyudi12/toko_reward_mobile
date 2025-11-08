part of 'hadiah_cubit.dart';

abstract class HadiahState extends Equatable {
  final List<String> allStoreNames;
  final String? selectedStore;

  const HadiahState({this.allStoreNames = const [], this.selectedStore});

  @override
  List<Object?> get props => [allStoreNames, selectedStore];
}

class HadiahInitial extends HadiahState {}

class HadiahLoading extends HadiahState {
  const HadiahLoading(
      {List<String> allStoreNames = const [], String? selectedStore})
      : super(allStoreNames: allStoreNames, selectedStore: selectedStore);
}

class HadiahSuccess extends HadiahState {
  final List<Customer> customers;

  const HadiahSuccess(
    this.customers, {
    required List<String> allStoreNames,
    String? selectedStore,
  }) : super(allStoreNames: allStoreNames, selectedStore: selectedStore);

  @override
  List<Object?> get props => [customers, allStoreNames, selectedStore];
}

class HadiahFailure extends HadiahState {
  final String error;

  const HadiahFailure(this.error,
      {List<String> allStoreNames = const [], String? selectedStore})
      : super(allStoreNames: allStoreNames, selectedStore: selectedStore);

  @override
  List<Object?> get props => [error, allStoreNames, selectedStore];
}
