import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:cake_it_app/src/features/cake/bloc/cake_bloc.dart';
import 'package:cake_it_app/src/features/cake/bloc/cake_event.dart';
import 'package:cake_it_app/src/features/cake/bloc/cake_state.dart';
import 'package:cake_it_app/src/features/cake/data/cake_repository.dart';
import 'package:cake_it_app/src/features/cake/domain_cake.dart';

class MockCakeRepository extends Mock implements CakeRepository {}

void main() {
  late CakeRepository cakeRepository;
  late CakeBloc cakeBloc;

  setUp(() {
    cakeRepository = MockCakeRepository();
    cakeBloc = CakeBloc(cakeRepository: cakeRepository);
  });

  tearDown(() {
    cakeBloc.close();
  });

  const mockCakes = [
    Cake(
      title: 'Cheesecake',
      description: 'Delicious cheesecake',
      image: 'https://example.com/cheesecake.jpg',
    ),
  ];

  group('CakeBloc', () {
    test('initial state is CakeState()', () {
      expect(cakeBloc.state, const CakeState());
    });

    blocTest<CakeBloc, CakeState>(
      'emits [loading, success] when CakeFetched is added and repository succeeds',
      build: () {
        when(() => cakeRepository.fetchCakes()).thenAnswer((_) async => mockCakes);
        return cakeBloc;
      },
      act: (bloc) => bloc.add(CakeFetched()),
      expect: () => [
        const CakeState(status: CakeStatus.loading),
        const CakeState(status: CakeStatus.success, cakes: mockCakes),
      ],
      verify: (_) {
        verify(() => cakeRepository.fetchCakes()).called(1);
      },
    );

    blocTest<CakeBloc, CakeState>(
      'emits [loading, failure] when CakeFetched is added and repository throws',
      build: () {
        when(() => cakeRepository.fetchCakes()).thenThrow(Exception('error'));
        return cakeBloc;
      },
      act: (bloc) => bloc.add(CakeFetched()),
      expect: () => [
        const CakeState(status: CakeStatus.loading),
        const CakeState(status: CakeStatus.failure),
      ],
    );

    blocTest<CakeBloc, CakeState>(
      'emits [loading, success] even if not initial when isRefresh is true',
      seed: () => const CakeState(status: CakeStatus.success, cakes: mockCakes),
      build: () {
        when(() => cakeRepository.fetchCakes()).thenAnswer((_) async => mockCakes);
        return cakeBloc;
      },
      act: (bloc) => bloc.add(CakeFetched(isRefresh: true)),
      expect: () => [
        const CakeState(status: CakeStatus.loading, cakes: mockCakes),
        const CakeState(status: CakeStatus.success, cakes: mockCakes),
      ],
    );
  });
}
