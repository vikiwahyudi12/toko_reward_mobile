part of 'total_hadiah_cubit.dart';

abstract class TotalHadiahState extends Equatable {
  const TotalHadiahState();

  @override
  List<Object> get props => [];
}

class TotalHadiahInitial extends TotalHadiahState {}

class TotalHadiahLoading extends TotalHadiahState {}

class TotalHadiahSuccess extends TotalHadiahState {
  final List<RekapHadiah> rekap;

  const TotalHadiahSuccess(this.rekap);

  @override
  List<Object> get props => [rekap];
}

class TotalHadiahFailure extends TotalHadiahState {
  final String error;

  const TotalHadiahFailure(this.error);

  @override
  List<Object> get props => [error];
}
