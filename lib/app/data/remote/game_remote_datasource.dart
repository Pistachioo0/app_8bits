import '../../core/network/dio_client.dart';
import '../models/game_model.dart';

class GameRemoteDataSource {
  final DioClient _dio;
  GameRemoteDataSource(this._dio);

  Future<List<GameModel>> getGames() async {
    final response = await _dio.get('/games');
    List data = response.data;
    return data.map((e) => GameModel.fromJson(e)).toList();
  }
}
