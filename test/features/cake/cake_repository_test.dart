import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:cake_it_app/src/features/cake/data/cake_repository.dart';
import 'package:cake_it_app/src/features/cake/domain_cake.dart';

class MockHttpClient extends Mock implements http.Client {}

void main() {
  late http.Client httpClient;
  late CakeRepository cakeRepository;

  setUp(() {
    httpClient = MockHttpClient();
    cakeRepository = CakeRepository(httpClient: httpClient);
    registerFallbackValue(Uri.parse('https://example.com'));
  });

  group('CakeRepository', () {
    test('fetchCakes returns a list of cakes when response is 200', () async {
      final mockResponse = [
        {
          'title': 'Cheesecake',
          'desc': 'Delicious cheesecake',
          'image': 'https://example.com/cheesecake.jpg',
        },
      ];

      when(() => httpClient.get(any())).thenAnswer(
        (_) async => http.Response(json.encode(mockResponse), 200),
      );

      final cakes = await cakeRepository.fetchCakes();

      expect(cakes, isA<List<Cake>>());
      expect(cakes.length, 1);
      expect(cakes.first.title, 'Cheesecake');
    });

    test('fetchCakes throws an exception when response is not 200', () async {
      when(() => httpClient.get(any())).thenAnswer(
        (_) async => http.Response('Error', 404),
      );

      expect(() => cakeRepository.fetchCakes(), throwsException);
    });
  });
}
