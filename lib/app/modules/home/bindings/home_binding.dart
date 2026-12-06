import 'package:get/get.dart';
import '../../../core/network/dio_client.dart';
import '../../../data/remote/game_remote_datasource.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DioClient>(() => DioClient());
    Get.lazyPut<GameRemoteDataSource>(() => GameRemoteDataSource(Get.find<DioClient>()));
    Get.lazyPut<HomeController>(() => HomeController(Get.find<GameRemoteDataSource>()));
  }
}
