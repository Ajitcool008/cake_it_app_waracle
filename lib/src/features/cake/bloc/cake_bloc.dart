import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/cake_repository.dart';
import 'cake_event.dart';
import 'cake_state.dart';

class CakeBloc extends Bloc<CakeEvent, CakeState> {
  final CakeRepository _cakeRepository;

  CakeBloc({required CakeRepository cakeRepository})
      : _cakeRepository = cakeRepository,
        super(const CakeState()) {
    on<CakeFetched>(_onCakeFetched);
  }

  Future<void> _onCakeFetched(
    CakeFetched event,
    Emitter<CakeState> emit,
  ) async {
    if (state.status == CakeStatus.initial || event.isRefresh) {
      emit(state.copyWith(status: CakeStatus.loading));
    }

    try {
      final cakes = await _cakeRepository.fetchCakes();
      return emit(
        state.copyWith(
          status: CakeStatus.success,
          cakes: cakes,
        ),
      );
    } catch (_) {
      emit(state.copyWith(status: CakeStatus.failure));
    }
  }
}
