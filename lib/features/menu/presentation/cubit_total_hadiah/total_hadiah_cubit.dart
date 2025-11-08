import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/rekap_hadiah_model.dart';
import '../../domain/repositories/hadiah_repository.dart';

part 'total_hadiah_state.dart';

class TotalHadiahCubit extends Cubit<TotalHadiahState> {
  final HadiahRepository repository;

  TotalHadiahCubit({required this.repository}) : super(TotalHadiahInitial());

  void fetchTotalHadiah() async {
    try {
      emit(TotalHadiahLoading());
      final rekap = await repository.getRekapTotalHadiah();
      emit(TotalHadiahSuccess(rekap));
    } catch (e) {
      emit(TotalHadiahFailure(e.toString()));
    }
  }
}
