import 'dart:convert';
import 'package:http/http.dart' as http;
import '../domain_cake.dart';

class CakeRepository {
  final http.Client _httpClient;

  CakeRepository({http.Client? httpClient})
      : _httpClient = httpClient ?? http.Client();

  static const _baseUrl =
      'https://gist.githubusercontent.com/hart88/79a65d27f52cbb74db7df1d200c4212b/raw/ebf57198c7490e42581508f4f40da88b16d784ba/cakeList';

  Future<List<Cake>> fetchCakes() async {
    final response = await _httpClient.get(Uri.parse(_baseUrl));

    if (response.statusCode != 200) {
      throw Exception('error fetching cakes');
    }

    final body = json.decode(response.body) as List;
    return body.map((dynamic json) {
      final map = json as Map<String, dynamic>;
      return Cake.fromJson(map);
    }).toList();
  }
}
